import os, sys, pathlib, json, hashlib, datetime, decimal, collections

sys.path.insert(0, os.environ.get("CRUNCHCO_APP_ROOT", "/app") + "/tools")
import iris
from prepare_full import prepare
from import_full import fingerprints

if not __debug__:
    raise RuntimeError("Verification requires assertions")
ROOT = pathlib.Path(os.environ.get("CRUNCHCO_APP_ROOT", "/app"))
out = pathlib.Path(os.environ.get("CRUNCHCO_EVIDENCE_DIR", "/state/evidence"))
data, mapping, schema, sidecar, refs = globals().get("prepared") or prepare()
before = fingerprints() if "prepared" not in globals() else None
H = iris.cls("CrunchCo.ValidationHarness")
D = decimal.Decimal


def num(x):
    return D(str(x))


def inv(product, asof, days):
    boundary = datetime.datetime.fromisoformat(asof) + datetime.timedelta(days=days)
    rows = [r for r in data["ProductInventory"] if r["productId"] == product]
    good = sorted(
        [
            r
            for r in rows
            if num(r["quantity"] or 0) > 0
            and r["expirationDate"]
            and datetime.datetime.fromisoformat(r["expirationDate"]) > boundary
        ],
        key=lambda r: (r["expirationDate"], r["uid"]),
    )
    return rows, good, boundary


def lot(row):
    if row is None:
        return None
    return {
        "inventoryId": row["uid"],
        "productId": row["productId"],
        "siteLocationId": row["siteLocationId"],
        "quantity": float(row["quantity"]),
        "quantityUom": row["quantityUom"],
        "expirationDate": row["expirationDate"].replace(" ", "T"),
    }


checks = []
times = [
    ("2026-12-11T00:00:00", 21),
    ("2026-12-19T23:59:59", 21),
    ("2026-12-20T00:00:00", 21),
    ("2026-12-20T12:45:59", 21),
    ("2026-12-20T12:46:00", 21),
    ("2026-12-20T12:48:00", 21),
    ("2028-01-01T00:00:00", 21),
    ("2026-12-11T00:00:00", 0),
]
for product in [r["uid"] for r in data["Product"]]:
    for asof, days in times:
        rows, good, boundary = inv(product, asof, days)
        result = json.loads(H.Request("CrunchCo.NextExpiringLot", product, asof, str(days)))
        assert result["http"] == "200 OK", result
        body = result["body"]
        assert body["ok"] and body["asOf"] == asof and body["productId"] == product
        assert body["boundary"] == boundary.isoformat() and body["minimumShelfLifeDays"] == days
        assert body["lot"] == lot(good[0] if good else None), (product, asof, result)
        assert body["hasEligibleInventory"] == bool(good)
        assert "summary" not in body and "eligibleInventory" not in body
        aggregate = json.loads(H.Inventory("CrunchCo.InventoryEligible", product, asof, days))
        assert aggregate["http"] == "200 OK", aggregate
        summary = aggregate["body"]["summary"]
        stamp = datetime.datetime.fromisoformat(asof)
        assert num(summary["physical"]) == sum(num(r["quantity"]) for r in rows)
        assert num(summary["eligible"]) == sum(num(r["quantity"]) for r in good)
        assert num(summary["expired"]) == sum(
            num(r["quantity"])
            for r in rows
            if datetime.datetime.fromisoformat(r["expirationDate"]) <= stamp
        )
        assert aggregate["body"]["inventoryRecordCount"] == len(rows)
        for key in (
            "ok",
            "productId",
            "asOf",
            "boundary",
            "minimumShelfLifeDays",
            "hasEligibleInventory",
        ):
            assert aggregate["body"][key] == body[key], (product, asof, key)
        assert num(summary["withinThreshold"]) == sum(
            num(r["quantity"])
            for r in rows
            if num(r["quantity"] or 0) > 0
            and r["expirationDate"]
            and stamp < datetime.datetime.fromisoformat(r["expirationDate"]) <= boundary
        )
        assert aggregate["body"]["earliestEligibleInventory"] == body["lot"]
        assert aggregate["body"]["eligibleInventory"] == [lot(r) for r in good]
        checks.append(
            {
                "product": product,
                "asOf": asof,
                "days": days,
                "lot": body["lot"],
                "aggregate_eligible": summary["eligible"],
            }
        )
