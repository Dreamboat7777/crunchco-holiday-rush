import os, sys, pathlib, json, runpy, datetime
import iris

APP = pathlib.Path(os.environ.get("CRUNCHCO_APP_ROOT", "/app"))
STATE = pathlib.Path(os.environ.get("CRUNCHCO_STATE_ROOT", "/state"))
EVIDENCE = STATE / "evidence"
EVIDENCE.mkdir(parents=True, exist_ok=True)
os.environ["CRUNCHCO_EVIDENCE_DIR"] = str(EVIDENCE)
sys.path[:0] = [str(APP / "tools"), str(APP / "python")]
from import_full import load, check_namespace
from prepare_full import prepare
from dataset_source import COMMIT
from kpi_checks import validate_definition, check_humidity_cube

check_namespace()
runpy.run_path(str(APP / "tools/read_schema.py"))
prepared = prepare()
import_mode = load(prepared, EVIDENCE, allow_existing=True)
source_rows = sum(map(len, prepared[0].values()))
del prepared
order = [
    "InventoryEligible.cls",
    "NextExpiringLot.cls",
    "PurchaseDelivery.cls",
    "Dashboard.cls",
    "WeatherObservation.cls",
    "SupplierCube.cls",
    "StockCube.cls",
    "HumidityCube.cls",
    "KpiBridge.cls",
    "Operations.cls",
    "Rest.cls",
    "Warehouse.cls",
]
for name in order:
    iris.check_status(iris.cls("%SYSTEM.OBJ").Load(str(APP / "src" / name), "ck"))
iris.check_status(iris.cls("CrunchCo.Rest").Install())
import weather

weather_status = {"state": "unavailable", "reason": "Weather provider response not supplied"}
provider = STATE / "weather-provider.json"
weather_input = os.environ.get("CRUNCHCO_WEATHER_INPUT", "unavailable")
if weather_input == "offline":
    weather_status = {
        "state": "offline",
        "reason": "Weather download skipped. Stored observations retain their original timestamps.",
    }
elif weather_input == "fetched":
    try:
        weather_status = weather.ingest(json.loads(provider.read_text()))
    except (ValueError, KeyError, RuntimeError, OSError) as exc:
        weather_status = {"state": "error", "reason": str(exc)}
for cube in ["CrunchCoSupplierCube", "CrunchCoInventoryCube", "CrunchCoHumidityCube"]:
    iris.check_status(iris.cls("%DeepSee.Utils")._BuildCube(cube))
B = iris.cls("CrunchCo.KpiBridge")
native = []
for definition in json.loads((APP / "config/kpis.json").read_text()):
    name = definition["name"]
    existing = json.loads(B.Definition(name))
    if existing.get("Status") == "Error" and existing.get("Message") == "No Kpi with given name":
        existing = json.loads(B.Create(json.dumps(definition)))
    validate_definition(existing, definition)
    dimension = definition["deepseeKpiSpec"].get("kpiDimensions", [])
    value = json.loads(B.Capture(name, dimension[0]["name"] if dimension else ""))
    if not isinstance(value.get("values"), list):
        raise ValueError("Native KPI not available: " + name)
    if name == "CrunchCoHumidityPeak":
        check_humidity_cube(iris, value["values"], weather.LOCATION)
    native.append({"definition": json.loads(B.Definition(name)), "values": value})
(EVIDENCE / "native-kpi.json").write_text(json.dumps(native, indent=2))
import operations

baseline = operations.query("2026-12-11T00:00:00", 21)
(EVIDENCE / "operations-baseline.json").write_text(json.dumps(baseline, default=str, indent=2))
report = {
    "status": "ready",
    "runId": os.environ.get("CRUNCHCO_RUN_ID"),
    "at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
    "officialCommit": COMMIT,
    "importMode": import_mode,
    "sourceRows": source_rows,
    "weather": weather_status,
    "httpUi": "requires user authentication; not claimed by bootstrap",
}
(EVIDENCE / "bootstrap.json").write_text(json.dumps(report, indent=2))
print(json.dumps(report))
