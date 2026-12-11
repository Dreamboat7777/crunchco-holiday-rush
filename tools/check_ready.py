import pathlib,json,sys
report=json.loads((pathlib.Path(__file__).resolve().parents[1]/'work/evidence/bootstrap.json').read_text())
assert report['status']=='ready' and report['runId']==sys.argv[1], 'Bootstrap did not finish for this run'
print(json.dumps(report,indent=2))
