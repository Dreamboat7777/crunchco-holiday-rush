"""Read-only warehouse decisions over SCO tables. Business timestamps are naive."""

import collections, datetime as dt, decimal, json
import iris
import weather

D = decimal.Decimal


def rows(table, columns):
    return (
        dict(zip(columns, r))
        for r in iris.sql.exec("SELECT " + ",".join(columns) + " FROM " + table)
    )


def dec(x):
    return D(str(x or 0))


def iso(x):
    return str(x).replace(" ", "T") if x is not None else None


def parse(x):
    return dt.datetime.fromisoformat(str(x)) if x else None


def metric(n, d):
    return {"numerator": n, "denominator": d, "percent": 100 * n / d if d else None}


def sales_summary(stamp):
    """Count an order only once, even if several of its lines are short."""
    cutoff = stamp.strftime("%Y-%m-%d %H:%M:%S")
    # Sum delivered quantities by line before deciding whether the order is late.
    # Distinct and group-by can change UID case under IRIS SQLUPPER collation.
    sql = """
        SELECT l.salesOrderId
        FROM SC_Data.SalesOrderLine l
        JOIN SC_Data.SalesOrder o ON o.uid = l.salesOrderId
        LEFT JOIN (
            SELECT sl.salesOrderLineId, SUM(sl.quantityShipped) AS received
            FROM SC_Data.SalesShipmentLine sl
            JOIN SC_Data.SalesShipment s ON s.uid = sl.salesShipmentId
            WHERE s.status = 'Delivered' AND s.deliveredDateTime <= CAST(? AS TIMESTAMP)
            GROUP BY sl.salesOrderLineId
        ) d ON d.salesOrderLineId = l.uid
        WHERE o.requestedDeliveryDate < CAST(? AS TIMESTAMP)
          AND l.quantity > COALESCE(d.received, 0)
    """
    late = {row[0] for row in iris.sql.exec(sql, cutoff, cutoff)}
    totals = iris.sql.exec(
        """
        SELECT productId, valueCurrency, SUM("value")
        FROM SC_Data.SalesOrderLine
        GROUP BY productId, valueCurrency
        ORDER BY productId, valueCurrency
    """
    )
    revenue = [
        {"productId": p, "currency": currency, "value": float(value or 0)}
        for p, currency, value in totals
    ]
    return sorted(late), revenue