# Real request validation, without claiming network/authentication coverage.
errors = []
for product, asof, days, verb, duplicate, status, code in [
    ("", "2026-12-11T00:00:00", "21", "GET", "", 400, "invalidParameters"),
    ("PART006", "2026-02-30T00:00:00", "21", "GET", "", 400, "invalidParameters"),
    ("PART006", "2026-12-11T00:00:00Z", "21", "GET", "", 400, "invalidParameters"),
    ("PART006", "2026-12-11T00:00:00", "-1", "GET", "", 400, "invalidParameters"),
    ("PART006", "2026-12-11T00:00:00", "1.5", "GET", "", 400, "invalidParameters"),
    ("PART006", "2026-12-11T00:00:00", "36501", "GET", "", 400, "invalidParameters"),
    ("PART006", "9999-12-31T00:00:00", "21", "GET", "", 400, "invalidParameters"),
    ("PART006", "2026-12-11T00:00:00", "21", "GET", "productId", 400, "invalidParameters"),
    ("PART006", "2026-12-11T00:00:00", "21", "GET", "asOf", 400, "invalidParameters"),
    (
        "PART006",
        "2026-12-11T00:00:00",
        "21",
        "GET",
        "minimumShelfLifeDays",
        400,
        "invalidParameters",
    ),
    ("MISSING", "2026-12-11T00:00:00", "21", "GET", "", 404, "unknownProduct"),
    ("PART006", "2026-12-11T00:00:00", "21", "POST", "", 405, "methodNotAllowed"),
]:
    result = json.loads(H.Request("CrunchCo.NextExpiringLot", product, asof, days, verb, duplicate))
    assert (
        result["http"].startswith(str(status)) and result["body"]["error"]["code"] == code
    ), result
    errors.append({"status": status, "code": code, "result": result})
for endpoint, product, asof, days, verb, status, code in [
    ("CrunchCo.Operations", "", "9999-12-31T00:00:00", "21", "GET", 400, "invalidParameters"),
    ("CrunchCo.Operations", "", "2026-12-11T00:00:00", "21", "POST", 405, "methodNotAllowed"),
    (
        "CrunchCo.PurchaseDelivery",
        "unknown",
        "2026-12-11T00:00:00",
        "21",
        "POST",
        405,
        "methodNotAllowed",
    ),
    (
        "CrunchCo.PurchaseDelivery",
        "unknown",
        "2026-12-11T00:00:00",
        "21",
        "GET",
        404,
        "unknownPurchaseOrder",
    ),
]:
    result = json.loads(H.Request(endpoint, product, asof, days, verb))
    assert (
        result["http"].startswith(str(status)) and result["body"]["error"]["code"] == code
    ), result
    errors.append({"status": status, "code": code, "result": result})
# Isolated transactional edge fixtures; always roll back.
first = "ff7cdb7c-2da2-42eb-978b-c5a4f0ccee74"
second = "4a296906-5ded-4741-a11e-22ee9936ac39"
edges = []


def q(sql, *args):
    return list(iris.sql.exec(sql, *args))


def current(asof="2026-12-11T00:00:00"):
    r = json.loads(H.Request("CrunchCo.NextExpiringLot", "PART006", asof, "21"))
    assert r["http"] == "200 OK", r
    return r["body"]["lot"]


iris.execute("tstart")
try:
    q("UPDATE SC_Data.ProductInventory SET quantity=0 WHERE uid=?", first)
    assert current()["inventoryId"] == second
    edges.append("zero quantity skipped")
    q("UPDATE SC_Data.ProductInventory SET quantity=-1 WHERE uid=?", first)
    assert current()["inventoryId"] == second
    edges.append("negative quantity skipped")
    q("UPDATE SC_Data.ProductInventory SET quantity=250, expirationDate=NULL WHERE uid=?", first)
    assert current()["inventoryId"] == second
    edges.append("missing expiration skipped")
    q(
        "UPDATE SC_Data.ProductInventory SET expirationDate=CAST('2027-01-01 00:00:00' AS TIMESTAMP) WHERE uid=?",
        first,
    )
    q(
        "UPDATE SC_Data.ProductInventory SET expirationDate=CAST('2027-01-01 00:00:01' AS TIMESTAMP) WHERE uid=?",
        second,
    )
    assert current("2026-12-10T23:59:59")["inventoryId"] == first
    edges.append("one second before midnight includes first lot")
    assert current()["inventoryId"] == second
    edges.append("midnight strict boundary excludes first lot")
    assert current("2026-12-11T00:00:01")["inventoryId"] == "37cc8de1-a77f-4486-a07b-b07cfdb335d2"
    edges.append("one second after midnight excludes second lot")
    q(
        "UPDATE SC_Data.ProductInventory SET expirationDate=CAST('2027-01-02 00:00:00' AS TIMESTAMP) WHERE uid IN (?,?)",
        first,
        second,
    )
    assert current()["inventoryId"] == min(first, second)
    tied = json.loads(
        H.Inventory("CrunchCo.InventoryEligible", "PART006", "2026-12-11T00:00:00", 21)
    )
    assert [x["inventoryId"] for x in tied["body"]["eligibleInventory"][:2]] == sorted(
        [first, second]
    )
    edges.append("UID breaks expiry ties consistently for single lots and aggregates")
    q("UPDATE SC_Data.ProductInventory SET quantity=0 WHERE productId='PART006'")
    assert current() is None
    edges.append("no positive stock returns null")
