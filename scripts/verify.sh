#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export COMPOSE_PROJECT_NAME="${COMPOSE_PROJECT_NAME:-crunchco-holiday-rush}"
run_id="$(python3 -c 'import uuid; print(uuid.uuid4())')"
docker compose exec -T -e CRUNCHCO_RUN_ID="$run_id" sco iris session IRIS -U SC <<'IRIS'
set runner=##class(%SYS.Python).Import("runpy")
do runner."run_path"("/app/tools/verify.py")
halt
IRIS
python3 -c 'import json,sys; p=json.load(open("work/evidence/verification.json")); assert p["status"]=="passed" and p["runId"]==sys.argv[1]; print(p)' "$run_id"
