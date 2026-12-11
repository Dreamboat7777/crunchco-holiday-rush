"""Read-only warehouse decisions over SCO tables. Business timestamps are naive."""
import collections,datetime as dt,decimal,json
import iris
import weather
D=decimal.Decimal
def rows(table,columns):
    return [dict(zip(columns,r)) for r in iris.sql.exec('SELECT '+','.join(columns)+' FROM '+table)]
def dec(x):return D(str(x or 0))
def iso(x):return str(x).replace(' ','T') if x is not None else None
def parse(x):return dt.datetime.fromisoformat(str(x)) if x else None
def metric(n,d):return {'numerator':n,'denominator':d,'percent':100*n/d if d else None}
def query(asof,days):
    stamp=dt.datetime.fromisoformat(asof);boundary=stamp+dt.timedelta(days=int(days))
    suppliers={r['uid']:{'supplierId':r['uid'],'name':r['name'],'requested':metric(0,0),'committed':metric(0,0),'requestedLate':0,'committedLate':0,'pendingOverdue':0,'lateShipmentIds':[]} for r in rows('SC_Data.Supplier',['uid','name'])}
    po={r['uid']:r for r in rows('SC_Data.PurchaseOrder',['uid','supplierId'])}
    links=collections.defaultdict(set)
    for line in rows('SC_Data.SupplyShipmentLine',['supplyShipmentId','purchaseOrderId']):links[line['supplyShipmentId']].add(line['purchaseOrderId'])
    shipments=rows('SC_Data.SupplyShipment',['uid','supplierId','status','deliveredDateTime','requestedTimeOfArrival','committedTimeOfArrival','estimatedTimeOfArrival'])
    for shipment in shipments:
        if shipment['uid'] not in links:continue
        if any(po[p]['supplierId']!=shipment['supplierId'] for p in links[shipment['uid']]):raise ValueError('Supplier/order relationship mismatch')
        actual=parse(shipment['deliveredDateTime']);delivered=shipment['status']=='Delivered' and actual and actual<=stamp
        supplier=suppliers[shipment['supplierId']]
        for basis in ['requested','committed']:
            target=parse(shipment[basis+'TimeOfArrival'])
            if delivered and target:
                supplier[basis]['denominator']+=1
                supplier[basis]['numerator']+=int(actual<=target)
                supplier[basis+'Late']+=int(actual>target)
                if basis=='committed' and actual>target:supplier['lateShipmentIds'].append(shipment['uid'])
        promised=parse(shipment['committedTimeOfArrival'])
        if not delivered and promised and promised<stamp:supplier['pendingOverdue']+=1
    for supplier in suppliers.values():
        for basis in ['requested','committed']:
            m=supplier[basis];supplier[basis]=metric(m['numerator'],m['denominator'])
    products={r['uid']:r['name'] for r in rows('SC_Data.Product',['uid','name'])}
    groups=collections.defaultdict(list)
    for r in rows('SC_Data.ProductInventory',['uid','productId','siteLocationId','quantity','quantityUom','expirationDate']):groups[r['productId']].append(r)
    inventory=[]
    for product,name in products.items():
        stock=groups[product]; units={r['quantityUom'] for r in stock}
        if len(units)>1 or (stock and None in units):raise ValueError('Mixed or missing stock units')
        physical=sum(dec(r['quantity']) for r in stock)
        positive=[r for r in stock if dec(r['quantity'])>0 and r['expirationDate']]
        expired=sum(dec(r['quantity']) for r in positive if parse(r['expirationDate'])<=stamp)
        soon=sum(dec(r['quantity']) for r in positive if stamp<parse(r['expirationDate'])<=boundary)
        good=sorted([r for r in positive if parse(r['expirationDate'])>boundary],key=lambda r:(parse(r['expirationDate']),r['uid']))
        selected=good[0] if good else None
        inventory.append({'productId':product,'name':name,'physical':float(physical),'expired':float(expired),'withinThreshold':float(soon),'eligible':float(sum(dec(r['quantity']) for r in good)),'quantityUom':next(iter(units),'Each'),'nextLot':{'inventoryId':selected['uid'],'quantity':float(selected['quantity']),'expirationDate':iso(selected['expirationDate']),'siteLocationId':selected['siteLocationId']} if selected else None})
    overall={key:sum(r[key] for r in inventory) for key in ['physical','expired','withinThreshold','eligible']}
    overall['withinThresholdPercent']=100*overall['withinThreshold']/overall['physical'] if overall['physical'] else None
    # Orders at risk use requested delivery dates and delivered lines as of cutoff.
    sales={r['uid']:r for r in rows('SC_Data.SalesOrder',['uid','requestedDeliveryDate','customerId'])}
    sships={r['uid']:r for r in rows('SC_Data.SalesShipment',['uid','status','deliveredDateTime'])}
    delivered=collections.defaultdict(lambda:D(0))
    for line in rows('SC_Data.SalesShipmentLine',['salesOrderLineId','salesShipmentId','quantityShipped']):
        shipment=sships[line['salesShipmentId']];actual=parse(shipment['deliveredDateTime'])
        if shipment['status']=='Delivered' and actual and actual<=stamp:delivered[line['salesOrderLineId']]+=dec(line['quantityShipped'])
    late=set();revenue=collections.defaultdict(lambda:D(0))
    for line in rows('SC_Data.SalesOrderLine',['uid','salesOrderId','productId','quantity','value','valueCurrency']):
        order=sales[line['salesOrderId']];target=parse(order['requestedDeliveryDate'])
        if target and target<stamp and dec(line['quantity'])>delivered[line['uid']]:late.add(line['salesOrderId'])
        revenue[(line['productId'],line['valueCurrency'])]+=dec(line['value'])
    native={name:json.loads(iris.cls('CrunchCo.KpiBridge').Cached('CrunchCo'+name+'OTD')) for name in ['Requested','Committed']}
    cutoff=iris.cls('CrunchCo.SupplierCube').Cutoff().replace(' ','T')
    for value in native.values():
        if 'values' not in value:raise ValueError('Native Business KPI snapshot not prepared')
    return {'ok':True,'asOf':asof,'minimumShelfLifeDays':int(days),'boundary':boundary.isoformat(),'suppliers':sorted(suppliers.values(),key=lambda s:(s['committed']['percent'] if s['committed']['percent'] is not None else 101,s['supplierId'])),'inventory':inventory,'stockSummary':overall,'lateSalesOrderCount':len(late),'lateSalesOrderIds':sorted(late),'orderedRevenueByProduct':[{'productId':p,'currency':c,'value':float(v)} for (p,c),v in sorted(revenue.items())],'weather':weather.latest(),'nativeKpis':{'asOf':cutoff,'matchesBusinessTime':asof==cutoff,'values':native},'source':{'namespace':'SC','inventory':'stored snapshot; historical receipts are never added','supplier':'distinct PO-linked supply shipments; Delivered and actual <= asOf; target-specific denominator','revenue':'ordered sales-line value, not realized revenue','time':'naive business time; weather timestamps separately use UTC'}}
