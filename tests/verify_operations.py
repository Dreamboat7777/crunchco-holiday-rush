import os,pathlib,sys,json,datetime,copy,decimal
sys.path.insert(0,os.environ.get('CRUNCHCO_APP_ROOT','/app')+'/python')
sys.path.insert(0,os.environ.get('CRUNCHCO_APP_ROOT','/app')+'/tools')
import iris,operations,weather
from prepare_full import prepare
root=pathlib.Path(os.environ.get('CRUNCHCO_STATE_ROOT','/state'));data,*_=prepare()
result=operations.query('2026-12-11T00:00:00',21)
(root/'evidence/operations-baseline.json').write_text(json.dumps(result,default=str,indent=2)+'\n')
# Independent native KPI facts against source CSV at the fixed cutoff.
by_supplier={s['supplierId']:s for s in result['suppliers']}
for name,value in result['nativeKpis']['values'].items():
    basis=name.lower()
    for entry in value['values']:
        expected=by_supplier[entry['label']][basis]
        assert entry['details']['rawValue']==expected['numerator']
        assert entry['details']['baseValue']==expected['denominator']
assert result['stockSummary']['physical']==122783
part=next(p for p in result['inventory'] if p['productId']=='PART006')
assert part['nextLot']['quantity']==250 and part['eligible']==2670
# Weather failure and lifecycle cases use nested transactions; no fixture survives.
raw=json.loads((root/'weather-provider.json').read_text())
now=weather.utc(raw['current']['time']+'Z')
tests=[]
for label,change in [
 ('out of range',lambda x:x['current'].update(relative_humidity_2m=101)),
 ('invalid current units',lambda x:x['current_units'].update(relative_humidity_2m='fraction')),
 ('wrong warehouse',lambda x:x.update(latitude=0)),
 ('non UTC timezone',lambda x:x.update(utc_offset_seconds=3600)),
 ('incomplete hourly data',lambda x:x['hourly'].update(relative_humidity_2m=[])),
 ('missing forecast units',lambda x:x.pop('hourly_units')),
]:
    changed=copy.deepcopy(raw);change(changed)
    try:weather.normalized(changed,now)
    except (ValueError,KeyError):tests.append(label)
    else:raise AssertionError(label)
try:weather.normalized(raw,now+datetime.timedelta(hours=3))
except ValueError:tests.append('stale provider rejected')
else:raise AssertionError('stale')
assert weather.latest(now+datetime.timedelta(hours=3))['state']=='stale'
tests.append('stale display')
before=list(iris.sql.exec('SELECT uid,status,triggerObjectId,description FROM SC_Data.Issue ORDER BY uid'))
obs_before=list(iris.sql.exec('SELECT uid,payloadHash FROM CrunchCo.WeatherObservation ORDER BY uid'))
iris.execute('tstart')
try:
    normal=copy.deepcopy(raw);normal['current']['time']=(now+datetime.timedelta(minutes=30)).strftime('%Y-%m-%dT%H:%M');normal['current']['relative_humidity_2m']=50
    normal['hourly']['relative_humidity_2m']=[50]*len(normal['hourly']['time'])
    normal_result=weather.ingest(normal,now+datetime.timedelta(minutes=30))
    assert not normal_result['risk']
    assert weather.latest(now+datetime.timedelta(minutes=30))['issues'][0]['status']=='closed'
    tests.append('recovery closes existing issue')
    high=copy.deepcopy(normal);high['current']['time']=(now+datetime.timedelta(minutes=90)).strftime('%Y-%m-%dT%H:%M');high['current']['relative_humidity_2m']=75
    alert=weather.ingest(high,now+datetime.timedelta(minutes=90))
    assert alert['risk'];assert weather.latest(now+datetime.timedelta(minutes=90))['issues'][0]['status']=='open'
    assert len(list(iris.sql.exec("SELECT uid FROM SC_Data.Issue WHERE uid='CRUNCHCO-HUMIDITY-LOC-WARE-001'")))==1
    tests.append('threshold boundary reopens same issue')
    assert not weather.ingest(high,now+datetime.timedelta(minutes=90))['inserted'];tests.append('duplicate observation is idempotent')
    revised=copy.deepcopy(high);revised['current']['relative_humidity_2m']=76
    prior=list(iris.sql.exec('SELECT uid,payloadHash FROM CrunchCo.WeatherObservation ORDER BY uid'))
    revision=weather.ingest(revised,now+datetime.timedelta(minutes=91))
    assert revision['inserted'] and revision['observationId']!=alert['observationId']
    assert set(map(tuple,prior)).issubset(set(map(tuple,iris.sql.exec('SELECT uid,payloadHash FROM CrunchCo.WeatherObservation ORDER BY uid'))))
    latest=weather.latest(now+datetime.timedelta(minutes=91))
    assert latest['observation']['humidity']==76 and latest['issues'][0]['observationId']==revision['observationId']
    tests.append('provider revision is appended and latest issue points to it')
    assert not weather.ingest(revised,now+datetime.timedelta(minutes=92))['inserted']
    tests.append('repeated provider revision is idempotent')
    restored=weather.ingest(high,now+datetime.timedelta(minutes=93))
    assert restored['inserted'] and weather.latest(now+datetime.timedelta(minutes=93))['observation']['humidity']==75
    tests.append('provider reversion is a new preserved revision')
    try:weather.ingest(normal,now+datetime.timedelta(minutes=94))
    except ValueError:tests.append('older observation cannot replace newer issue state')
    else:raise AssertionError('older provider time accepted')
finally:iris.execute('trollback')
assert list(iris.sql.exec('SELECT uid,status,triggerObjectId,description FROM SC_Data.Issue ORDER BY uid'))==before
assert list(iris.sql.exec('SELECT uid,payloadHash FROM CrunchCo.WeatherObservation ORDER BY uid'))==obs_before
report={'status':'operations_native_kpi_weather_verified','native_supplier_kpi_groups':12,'inventory_products':len(result['inventory']),'stock_summary':result['stockSummary'],'late_sales_orders':result['lateSalesOrderCount'],'weather_checks':tests,'weather_tests_rolled_back':True,'http_ui':'pending user login'}
(root/'evidence/operations-verification.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report))

