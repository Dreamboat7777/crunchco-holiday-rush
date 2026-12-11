#!/usr/bin/env python3
"""Fetch public warehouse weather with TLS verification; never writes credentials."""
import json,pathlib,subprocess,datetime,argparse
URL='https://api.open-meteo.com/v1/forecast?latitude=40.264070&longitude=-76.795410&current=relative_humidity_2m&hourly=relative_humidity_2m&forecast_days=2&timezone=UTC'
parser=argparse.ArgumentParser();parser.add_argument('--output',required=True,type=pathlib.Path);args=parser.parse_args()
result=subprocess.run(['curl','--fail','--silent','--show-error','--max-time','30',URL],check=True,capture_output=True,text=True)
raw=json.loads(result.stdout)
args.output.parent.mkdir(parents=True,exist_ok=True)
args.output.write_text(json.dumps(raw,indent=2)+'\n')
print(json.dumps({'sourceURL':URL,'fetchedAt':datetime.datetime.now(datetime.timezone.utc).isoformat(),'destination':str(args.output),'current':raw.get('current')}))
