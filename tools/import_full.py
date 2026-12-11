import os,sys,pathlib,json,hashlib,datetime
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
import iris
from prepare_full import prepare,canon,compare,mutations
ROOT=pathlib.Path(os.environ.get('CRUNCHCO_APP_ROOT','/app'));out=pathlib.Path(os.environ.get('CRUNCHCO_EVIDENCE_DIR','/state/evidence'))
assert iris.system.Process.NameSpace()=='SC'
data,mapping,schema,sidecar,refs=prepare()
order=['Location','Product','Carrier','Customer','Supplier','BOM','DemandPlan','InventoryThreshold','ProductInventory','PurchaseOrder','PurchaseOrderLine','SupplyShipment','SupplyShipmentLine','SalesOrder','SalesOrderLine','SalesShipment','SalesShipmentLine']
def query(sql,*args):return list(iris.sql.exec(sql,*args))
def count():return {t:int(query('SELECT COUNT(*) FROM SC_Data.'+t)[0][0]) for t in order}
baseline=count()
(out/'baseline-counts.json').write_text(json.dumps(baseline,indent=2))
assert all(v==0 for v in baseline.values()),'ABORT: isolated database must be empty'
def snapshot():
    mapped={};complete={}
    for table in order:
        cols=list(data[table][0])
        raw=query('SELECT '+','.join('"'+c+'"' for c in cols)+' FROM SC_Data.'+table+' ORDER BY uid')
        mapped[table]=[{c:canon(v,schema[table,c]) for c,v in zip(cols,row)} for row in raw]
        complete[table]=[list(r) for r in query('SELECT * FROM SC_Data.'+table+' ORDER BY uid')]
    return mapped,complete
inserted={}
iris.execute('tstart')
try:
    for table in order:
        cols=list(data[table][0])
        sql='INSERT INTO SC_Data.'+table+' ('+','.join('"'+c+'"' for c in cols)+') VALUES ('+','.join('?' for c in cols)+')'
        cache={}
        n=0
        for row in data[table]:
            mask=tuple(row[c] is not None for c in cols)
            if mask not in cache:
                sql='INSERT INTO SC_Data.'+table+' ('+','.join(chr(34)+c+chr(34) for c in cols)+') VALUES ('+','.join('?' if present else 'NULL' for present in mask)+')'
                statement=iris.cls('%SQL.Statement')._New(1);iris.check_status(statement._Prepare(sql));cache[mask]=statement
            result=cache[mask]._Execute(*[row[c] for c in cols if row[c] is not None])
            if result._SQLCODE<0:raise RuntimeError(str(result._SQLCODE)+' '+result._Message+' '+table+'/'+row['uid'])
            n+=result._ROWCOUNT
        inserted[table]=n
    actual,first=snapshot();compare(actual,data)
    iris.execute('tcommit')
except:
    iris.execute('trollback');raise
# Repeat import preflight: compare complete content before skipping existing identities.
actual,before=snapshot();compare(actual,data)
repeat={}
iris.execute('tstart')
try:
    for table in order:
        cols=list(data[table][0])
        sql='INSERT INTO SC_Data.'+table+' ('+','.join('"'+c+'"' for c in cols)+') SELECT '+','.join('?' for c in cols)+' WHERE NOT EXISTS (SELECT 1 FROM SC_Data.'+table+' WHERE uid=?)'
        cache={};n=0
        for row in data[table]:
            mask=tuple(row[c] is not None for c in cols)
            if mask not in cache:
                sql='INSERT INTO SC_Data.'+table+' ('+','.join(chr(34)+c+chr(34) for c in cols)+') SELECT '+','.join('?' if present else 'NULL' for present in mask)+' WHERE NOT EXISTS (SELECT 1 FROM SC_Data.'+table+' WHERE uid=?)'
                statement=iris.cls('%SQL.Statement')._New(1);iris.check_status(statement._Prepare(sql));cache[mask]=statement
            r=cache[mask]._Execute(*[row[c] for c in cols if row[c] is not None],row['uid'])
            if r._SQLCODE<0:raise RuntimeError(str(r._SQLCODE)+' '+r._Message)
            n+=r._ROWCOUNT
        repeat[table]=n
    actual,second=snapshot();compare(actual,data)
    assert first==before==second,'repeat modified internal IDs or unmapped columns'
    assert all(v==0 for v in repeat.values())
    iris.execute('tcommit')
except:
    iris.execute('trollback');raise
report={'status':'full_import_readback_passed','timestamp':datetime.datetime.now(datetime.timezone.utc).isoformat(),'namespace':'SC','runtimeHost':os.environ.get('HOSTNAME'),'composeProject':os.environ.get('CRUNCHCO_COMPOSE_PROJECT'),'baseline':baseline,'first_inserted':inserted,'repeat_inserted':repeat,'total_rows':sum(inserted.values()),'mapped_values_equal':True,'all_columns_and_internal_ids_unchanged_on_repeat':True,'references_checked':refs,'mutation_checks':mutations(data),'inventory_quantity':str(query('SELECT SUM(quantity) FROM SC_Data.ProductInventory')[0][0])}
for label,value in [('first-snapshot',first),('second-snapshot',second),('database-verification',report)]:
    (out/(label+'.json')).write_text(json.dumps(value,default=str,indent=2)+'\n')
print(json.dumps(report))

