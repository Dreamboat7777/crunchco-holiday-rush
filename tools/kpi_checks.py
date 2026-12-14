"""Compare the native KPI contract, ignoring optional empty arrays omitted by IRIS."""


def validate_definition(actual, expected):
    name = expected["name"]
    for key in ("name", "baseObject", "status", "type", "issueKpi"):
        if actual.get(key) != expected[key]:
            raise ValueError(f"{name} definition conflict in {key}")
    spec = actual.get("deepseeKpiSpec", {})
    required = expected["deepseeKpiSpec"]
    for key in (
        "namespace",
        "cube",
        "kpiMeasure",
        "valueType",
        "kpiConditions",
        "baseConditions",
        "kpiDimensions",
    ):
        if spec.get(key, []) != required.get(key, []):
            raise ValueError(f"{name} specification conflict in {key}")


def validate_humidity(values, count, peak, location):
    """SCO can return one unlabeled zero for an empty measure."""
    if not count:
        if values not in ([], [{"label": "", "value": 0}]):
            raise ValueError("Unexpected humidity value without observations")
        return
    if not isinstance(values, list) or len(values) != 1 or not isinstance(values[0], dict):
        raise ValueError("Expected a humidity KPI for one warehouse")
    entry = values[0]
    if (
        entry.get("label") != location
        or type(entry.get("value")) not in (int, float)
        or entry["value"] != float(peak)
    ):
        raise ValueError("Humidity KPI does not match the stored forecast peak")


def check_humidity_cube(iris, values, location):
    count, peak = next(
        iter(
            iris.sql.exec(
                "SELECT COUNT(*), MAX(forecastMax) FROM CrunchCo.WeatherObservation WHERE locationId=?",
                location,
            )
        )
    )
    validate_humidity(values, count, peak, location)
    return bool(count)
