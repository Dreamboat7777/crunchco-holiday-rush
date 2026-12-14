"""Verify the current database and native KPIs. Refuse to publish a pass with checks disabled."""

import datetime
import json
import os
from pathlib import Path
import runpy
import sys

import iris

if not __debug__:
    raise RuntimeError("Verification requires Python assertions. Disable Python optimization.")
root = Path(os.environ.get("CRUNCHCO_APP_ROOT", "/app"))
evidence = Path(os.environ.get("CRUNCHCO_EVIDENCE_DIR", "/state/evidence"))
sys.path[:0] = [str(root / "tools"), str(root / "python")]
from import_full import check_namespace, fingerprints, verify_mapped
from prepare_full import prepare, require
from kpi_checks import validate_definition, check_humidity_cube
import weather

check_namespace()
run_id = os.environ["CRUNCHCO_RUN_ID"]
prepared = prepare()
verify_mapped(prepared[0], prepared[2])
before = fingerprints()
readback = json.loads((evidence / "database-readback.json").read_text())
require(before == readback["table_sha256"], "Database no longer matches the last verified import")
iris.check_status(iris.cls("%SYSTEM.OBJ").Load(str(root / "tests/ValidationHarness.cls"), "ck"))
bridge = iris.cls("CrunchCo.KpiBridge")
native = {}
definitions = json.loads((root / "config/kpis.json").read_text())
for definition in definitions:
    name = definition["name"]
    validate_definition(json.loads(bridge.Definition(name)), definition)
    dimensions = definition["deepseeKpiSpec"].get("kpiDimensions", [])
    live = json.loads(bridge.Values(name, dimensions[0]["name"] if dimensions else ""))
    require(
        name not in native and isinstance(live.get("values"), list), "Invalid KPI result: " + name
    )
    native[name] = live["values"]
require(len(native) == 5, "Expected all five native KPI definitions")
require(
    sum(x["value"] for x in native["CrunchCoExpiringUnits"]) == 61189, "Expiring unit KPI mismatch"
)
require([x["value"] for x in native["CrunchCoExpiredUnits"]] == [5091], "Expired unit KPI mismatch")
has_observations = check_humidity_cube(iris, native["CrunchCoHumidityPeak"], weather.LOCATION)
for name in ("verify_runtime.py", "verify_operations.py"):
    runpy.run_path(
        str(root / "tests" / name), init_globals={"prepared": prepared, "native": native}
    )
require(fingerprints() == before, "Database content or internal IDs changed during verification")
report = {
    "status": "passed",
    "runId": run_id,
    "at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
    "nativeCubeCount": len({d["deepseeKpiSpec"]["cube"] for d in definitions}),
    "nativeKpiCount": len(native),
    "humidityKpiHasObservations": has_observations,
    "allColumnsAndInternalIdsUnchanged": True,
    "authenticatedHttpUi": "separate browser verification required",
}
(evidence / "verification.json").write_text(json.dumps(report, indent=2))
print(json.dumps(report))