def query(asof, days):
    stamp = dt.datetime.fromisoformat(asof)
    boundary = stamp + dt.timedelta(days=int(days))
    suppliers = {
        r["uid"]: {
            "supplierId": r["uid"],
            "name": r["name"],
            "requested": metric(0, 0),
            "committed": metric(0, 0),
            "requestedLate": 0,
            "committedLate": 0,
            "pendingOverdue": 0,
            "lateShipmentIds": [],
        }
        for r in rows("SC_Data.Supplier", ["uid", "name"])
    }
    po = {r["uid"]: r for r in rows("SC_Data.PurchaseOrder", ["uid", "supplierId"])}
    links = collections.defaultdict(set)
    for line in rows("SC_Data.SupplyShipmentLine", ["supplyShipmentId", "purchaseOrderId"]):
        links[line["supplyShipmentId"]].add(line["purchaseOrderId"])
    shipments = rows(
        "SC_Data.SupplyShipment",
        [
            "uid",
            "supplierId",
            "status",
            "deliveredDateTime",
            "requestedTimeOfArrival",
            "committedTimeOfArrival",
        ],
    )
    for shipment in shipments:
        if shipment["uid"] not in links:
            continue
        if any(po[p]["supplierId"] != shipment["supplierId"] for p in links[shipment["uid"]]):
            raise ValueError("Supplier/order relationship mismatch")
        actual = parse(shipment["deliveredDateTime"])
        delivered = shipment["status"] == "Delivered" and actual and actual <= stamp
        supplier = suppliers[shipment["supplierId"]]
        for basis in ["requested", "committed"]:
            target = parse(shipment[basis + "TimeOfArrival"])
            if delivered and target:
                supplier[basis]["denominator"] += 1
                supplier[basis]["numerator"] += int(actual <= target)
                supplier[basis + "Late"] += int(actual > target)
                if basis == "committed" and actual > target:
                    supplier["lateShipmentIds"].append(shipment["uid"])
        promised = parse(shipment["committedTimeOfArrival"])
        if not delivered and promised and promised < stamp:
            supplier["pendingOverdue"] += 1
    for supplier in suppliers.values():
        for basis in ["requested", "committed"]:
            m = supplier[basis]
            supplier[basis] = metric(m["numerator"], m["denominator"])
    products = {r["uid"]: r["name"] for r in rows("SC_Data.Product", ["uid", "name"])}
    groups = collections.defaultdict(list)
    for r in rows(
        "SC_Data.ProductInventory",
        ["uid", "productId", "siteLocationId", "quantity", "quantityUom", "expirationDate"],
    ):
        groups[r["productId"]].append(r)
    inventory = []
    for product, name in products.items():
        stock = groups[product]
        units = {r["quantityUom"] for r in stock}
        if len(units) > 1 or (stock and None in units):
            raise ValueError("Mixed or missing stock units")
        physical = expired = soon = eligible = D(0)
        selected = selected_order = None
        for row in stock:
            quantity = dec(row["quantity"])
            physical += quantity
            expiry = parse(row["expirationDate"])
            if quantity <= 0 or expiry is None:
                continue
            if expiry <= stamp:
                expired += quantity
            elif expiry <= boundary:
                soon += quantity
            else:
                eligible += quantity
                order = (expiry, row["uid"])
                if selected_order is None or order < selected_order:
                    selected = row
                    selected_order = order
        inventory.append(
            {
                "productId": product,
                "name": name,
                "physical": float(physical),
                "expired": float(expired),
                "withinThreshold": float(soon),
                "eligible": float(eligible),
                "quantityUom": next(iter(units), "Each"),
                "nextLot": (
                    {
                        "inventoryId": selected["uid"],
                        "quantity": float(selected["quantity"]),
                        "expirationDate": iso(selected["expirationDate"]),
                        "siteLocationId": selected["siteLocationId"],
                    }
                    if selected
                    else None
                ),
            }
        )
    overall = {
        key: sum(r[key] for r in inventory)
        for key in ["physical", "expired", "withinThreshold", "eligible"]
    }
    overall["withinThresholdPercent"] = (
        100 * overall["withinThreshold"] / overall["physical"] if overall["physical"] else None
    )
    late, revenue = sales_summary(stamp)
    native = {
        name: json.loads(iris.cls("CrunchCo.KpiBridge").Cached("CrunchCo" + name + "OTD"))
        for name in ["Requested", "Committed"]
    }
    cutoff = iris.cls("CrunchCo.SupplierCube").Cutoff().replace(" ", "T")
    for value in native.values():
        if "values" not in value:
            raise ValueError("Native Business KPI snapshot not prepared")
    return {
        "ok": True,
        "asOf": asof,
        "minimumShelfLifeDays": int(days),
        "boundary": boundary.isoformat(),
        "suppliers": sorted(
            suppliers.values(),
            key=lambda s: (
                s["committed"]["percent"] if s["committed"]["percent"] is not None else 101,
                s["supplierId"],
            ),
        ),
        "inventory": inventory,
        "stockSummary": overall,
        "lateSalesOrderCount": len(late),
        "lateSalesOrderIds": late,
        "orderedRevenueByProduct": revenue,
        "weather": weather.latest(),
        "nativeKpis": {"asOf": cutoff, "matchesBusinessTime": asof == cutoff, "values": native},
        "source": {
            "namespace": "SC",
            "inventory": "stored snapshot; historical receipts are never added",
            "supplier": "distinct PO-linked supply shipments; Delivered and actual <= asOf; target-specific denominator",
            "revenue": "ordered sales-line value, not realized revenue",
            "time": "naive business time; weather timestamps separately use UTC",
        },
    }
