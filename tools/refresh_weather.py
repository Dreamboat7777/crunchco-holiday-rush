"""Record a refresh only after checking the current observation, Issue and native KPI."""

import datetime
import json
import os
from pathlib import Path
import sys

import iris

app = Path(os.environ.get("CRUNCHCO_APP_ROOT", "/app"))
state = Path(os.environ.get("CRUNCHCO_STATE_ROOT", "/state"))
sys.path[:0] = [str(app / "tools"), str(app / "python")]
from import_full import check_namespace
from kpi_checks import check_humidity_cube
import weather

check_namespace()
run_id = os.environ["CRUNCHCO_RUN_ID"]
receipt = weather.ingest(json.loads((state / "weather-provider.json").read_text()))
iris.check_status(iris.cls("%DeepSee.Utils")._BuildCube("CrunchCoHumidityCube"))
native = json.loads(iris.cls("CrunchCo.KpiBridge").Capture("CrunchCoHumidityPeak", "location"))
check_humidity_cube(iris, native.get("values"), weather.LOCATION)
latest = weather.latest()
if not latest["available"] or latest["observation"]["uid"] != receipt["observationId"]:
    raise ValueError("The latest observation does not match this refresh")
issues = latest["issues"]
if receipt["risk"]:
    if (
        len(issues) != 1
        or issues[0]["status"] != "open"
        or issues[0]["observationId"] != receipt["observationId"]
    ):
        raise ValueError("High humidity was recorded, but the warehouse Issue is not current")
elif any(issue["status"] != "closed" for issue in issues):
    raise ValueError("A normal observation left the warehouse Issue open")
report = {
    "status": "passed",
    "runId": run_id,
    "at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
    "ingestion": receipt,
    "nativeKpi": native,
    "readback": latest,
}
(state / "evidence/weather-refresh.json").write_text(json.dumps(report, default=str, indent=2))
print(json.dumps(report, default=str))