finally:
    iris.execute("trollback")
# Full purchase regression against independently grouped CSV data.
shipments = {r["uid"]: r for r in data["SupplyShipment"]}
lines = collections.defaultdict(list)
slines = collections.defaultdict(list)
for r in data["PurchaseOrderLine"]:
    lines[r["purchaseOrderId"]].append(r)
for r in data["SupplyShipmentLine"]:
    slines[r["purchaseOrderId"]].append(r)
purchase = []
asof = "2026-12-11T00:00:00"
stamp = datetime.datetime.fromisoformat(asof)
for order in data["PurchaseOrder"]:
    uid = order["uid"]
    result = json.loads(H.Purchase(uid, asof))
    assert result["http"] == "200 OK", (uid, result)
    b = result["body"]
    associated = {r["supplyShipmentId"]: shipments[r["supplyShipmentId"]] for r in slines[uid]}
    delivered = {
        k: v
        for k, v in associated.items()
        if v["status"] == "Delivered"
        and v["deliveredDateTime"]
        and datetime.datetime.fromisoformat(v["deliveredDateTime"]) <= stamp
    }
    assert b["ok"] and b["asOf"] == asof and b["purchaseOrder"]["purchaseOrderId"] == uid
    assert b["supplier"]["supplierId"] == order["supplierId"]
    assert len(b["shipments"]) == len(associated) and {
        r["shipmentId"] for r in b["shipments"]
    } == set(associated)
    expected_lines = {r["uid"]: r for r in slines[uid]}
    returned_lines = {}
    for shipment in b["shipments"]:
        key = shipment["shipmentId"]
        assert shipment["deliveredByAsOf"] == (key in delivered)
        assert shipment["supplierId"] == order["supplierId"]
        for line in shipment["lines"]:
            line_id = line["shipmentLineId"]
            assert line_id not in returned_lines, (uid, line_id)
            returned_lines[line_id] = line
            expected = expected_lines[line_id]
            assert expected["supplyShipmentId"] == key
            assert (
                line["purchaseOrderId"] == uid
                and line["purchaseOrderLineId"] == expected["purchaseOrderLineId"]
            )
            assert (
                line["productId"] == expected["productId"]
                and line["quantityUom"] == expected["unitOfMeasure"]
            )
            assert num(line["quantityShipped"]) == num(expected["quantityShipped"])
    assert set(returned_lines) == set(expected_lines)
    for key, col in [
        ("requested", "requestedTimeOfArrival"),
        ("committed", "committedTimeOfArrival"),
    ]:
        ds = [r for r in delivered.values() if r[col]]
        n = sum(r["deliveredDateTime"] <= r[col] for r in ds)
        assert b["otd"][key]["numerator"] == n and b["otd"][key]["denominator"] == len(ds), (
            uid,
            key,
            b["otd"],
        )
    actual = {r["purchaseOrderLineId"]: r for r in b["purchaseLines"]}
    assert len(actual) == len(b["purchaseLines"]) and set(actual) == {r["uid"] for r in lines[uid]}
    for row in lines[uid]:
        qty = sum(
            num(s["quantityShipped"])
            for s in slines[uid]
            if s["purchaseOrderLineId"] == row["uid"] and s["supplyShipmentId"] in delivered
        )
        got = actual[row["uid"]]
        assert num(got["orderedQuantity"]) == num(row["quantity"])
        assert num(got["deliveredQuantityAsOf"]) == qty
        assert num(got["remainingQuantity"]) == max(0, num(row["quantity"]) - qty)
        assert num(got["overDeliveredQuantity"]) == max(0, qty - num(row["quantity"]))
    purchase.append(
        {
            "purchaseOrderId": uid,
            "otd": b["otd"],
            "response_sha256": hashlib.sha256(json.dumps(b, sort_keys=True).encode()).hexdigest(),
        }
    )
# Confirm every table, field, and internal identifier survived edge tests.
if before is not None:
    assert fingerprints() == before
report = {
    "status": "database_and_class_checks_passed_http_ui_pending_login",
    "inventory_cases": len(checks),
    "aggregate_regression_cases": len(checks),
    "request_error_cases": len(errors),
    "edge_cases": edges,
    "purchase_orders_checked": len(purchase),
    "purchase_lines_checked": sum(map(len, lines.values())),
    "shipment_lines_checked": sum(map(len, slines.values())),
    "all_column_check": "performed by verify.py after all suites" if before is None else "passed",
    "network_http_ui_verified": False,
    "limitation": "HTTP entry point requires user login; class invocation is not HTTP verification",
}
for name, value in [
    ("inventory-cases", checks),
    ("request-validation", errors),
    ("purchase-cases", purchase),
    ("class-verification", report),
]:
    (out / (name + ".json")).write_text(json.dumps(value, indent=2) + "\n")
print(json.dumps(report))
