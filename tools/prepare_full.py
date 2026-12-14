"""Full official CSV preparation and strict readback checks; isolated runtime only."""

import os, json, pathlib, datetime, decimal

ROOT = pathlib.Path(
    os.environ.get("CRUNCHCO_APP_ROOT", pathlib.Path(__file__).resolve().parents[1])
)
EVIDENCE = pathlib.Path(os.environ.get("CRUNCHCO_EVIDENCE_DIR", ROOT / "work/evidence"))
from dataset_source import load_manifest, verified_csvs

DATASET = pathlib.Path(os.environ.get("CRUNCHCO_DATASET_DIR", ROOT / "work/dataset"))


def require(value, message):
    if not value:
        raise ValueError(message)


def maps(manifest):
    """Load the reviewed source-to-SCO map. A null target preserves the input in evidence."""
    mapping = json.loads((ROOT / "config/field-mapping.json").read_text(encoding="utf-8"))
    require(
        set(mapping) == {f["name"] for f in manifest["files"]},
        "Mapping must cover exactly the official CSVs",
    )
    tables = set()
    for name, spec in mapping.items():
        table = spec["table"]
        require(table not in tables, "Duplicate target table: " + table)
        tables.add(table)
        targets = [column for column in spec["fields"].values() if column is not None]
        require(
            "uid" in targets and len(targets) == len(set(targets)),
            "Missing UID or duplicate mapping: " + name,
        )
    return mapping


def canon(value, kind):
    if value is None or str(value).strip() == "":
        return None
    if kind in ["numeric", "integer", "bigint", "bit"]:
        if kind == "bit" and str(value).upper() in ["YES", "NO"]:
            return str(int(str(value).upper() == "YES"))
        number = decimal.Decimal(str(value))
        require(number.is_finite(), "nonfinite number")
        return format(number.normalize(), "f")
    if kind == "timestamp":
        d = datetime.datetime.fromisoformat(str(value))
        require(d.tzinfo is None, "timezone not expected")
        return d.strftime("%Y-%m-%d %H:%M:%S")
    return str(value)


def validate_relations(data):
    ids = {}
    for table, rows in data.items():
        ids[table] = {r["uid"] for r in rows}
        require(
            len(ids[table]) == len(rows) and None not in ids[table],
            "duplicate or missing uid: " + table,
        )
    refs = 0
    common = {
        "productId": "Product",
        "siteLocationId": "Location",
        "locationId": "Location",
        "primaryLocationId": "Location",
        "shipToLocationId": "Location",
        "originLocationId": "Location",
        "destinationLocationId": "Location",
        "supplierId": "Supplier",
        "customerId": "Customer",
        "carrierId": "Carrier",
        "purchaseOrderId": "PurchaseOrder",
        "purchaseOrderLineId": "PurchaseOrderLine",
        "supplyShipmentId": "SupplyShipment",
        "salesOrderId": "SalesOrder",
        "salesOrderLineId": "SalesOrderLine",
        "salesShipmentId": "SalesShipment",
    }
    for table, rows in data.items():
        rules = dict(common)
        if table == "BOM":
            rules.update(itemId="Product", parentItemId="Product", substituteFor="Product")
        for row in rows:
            for col, target in rules.items():
                if row.get(col) is not None:
                    require(row[col] in ids[target], f'orphan {table}.{col}/{row["uid"]}')
                    refs += 1
    for shipment, line, prefix in [
        ("SupplyShipmentLine", "PurchaseOrderLine", "purchase"),
        ("SalesShipmentLine", "SalesOrderLine", "sales"),
    ]:
        index = {r["uid"]: r for r in data[line]}
        order_table = prefix.title() + "Order"
        party = "supplierId" if prefix == "purchase" else "customerId"
        owners = {r["uid"]: r[party] for r in data[order_table]}
        header = shipment.removesuffix("Line")
        shippers = {r["uid"]: r[party] for r in data[header]}
        shipment_key = header[0].lower() + header[1:] + "Id"
        for row in data[shipment]:
            parent = index.get(row[prefix + "OrderLineId"])
            require(parent is not None, f'missing order line {shipment}/{row["uid"]}')
            require(
                owners.get(row[prefix + "OrderId"]) == shippers.get(row[shipment_key]),
                f'order/shipment party mismatch {shipment}/{row["uid"]}',
            )
            for col, parentcol in [
                (prefix + "OrderId", prefix + "OrderId"),
                (prefix + "OrderLineNumber", "lineNumber"),
                ("productId", "productId"),
                ("unitOfMeasure", "unitOfMeasure"),
            ]:
                require(
                    row[col] == parent[parentcol], f'line mismatch {shipment}.{col}/{row["uid"]}'
                )
    return refs


