#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export COMPOSE_PROJECT_NAME="${COMPOSE_PROJECT_NAME:-crunchco-holiday-rush}"
python3 python/fetch_weather.py --output work/weather-provider.json
run_id="$(python3 -c 'import uuid; print(uuid.uuid4())')"
docker compose exec -T -e CRUNCHCO_RUN_ID="$run_id" sco iris session IRIS -U SC <<'IRIS'
set runner=##class(%SYS.Python).Import("runpy")
do runner."run_path"("/app/tools/refresh_weather.py")
halt
IRIS
python3 -c 'import json,sys; r=json.load(open("work/evidence/weather-refresh.json")); assert r["status"]=="passed" and r["runId"]==sys.argv[1];print(r)' "$run_id"
