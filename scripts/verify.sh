#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export COMPOSE_PROJECT_NAME="${COMPOSE_PROJECT_NAME:-crunchco-holiday-rush}"
python3 tools/check_project.py
run_id="$(python3 -c 'import uuid; print(uuid.uuid4())')"
docker compose exec -T -e CRUNCHCO_RUN_ID="$run_id" sco iris session IRIS -U SC <<'IRIS'
set runner=##class(%SYS.Python).Import("runpy")
do runner."run_path"("/app/tools/verify.py")
halt
IRIS
python3 tools/check_ready.py "$run_id" verification
