import os,sys,pathlib,json,datetime
import iris
app=pathlib.Path(os.environ.get('CRUNCHCO_APP_ROOT','/app'));state=pathlib.Path(os.environ.get('CRUNCHCO_STATE_ROOT','/state'))
sys.path.insert(0,str(app/'python'))
import weather
receipt=weather.ingest(json.loads((state/'weather-provider.json').read_text()))
iris.check_status(iris.cls('%DeepSee.Utils')._BuildCube('CrunchCoHumidityCube'))
native=json.loads(iris.cls('CrunchCo.KpiBridge').Capture('CrunchCoHumidityPeak','location'))
report={'status':'passed','runId':os.environ.get('CRUNCHCO_RUN_ID'),'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'ingestion':receipt,'nativeKpi':native,'readback':weather.latest()}
(state/'evidence/weather-refresh.json').write_text(json.dumps(report,default=str,indent=2))
print(json.dumps(report,default=str))
