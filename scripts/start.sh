#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export COMPOSE_PROJECT_NAME="${COMPOSE_PROJECT_NAME:-crunchco-holiday-rush}"
offline=0
for argument in "$@"; do
  case "$argument" in
    -h|--help) exec python3 tools/prepare_dataset.py --help ;;
    --offline) offline=1 ;;
  esac
done
python3 tools/check_project.py
python3 tools/prepare_dataset.py "$@"
weather_input=unavailable
if [[ "$offline" == 1 ]]; then
  python3 tools/prepare_runtime.py --offline
  weather_input=offline
  docker compose up -d --pull never
else
  python3 tools/prepare_runtime.py
  if python3 python/fetch_weather.py --output work/weather-provider.json; then
    weather_input=fetched
  else
    echo "Weather fetch failed. Any previously stored observation keeps its original timestamp." >&2
  fi
  docker compose up -d --pull missing
fi
ready=0
for attempt in {1..90}; do
  if docker compose exec -T sco iris qlist 2>/dev/null | grep -q 'running, since'; then ready=1;break;fi
  sleep 2
done
if [ "$ready" != 1 ]; then echo "SCO startup did not become ready.";exit 1;fi
run_id="$(python3 -c 'import uuid; print(uuid.uuid4())')"
docker compose exec -T -e CRUNCHCO_RUN_ID="$run_id" -e CRUNCHCO_WEATHER_INPUT="$weather_input" sco iris session IRIS -U SC <<'IRIS'
set runner=##class(%SYS.Python).Import("runpy")
do runner."run_path"("/app/tools/bootstrap.py")
halt
IRIS
python3 tools/check_ready.py "$run_id"
echo "Backend ready. Authentication and browser acceptance are still pending."
echo "1. Open the standalone IRIS Portal: http://127.0.0.1:${CRUNCHCO_WEB_PORT:-52776}/csp/sys/%25CSP.Portal.Home.zen?\$NAMESPACE=SC"
echo "2. Follow README 'First local IRIS login' and the linked upstream public development-account instructions."
echo "3. Complete any required first-login password change yourself; never put credentials in scripts, chat or reports."
echo "4. Open the warehouse: http://127.0.0.1:${CRUNCHCO_WEB_PORT:-52776}/csp/sc/CrunchCo.Warehouse.cls"
