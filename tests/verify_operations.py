"""Cross-check native, cached and live values against the pinned CSV records."""

import collections
import copy
import datetime
import decimal
import json
import os
import pathlib
import sys

sys.path.insert(0, os.environ.get("CRUNCHCO_APP_ROOT", "/app") + "/python")
sys.path.insert(0, os.environ.get("CRUNCHCO_APP_ROOT", "/app") + "/tools")
import iris
import operations
import weather
from prepare_full import prepare

if not __debug__:
    raise RuntimeError("Verification requires assertions")
root = pathlib.Path(os.environ.get("CRUNCHCO_STATE_ROOT", "/state"))
data = (globals().get("prepared") or prepare())[0]
cutoff = "2026-12-11T00:00:00"
stamp = cutoff.replace("T", " ")
result = operations.query(cutoff, 21)
(root / "evidence/operations-baseline.json").write_text(
    json.dumps(result, default=str, indent=2) + "\n"
)
by_supplier = {s["supplierId"]: s for s in result["suppliers"]}
supplier_ids = {r["uid"] for r in data["Supplier"]}
assert len(result["suppliers"]) == len(supplier_ids) and set(by_supplier) == supplier_ids
assert result["nativeKpis"]["matchesBusinessTime"]
linked = {line["supplyShipmentId"] for line in data["SupplyShipmentLine"]}
groups = 0
for name in ("Requested", "Committed"):
    key = name.lower()
    kpi = "CrunchCo" + name + "OTD"
    cache = result["nativeKpis"]["values"][name]["values"]
    live = (
        globals()["native"][kpi]
        if "native" in globals()
        else json.loads(iris.cls("CrunchCo.KpiBridge").Values(kpi, "supplier"))["values"]
    )
    expected = {uid: [0, 0] for uid in supplier_ids}
    for shipment in data["SupplyShipment"]:
        actual = shipment["deliveredDateTime"]
        target = shipment[key + "TimeOfArrival"]
        if (
            shipment["uid"] in linked
            and shipment["status"] == "Delivered"
            and target
            and actual
            and actual <= stamp
        ):
            counts = expected[shipment["supplierId"]]
            counts[0] += int(actual <= target)
            counts[1] += 1
    for entries in (cache, live):
        assert (
            len(entries) == len(supplier_ids) and {e["label"] for e in entries} == supplier_ids
        ), kpi
        for entry in entries:
            assert [entry["details"]["rawValue"], entry["details"]["baseValue"]] == expected[
                entry["label"]
            ], entry
    for uid, counts in expected.items():
        metric = by_supplier[uid][key]
        assert [metric["numerator"], metric["denominator"]] == counts
        groups += 1

assert result["stockSummary"]["physical"] == 122783
assert result["stockSummary"]["expired"] == 5091
assert result["stockSummary"]["withinThreshold"] == 61189
assert result["stockSummary"]["eligible"] == 56503
part = next(p for p in result["inventory"] if p["productId"] == "PART006")
assert part["nextLot"]["quantity"] == 250 and part["eligible"] == 2670
revenue = collections.defaultdict(decimal.Decimal)
for row in data["SalesOrderLine"]:
    revenue[row["productId"], row["valueCurrency"]] += decimal.Decimal(row["value"] or 0)
