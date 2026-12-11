import os,pathlib,runpy,json,datetime
import iris
root=pathlib.Path(os.environ.get('CRUNCHCO_APP_ROOT','/app'))
evidence=pathlib.Path(os.environ.get('CRUNCHCO_EVIDENCE_DIR','/state/evidence'))
iris.check_status(iris.cls("%SYSTEM.OBJ").Load(str(root/'tests/ValidationHarness.cls'),'ck'))
for name in ['verify_runtime.py','verify_operations.py']:
 runpy.run_path(str(root/'tests'/name))
native=json.loads((evidence/'native-kpi.json').read_text())
values={x['definition']['name']:x['values'] for x in native}
assert sum(x['value'] for x in values['CrunchCoExpiringUnits']['values'])==61189
assert values['CrunchCoExpiredUnits']['values'][0]['value']==5091
assert 'values' in values['CrunchCoHumidityPeak']
report={'status':'passed','runId':os.environ.get('CRUNCHCO_RUN_ID'),'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'nativeCubeCount':3,'nativeKpiCount':5,'authenticatedHttpUi':'pending user login; run FullAcceptance page'}
(evidence/'verification.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report))