def prepare():
    manifest = load_manifest(ROOT)
    mapping = maps(manifest)
    columns = json.loads((EVIDENCE / "schema.json").read_text(encoding="utf-8"))
    schema = {(r[0], r[1]): r[2] for r in columns}
    scales = {(r[0], r[1]): r[5] for r in columns}
    data = {}
    sidecar = []
    for file, _, reader in verified_csvs(DATASET, manifest):
        spec = mapping[file["name"]]
        table = spec["table"]
        fields = spec["fields"]
        require(set(reader.fieldnames) == set(fields), "headers differ " + file["name"])
        id_field = next(key for key, value in fields.items() if value == "uid")
        for column in fields.values():
            if column is not None:
                require((table, column) in schema, "unknown field " + table + "." + column)
        rows = []
        for raw in reader:
            require(None not in raw and None not in raw.values(), "malformed csv")
            row = {}
            for field, column in spec["fields"].items():
                if column is None:
                    sidecar.append(
                        {
                            "table": table,
                            "source_id": raw[id_field],
                            "field": field,
                            "value": raw[field],
                        }
                    )
                    continue
                value = canon(raw[field], schema[table, column])
                if value is not None and schema[table, column] == "numeric":
                    number = decimal.Decimal(value)
                    rounded = number.quantize(
                        decimal.Decimal(1).scaleb(-int(scales[table, column]))
                    )
                    require(
                        abs(number - rounded) <= decimal.Decimal("0.00000001"),
                        "material numeric precision loss",
                    )
                    if number != rounded:
                        sidecar.append(
                            {
                                "table": table,
                                "source_id": raw[id_field],
                                "field": field,
                                "raw": raw[field],
                                "normalized": str(rounded),
                                "reason": "official CSV floating point residue; target SQL scale; delta <= 1e-8",
                            }
                        )
                    value = canon(rounded, "numeric")
                row[column] = value
            rows.append(row)
        require(len(rows) == file["rows"], "count differs")
        data[table] = rows
    refs = validate_relations(data)
    return data, mapping, schema, sidecar, refs


def compare(actual, expected):
    require(set(actual) == set(expected), "tables differ")
    for table, rows in expected.items():
        got = actual[table]
        require(len(got) == len(rows), "count differs: " + table)
        index = {r["uid"]: r for r in got}
        require(len(index) == len(got), "duplicate readback uid: " + table)
        for row in rows:
            require(
                index.get(row["uid"]) == row, "mapped content differs: " + table + "/" + row["uid"]
            )


def mutations(data):
    def altered(table, index, **fields):
        rows = data[table].copy()
        rows[index] = {**rows[index], **fields}
        return {**data, table: rows}

    checks = []
    changed = altered("ProductInventory", 0, quantity="99999")
    try:
        compare(changed, data)
    except ValueError:
        checks.append("same-count-content-change rejected")
    changed = altered("ProductInventory", 1, uid=data["ProductInventory"][0]["uid"])
    try:
        validate_relations(changed)
    except ValueError:
        checks.append("duplicate-inventory-id rejected")
    changed = altered("SupplyShipmentLine", 0, purchaseOrderLineId="missing")
    try:
        validate_relations(changed)
    except ValueError:
        checks.append("shipment-without-PO-line rejected")
    for header, key, table in [
        ("SupplyShipment", "supplierId", "Supplier"),
        ("SalesShipment", "customerId", "Customer"),
    ]:
        line = data[header + "Line"][0]
        uid = line[header[0].lower() + header[1:] + "Id"]
        index = next(i for i, item in enumerate(data[header]) if item["uid"] == uid)
        wrong = next(item["uid"] for item in data[table] if item["uid"] != data[header][index][key])
        changed = altered(header, index, **{key: wrong})
        try:
            validate_relations(changed)
        except ValueError as error:
            require("order/shipment party mismatch" in str(error), "unexpected mutation error")
            checks.append(header + " with wrong " + key + " rejected")
    require(len(checks) == 5, "mutation escaped validation")
    return checks


def write_preflight(prepared):
    data, mapping, _, sidecar, refs = prepared
    report = {
        "status": "source_preflight_passed",
        "rows": sum(map(len, data.values())),
        "counts": {k: len(v) for k, v in data.items()},
        "references": refs,
        "mutation_checks": mutations(data),
        "preserved_unmapped_fields": sidecar,
    }
    (EVIDENCE / "full-mapping.json").write_text(json.dumps(mapping, indent=2))
    (EVIDENCE / "source-preflight.json").write_text(json.dumps(report, indent=2))
    print({k: v for k, v in report.items() if k != "preserved_unmapped_fields"})

    return report


if __name__ == "__main__":
    write_preflight(prepare())