assert result["orderedRevenueByProduct"] == [
    {"productId": p, "currency": c, "value": float(v)} for (p, c), v in sorted(revenue.items())
]
for asof in (cutoff, "2026-11-01T00:00:00", "2027-01-01T00:00:00"):
    business = asof.replace("T", " ")
    due = {
        o["uid"]
        for o in data["SalesOrder"]
        if o["requestedDeliveryDate"] and o["requestedDeliveryDate"] < business
    }
    arrived = {
        s["uid"]
        for s in data["SalesShipment"]
        if s["status"] == "Delivered"
        and s["deliveredDateTime"]
        and s["deliveredDateTime"] <= business
    }
    received = collections.defaultdict(decimal.Decimal)
    for row in data["SalesShipmentLine"]:
        if row["salesShipmentId"] in arrived:
            received[row["salesOrderLineId"]] += decimal.Decimal(row["quantityShipped"] or 0)
    late = sorted(
        {
            r["salesOrderId"]
            for r in data["SalesOrderLine"]
            if r["salesOrderId"] in due and decimal.Decimal(r["quantity"] or 0) > received[r["uid"]]
        }
    )
    actual = result if asof == cutoff else operations.query(asof, 21)
    assert actual["lateSalesOrderCount"] == len(late) and actual["lateSalesOrderIds"] == late
    assert actual["nativeKpis"]["matchesBusinessTime"] == (asof == cutoff)
    assert actual["orderedRevenueByProduct"] == result["orderedRevenueByProduct"]


# Independent verification does not depend on the real provider or an existing high reading.
def forecast(at, humidity=50, peak=50):
    start = at.replace(minute=0, second=0, microsecond=0)
    units = {"relative_humidity_2m": "%"}
    return {
        "latitude": 40.264070,
        "longitude": -76.795410,
        "timezone": "UTC",
        "utc_offset_seconds": 0,
        "current_units": dict(units),
        "hourly_units": dict(units),
        "current": {"time": at.strftime("%Y-%m-%dT%H:%M"), "relative_humidity_2m": humidity},
        "hourly": {
            "time": [
                (start + datetime.timedelta(hours=i)).strftime("%Y-%m-%dT%H:%M") for i in range(25)
            ],
            "relative_humidity_2m": [50] * 24 + [peak],
        },
    }


def snapshot():
    return (
        list(iris.sql.exec("SELECT * FROM SC_Data.Issue ORDER BY uid")),
        list(iris.sql.exec("SELECT * FROM CrunchCo.WeatherObservation ORDER BY uid")),
    )


latest = weather.latest()
anchor = (
    weather.utc(latest["observation"]["observedAt"])
    if latest["available"]
    else datetime.datetime(2026, 12, 11, tzinfo=datetime.timezone.utc)
)
now = (anchor + datetime.timedelta(hours=1)).replace(minute=15, second=0, microsecond=0)
raw = forecast(now, peak=75)
tests = []
for label, change in [
    ("out of range", lambda x: x["current"].update(relative_humidity_2m=101)),
    ("invalid current units", lambda x: x["current_units"].update(relative_humidity_2m="fraction")),
    ("wrong warehouse", lambda x: x.update(latitude=0)),
    ("nonfinite coordinates", lambda x: x.update(longitude=float("nan"))),
    ("boolean offset", lambda x: x.update(utc_offset_seconds=False)),
    ("boolean humidity", lambda x: x["current"].update(relative_humidity_2m=True)),
    (
        "nonfinite forecast",
        lambda x: x["hourly"]["relative_humidity_2m"].__setitem__(12, float("nan")),
    ),
    (
        "off-hour forecast",
        lambda x: x["hourly"]["time"].__setitem__(8, x["hourly"]["time"][8][:-2] + "15"),
    ),
    ("non UTC timezone", lambda x: x.update(utc_offset_seconds=3600)),
    ("incomplete hourly data", lambda x: x["hourly"].update(relative_humidity_2m=[])),
    ("missing forecast units", lambda x: x.pop("hourly_units")),
    ("null observation time", lambda x: x["current"].update(time=None)),
    ("missing current block", lambda x: x.update(current=None)),
    ("missing hour", lambda x: [array.pop(5) for array in x["hourly"].values()]),
    ("duplicate hour", lambda x: x["hourly"]["time"].__setitem__(10, x["hourly"]["time"][9])),
    (
        "incomplete half-day window",
        lambda x: x.update(hourly={k: v[:13] for k, v in x["hourly"].items()}),
    ),
]:
    changed = copy.deepcopy(raw)
    change(changed)
    try:
        weather.normalized(changed, now)
    except ValueError:
        tests.append(label)
    else:
        raise AssertionError(label)
