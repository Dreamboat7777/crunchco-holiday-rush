import os,sys,pathlib,json,runpy,hashlib,datetime
import iris
APP=pathlib.Path(os.environ.get('CRUNCHCO_APP_ROOT','/app'))
STATE=pathlib.Path(os.environ.get('CRUNCHCO_STATE_ROOT','/state'))
EVIDENCE=STATE/'evidence';EVIDENCE.mkdir(parents=True,exist_ok=True)
os.environ['CRUNCHCO_EVIDENCE_DIR']=str(EVIDENCE)
sys.path[:0]=[str(APP/'tools'),str(APP/'python')]
runpy.run_path(str(APP/'tools/read_schema.py'))
from prepare_full import prepare,canon,compare
data,refs,schema,*_=prepare()
counts={t:int(list(iris.sql.exec('SELECT COUNT(*) FROM SC_Data.'+t))[0][0]) for t in data}
if all(n==0 for n in counts.values()):
    runpy.run_path(str(APP/'tools/import_full.py'))
    import_mode='clean first import and idempotent repeat'
else:
    actual={}
    for t in data:
        cols=list(data[t][0])
        actual[t]=[{c:canon(v,schema[t,c]) for c,v in zip(cols,r)} for r in iris.sql.exec('SELECT '+','.join('"'+c+'"' for c in cols)+' FROM SC_Data.'+t)]
    compare(actual,data)
    import_mode='existing exact dataset verified; no re-import'
order=['InventoryEligible.cls','NextExpiringLot.cls','PurchaseDelivery.cls','Dashboard.cls','WeatherObservation.cls','SupplierCube.cls','StockCube.cls','HumidityCube.cls','KpiBridge.cls','Operations.cls','Rest.cls','Warehouse.cls','FullAcceptance.cls']
for name in order:iris.check_status(iris.cls("%SYSTEM.OBJ").Load(str(APP/'src'/name),'ck'))
iris.check_status(iris.cls('CrunchCo.Rest').Install())
import weather
weather_status={'state':'unavailable','reason':'Weather provider response not supplied'}
provider=STATE/'weather-provider.json'
if provider.exists():
    try:weather_status=weather.ingest(json.loads(provider.read_text()))
    except (ValueError,KeyError,RuntimeError) as exc:weather_status={'state':'error','reason':str(exc)}
for cube in ['CrunchCoSupplierCube','CrunchCoInventoryCube','CrunchCoHumidityCube']:
    iris.check_status(iris.cls('%DeepSee.Utils')._BuildCube(cube))
B=iris.cls('CrunchCo.KpiBridge');native=[]
for definition in json.loads((APP/'config/kpis.json').read_text()):
    name=definition['name'];existing=json.loads(B.Definition(name))
    if existing.get('Status')=='Error' and existing.get('Message')=='No Kpi with given name':
        B.Create(json.dumps(definition))
    else:
        # Refuse to overwrite local changes to KPI semantics.
        for key in ['name','baseObject','status']:assert existing[key]==definition[key],name+' definition conflict'
        for key in ['cube','kpiMeasure','valueType','kpiConditions','baseConditions']:
            assert existing['deepseeKpiSpec'].get(key,[])==definition['deepseeKpiSpec'].get(key,[]),name+' specification conflict'
    dimension=definition['deepseeKpiSpec'].get('kpiDimensions',[])
    value=json.loads(B.Capture(name,dimension[0]['name'] if dimension else ''))
    assert 'values' in value,(name,value)
    native.append({'definition':json.loads(B.Definition(name)),'values':value})
(EVIDENCE/'native-kpi.json').write_text(json.dumps(native,indent=2))
runpy.run_path(str(APP/'tools/prepare_full.py'),run_name='__main__')
import operations
baseline=operations.query('2026-12-11T00:00:00',21)
(EVIDENCE/'operations-baseline.json').write_text(json.dumps(baseline,default=str,indent=2))
report={'status':'ready','runId':os.environ.get('CRUNCHCO_RUN_ID'),'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'officialCommit':'90f15b90705043aab2cd79092db925acc3604a62','importMode':import_mode,'sourceRows':sum(len(v) for v in data.values()),'weather':weather_status,'httpUi':'requires user authentication; not claimed by bootstrap'}
(EVIDENCE/'bootstrap.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report))
