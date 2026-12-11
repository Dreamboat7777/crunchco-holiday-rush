"""Full official CSV preparation and strict readback checks; isolated runtime only."""
import os,csv,hashlib,json,pathlib,datetime,decimal,copy
ROOT=pathlib.Path(os.environ.get("CRUNCHCO_APP_ROOT",pathlib.Path(__file__).resolve().parents[1]))
EVIDENCE=pathlib.Path(os.environ.get("CRUNCHCO_EVIDENCE_DIR",ROOT/"work/evidence"))
from dataset_source import load_manifest,verify_directory
DATASET=pathlib.Path(os.environ.get("CRUNCHCO_DATASET_DIR",ROOT/"work/dataset"))
def require(value,message):
    if not value: raise ValueError(message)
def maps():
    old=json.loads((ROOT/'sample-mapping.json').read_text())
    result={t['source_file']:{'table':t['target_table'],'fields':{f['source_column']:f['target']['column'] if f['target'] else None for f in t['fields']}} for t in old['tables']}
    def add(file,table,fields): result[file]={'table':table,'fields':fields}
    add('customers.csv','Customer',dict(result['suppliers.csv']['fields']))
    add('inventoryThresholds.csv','InventoryThreshold',dict(zip(['id','LocationId','ProductId','UpperThreshold','LowerThreshold'],['uid','siteLocationId','productId','quantityUpperThreshold','quantityLowerThreshold'])))
    add('demandPlan.csv','DemandPlan',dict(zip(['ID','Product','Location','StartDate','PeriodLength','Quantity','QuantityUOM'],['uid','productId','locationId','startDate','timeFrameDays','quantity','quantityUom'])))
    add('BOM.csv','BOM',dict(zip(['bomid','ProductId','ItemId','Parent Item Id','Quantity','Unit of Measure','Is Alternate','SubstituteFor'],['uid','productId','itemId','parentItemId','quantity','unitOfMeasure','isAlternate','substituteFor'])))
    order={k:('customerId' if v=='supplierId' else v) for k,v in result['purchaseOrders.csv']['fields'].items()}
    order['CustomerId']=order.pop('SupplierId');order.update(Type=None,CommittedShipDate='committedShipDate',CommittedDeliveryDate='committedDeliveryDate')
    add('salesOrders.csv','SalesOrder',order)
    add('salesOrderLines.csv','SalesOrderLine',{k:v.replace('purchaseOrder','salesOrder') for k,v in result['purchaseOrderLines.csv']['fields'].items()})
    shipment={('CustomerId' if k=='SupplierId' else k):('customerId' if v=='supplierId' else v) for k,v in result['supplyShipments.csv']['fields'].items()}
    add('salesShipments.csv','SalesShipment',shipment)
    add('salesShipmentLines.csv','SalesShipmentLine',{k:v.replace('supplyShipment','salesShipment').replace('purchaseOrder','salesOrder') for k,v in result['supplyShipmentLines.csv']['fields'].items()})
    return result
def canon(value,kind):
    if value is None or str(value).strip()=='': return None
    if kind in ['numeric','integer','bigint','bit']:
        if kind=='bit' and str(value).upper() in ['YES','NO']: return str(int(str(value).upper()=='YES'))
        number=decimal.Decimal(str(value));require(number.is_finite(),'nonfinite number')
        return format(number.normalize(),'f')
    if kind=='timestamp':
        d=datetime.datetime.fromisoformat(str(value));require(d.tzinfo is None,'timezone not expected')
        return d.strftime('%Y-%m-%d %H:%M:%S')
    return str(value)
def validate_relations(data):
    ids={}
    for table,rows in data.items():
        ids[table]={r['uid'] for r in rows}
        require(len(ids[table])==len(rows) and None not in ids[table],'duplicate or missing uid: '+table)
    refs=0
    common={'productId':'Product','siteLocationId':'Location','locationId':'Location','primaryLocationId':'Location','shipToLocationId':'Location','originLocationId':'Location','destinationLocationId':'Location','supplierId':'Supplier','customerId':'Customer','carrierId':'Carrier','purchaseOrderId':'PurchaseOrder','purchaseOrderLineId':'PurchaseOrderLine','supplyShipmentId':'SupplyShipment','salesOrderId':'SalesOrder','salesOrderLineId':'SalesOrderLine','salesShipmentId':'SalesShipment'}
    for table,rows in data.items():
        rules=dict(common)
        if table=='BOM':rules.update(itemId='Product',parentItemId='Product',substituteFor='Product')
        for row in rows:
            for col,target in rules.items():
                if row.get(col) is not None:
                    require(row[col] in ids[target],f'orphan {table}.{col}/{row["uid"]}')
                    refs+=1
    for shipment,line,prefix in [('SupplyShipmentLine','PurchaseOrderLine','purchase'),('SalesShipmentLine','SalesOrderLine','sales')]:
        index={r['uid']:r for r in data[line]}
        for row in data[shipment]:
            parent=index[row[prefix+'OrderLineId']]
            for col,parentcol in [(prefix+'OrderId',prefix+'OrderId'),(prefix+'OrderLineNumber','lineNumber'),('productId','productId'),('unitOfMeasure','unitOfMeasure')]:
                require(row[col]==parent[parentcol],f'line mismatch {shipment}.{col}/{row["uid"]}')
    return refs