for label, offset in (("stale provider rejected", 121), ("future provider rejected", -16)):
    try:
        weather.normalized(raw, now + datetime.timedelta(minutes=offset))
    except ValueError:
        tests.append(label)
    else:
        raise AssertionError(label)
same_hour = forecast(now.replace(minute=0))
same_hour["hourly"]["relative_humidity_2m"][0] = 97
assert not weather.normalized(same_hour, now)["risk"]
tests.append("already observed hour is excluded from future forecast")
before = snapshot()
iris.execute("tstart")
try:
    first = weather.ingest(raw, now)
    assert first["risk"] and weather.latest(now)["issues"][0]["status"] == "open"
    tests.append("forecast at hour 24 opens an issue from a normal current reading")
    assert weather.latest(now + datetime.timedelta(hours=3))["state"] == "stale"
    tests.append("stale display")
    recovery = now + datetime.timedelta(minutes=30)
    normal = forecast(recovery)
    assert not weather.ingest(normal, recovery)["risk"]
    assert weather.latest(recovery)["issues"][0]["status"] == "closed"
    tests.append("normal weather closes the issue")
    boundary = now + datetime.timedelta(minutes=90)
    high = forecast(boundary, humidity=75)
    alert = weather.ingest(high, boundary)
    assert alert["risk"] and weather.latest(boundary)["issues"][0]["status"] == "open"
    lifecycle = list(
        iris.sql.exec(
            "SELECT closeTime,resolutionNote FROM SC_Data.Issue WHERE uid=?", weather.ISSUE_ID
        )
    )
    assert len(lifecycle) == 1 and not any(lifecycle[0]), lifecycle
    tests.append("threshold boundary reopens one issue and clears its old resolution")
    assert not weather.ingest(high, boundary)["inserted"]
    tests.append("duplicate observation is idempotent")
    revised = forecast(boundary, humidity=76)
    prior = list(iris.sql.exec("SELECT uid,payloadHash FROM CrunchCo.WeatherObservation"))
    revision = weather.ingest(revised, boundary)
    assert revision["inserted"] and revision["observationId"] != alert["observationId"]
    assert set(map(tuple, prior)).issubset(
        set(map(tuple, iris.sql.exec("SELECT uid,payloadHash FROM CrunchCo.WeatherObservation")))
    )
    updated = weather.latest(boundary)
    assert (
        updated["observation"]["humidity"] == 76
        and updated["issues"][0]["observationId"] == revision["observationId"]
    )
    tests.append("provider revision is appended and latest issue points to it")
    assert not weather.ingest(revised, boundary)["inserted"]
    tests.append("repeated provider revision is idempotent")
    restored = weather.ingest(high, boundary)
    assert restored["inserted"] and weather.latest(boundary)["observation"]["humidity"] == 75
    tests.append("provider reversion is a new preserved revision")
    try:
        weather.ingest(normal, boundary)
    except ValueError:
        tests.append("older observation cannot replace newer issue state")
    else:
        raise AssertionError("older provider time accepted")
finally:
    iris.execute("trollback")
assert snapshot() == before

report = {
    "status": "operations_native_kpi_weather_verified",
    "native_supplier_kpi_groups": groups,
    "inventory_products": len(result["inventory"]),
    "stock_summary": result["stockSummary"],
    "late_sales_orders": result["lateSalesOrderCount"],
    "sales_cutoffs_checked": 3,
    "ordered_value_groups": len(revenue),
    "weather_checks": tests,
    "weather_tests_rolled_back": True,
    "http_ui": "requires separate browser verification",
}
(root / "evidence/operations-verification.json").write_text(json.dumps(report, indent=2))
print(json.dumps(report))
