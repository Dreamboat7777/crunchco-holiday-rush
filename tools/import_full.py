"""Import into an empty SC namespace and verify an idempotent repeat in one transaction."""

import datetime
import hashlib
import json
import os
from pathlib import Path

import iris
from prepare_full import canon, compare, prepare, require, write_preflight

ORDER = (
    "Location",
    "Product",
    "Carrier",
    "Customer",
    "Supplier",
    "BOM",
    "DemandPlan",
    "InventoryThreshold",
    "ProductInventory",
    "PurchaseOrder",
    "PurchaseOrderLine",
    "SupplyShipment",
    "SupplyShipmentLine",
    "SalesOrder",
    "SalesOrderLine",
    "SalesShipment",
    "SalesShipmentLine",
)


def check_namespace():
    require(iris.system.Process.NameSpace() == "SC", "Expected the isolated SC namespace")


def counts():
    return {
        t: int(next(iter(iris.sql.exec("SELECT COUNT(*) FROM SC_Data." + t)))[0]) for t in ORDER
    }


def fingerprints():
    """Digest every database column including internal IDs in stable UID order."""
    result = {}
    for table in ORDER:
        digest = hashlib.sha256()
        for row in iris.sql.exec("SELECT * FROM SC_Data." + table + " ORDER BY uid"):
            digest.update(json.dumps(list(row), default=str, separators=(",", ":")).encode("utf-8"))
            digest.update(b"\n")
        result[table] = digest.hexdigest()
    return result


def verify_mapped(data, schema):
    for table in ORDER:
        columns = list(data[table][0])
        sql = "SELECT " + ",".join('"' + c + '"' for c in columns) + " FROM SC_Data." + table
        records = [
            {c: canon(v, schema[table, c]) for c, v in zip(columns, row)}
            for row in iris.sql.exec(sql)
        ]
        compare({table: records}, {table: data[table]})


def insert_tables(data, repeat=False):
    changes = {}
    for table in ORDER:
        columns = list(data[table][0])
        target = "SC_Data." + table
        prefix = "INSERT INTO " + target + " (" + ",".join('"' + c + '"' for c in columns) + ") "
        cache = {}
        changes[table] = 0
        for row in data[table]:
            mask = tuple(row[c] is not None for c in columns)
            if mask not in cache:
                params = ",".join("?" if present else "NULL" for present in mask)
                if repeat:
                    sql = (
                        prefix
                        + "SELECT "
                        + params
                        + " WHERE NOT EXISTS (SELECT 1 FROM "
                        + target
                        + " WHERE uid=?)"
                    )
                else:
                    sql = prefix + "VALUES (" + params + ")"
                statement = iris.cls("%SQL.Statement")._New(1)
                iris.check_status(statement._Prepare(sql))
                cache[mask] = statement
            args = [row[c] for c in columns if row[c] is not None]
            if repeat:
                args.append(row["uid"])
            result = cache[mask]._Execute(*args)
            if result._SQLCODE < 0:
                raise RuntimeError(f"{result._SQLCODE} {result._Message} {table}/{row['uid']}")
            changes[table] += result._ROWCOUNT
    return changes


def load(prepared, evidence, allow_existing=False):
    check_namespace()
    data, _, schema, _, refs = prepared
    require(set(data) == set(ORDER), "Unexpected imported tables")
    preflight = write_preflight(prepared)
    expected = {t: len(data[t]) for t in ORDER}
    baseline = counts()
    existing = any(baseline.values())
    if existing:
        require(
            allow_existing and baseline == expected,
            "Expected an empty database or the complete official dataset. Existing rows were preserved.",
        )
        verify_mapped(data, schema)
        final = fingerprints()
        mode = "existing exact dataset verified; no re-import"
    else:
        (evidence / "baseline-counts.json").write_text(json.dumps(baseline, indent=2))
        iris.execute("tstart")
        try:
            first = insert_tables(data)
            require(first == expected, "First insert counts differ from the prepared data")
            verify_mapped(data, schema)
            before = fingerprints()
            repeat = insert_tables(data, repeat=True)
            require(not any(repeat.values()), "Idempotence check inserted additional rows")
            final = fingerprints()
            require(before == final, "Repeat modified database contents or internal IDs")
            iris.execute("tcommit")
        except BaseException:
            iris.execute("trollback")
            raise
        mode = "clean first import and idempotent repeat"
    report = {
        "status": "existing_readback_passed" if existing else "full_import_readback_passed",
        "runId": os.environ.get("CRUNCHCO_RUN_ID"),
        "timestamp": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "namespace": "SC",
        "runtimeHost": os.environ.get("HOSTNAME"),
        "composeProject": os.environ.get("CRUNCHCO_COMPOSE_PROJECT"),
        "baseline": baseline,
        "total_rows": sum(expected.values()),
        "mapped_values_equal": True,
        "references_checked": refs,
        "mutation_checks": preflight["mutation_checks"],
        "table_sha256": final,
        "importMode": mode,
        "inventory_quantity": str(
            next(iter(iris.sql.exec("SELECT SUM(quantity) FROM SC_Data.ProductInventory")))[0]
        ),
    }
    if not existing:
        report.update(
            first_inserted=first,
            repeat_inserted=repeat,
            all_columns_and_internal_ids_unchanged_on_repeat=True,
        )
        (evidence / "database-verification.json").write_text(json.dumps(report, indent=2) + "\n")
    (evidence / "database-readback.json").write_text(json.dumps(report, indent=2) + "\n")
    print(
        json.dumps(
            {k: report[k] for k in ("status", "total_rows", "references_checked", "importMode")}
        )
    )
    return mode


if __name__ == "__main__":
    load(prepare(), Path(os.environ.get("CRUNCHCO_EVIDENCE_DIR", "/state/evidence")))