def prepare():
    manifest=load_manifest(ROOT)
    verify_directory(DATASET,manifest)
    mapping=maps()
    schema={(r[0],r[1]):r[2] for r in json.loads((EVIDENCE/'schema.json').read_text())}
    scales={(r[0],r[1]):r[5] for r in json.loads((EVIDENCE/'schema.json').read_text())}
    data={};sidecar=[]
    for file in manifest['files']:
        path=DATASET/file['name']
        require(hashlib.sha256(path.read_bytes()).hexdigest()==file['sha256'],'source content changed: '+file['name'])
        spec=mapping[file['name']];table=spec['table']
        reader=csv.DictReader(path.open());require(set(reader.fieldnames)==set(spec['fields']),'headers differ '+file['name'])
        rows=[]
        for raw in reader:
            require(None not in raw and None not in raw.values(),'malformed csv')
            row={}
            for field,column in spec['fields'].items():
                if column is None:sidecar.append({'table':table,'source_id':raw.get('ID'),'field':field,'value':raw[field]});continue
                require((table,column) in schema,'unknown field '+table+'.'+column)
                value=canon(raw[field],schema[table,column])
                if value is not None and schema[table,column]=='numeric':
                    number=decimal.Decimal(value); rounded=number.quantize(decimal.Decimal(1).scaleb(-int(scales[table,column])))
                    require(abs(number-rounded)<=decimal.Decimal('0.00000001'),'material numeric precision loss')
                    if number!=rounded:sidecar.append({'table':table,'source_id':raw.get('ID'),'field':field,'raw':raw[field],'normalized':str(rounded),'reason':'official CSV floating point residue; target SQL scale; delta <= 1e-8'})
                    value=canon(rounded,'numeric')
                row[column]=value
            rows.append(row)
        require(len(rows)==file['rows'],'count differs')
        data[table]=rows
    refs=validate_relations(data)
    return data,mapping,schema,sidecar,refs
def compare(actual,expected):
    require(set(actual)==set(expected),'tables differ')
    for table,rows in expected.items():
        got=actual[table];require(len(got)==len(rows),'count differs: '+table)
        index={r['uid']:r for r in got}
        require(len(index)==len(got),'duplicate readback uid: '+table)
        for row in rows:require(index.get(row['uid'])==row,'mapped content differs: '+table+'/'+row['uid'])
def mutations(data):
    checks=[]
    changed=copy.deepcopy(data);changed['ProductInventory'][0]['quantity']='99999'
    try:compare(changed,data)
    except ValueError:checks.append('same-count-content-change rejected')
    changed=copy.deepcopy(data);changed['ProductInventory'][1]['uid']=changed['ProductInventory'][0]['uid']
    try:validate_relations(changed)
    except ValueError:checks.append('duplicate-inventory-id rejected')
    changed=copy.deepcopy(data);changed['SupplyShipmentLine'][0]['purchaseOrderLineId']='missing'
    try:validate_relations(changed)
    except ValueError:checks.append('shipment-without-PO-line rejected')
    require(len(checks)==3,'mutation escaped validation')
    return checks
if __name__=='__main__':
    data,mapping,schema,sidecar,refs=prepare()
    report={'status':'source_preflight_passed','rows':sum(map(len,data.values())),'counts':{k:len(v) for k,v in data.items()},'references':refs,'mutation_checks':mutations(data),'preserved_unmapped_fields':sidecar}
    (EVIDENCE/'full-mapping.json').write_text(json.dumps(mapping,indent=2))
    (EVIDENCE/'source-preflight.json').write_text(json.dumps(report,indent=2))
    print({k:v for k,v in report.items() if k!='preserved_unmapped_fields'})

