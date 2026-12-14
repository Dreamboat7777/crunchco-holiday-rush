"""Validate public outdoor weather and maintain one SCO Issue for the warehouse."""

import datetime as dt
import hashlib
import json

import iris

UTC = dt.timezone.utc
THRESHOLD = 75
LOCATION = "LOC-WARE-001"
ISSUE_ID = "CRUNCHCO-HUMIDITY-" + LOCATION
HUMIDITY = "relative_humidity_2m"


def utc(value):
    if not isinstance(value, str):
        raise ValueError("Timestamp must be a string")
    result = dt.datetime.fromisoformat(
        value.removesuffix("Z") + ("+00:00" if value.endswith("Z") else "")
    )
    if result.tzinfo is None:
        raise ValueError("UTC timezone required")
    return result.astimezone(UTC)


def provider_time(value):
    # Open-Meteo omits the UTC suffix when timezone=UTC. Validate the envelope first.
    if not isinstance(value, str) or "T" not in value:
        raise ValueError("Missing provider timestamp")
    return utc(value if value.endswith("Z") else value + "Z")


def number(value):
    if type(value) not in (int, float) or not 0 <= value <= 100:
        raise ValueError("Humidity must be finite and between 0 and 100")
    return float(value)


def stamp(value):
    return value.astimezone(UTC).strftime("%Y-%m-%d %H:%M:%S")


def normalized(raw, now=None):
    now = now or dt.datetime.now(UTC)
    sections = ("current", "hourly", "current_units", "hourly_units")
    if not isinstance(raw, dict) or not all(isinstance(raw.get(s), dict) for s in sections):
        raise ValueError("Incomplete weather response")
    if (
        type(raw.get("utc_offset_seconds")) is not int
        or raw["utc_offset_seconds"] != 0
        or raw.get("timezone") not in ("GMT", "UTC")
    ):
        raise ValueError("Provider timezone must be UTC")
    for key, expected in (("latitude", 40.264070), ("longitude", -76.795410)):
        coordinate = raw.get(key)
        if (
            type(coordinate) not in (int, float)
            or not expected - 0.1 <= coordinate <= expected + 0.1
        ):
            raise ValueError("Weather coordinates do not match warehouse")
    for key in ("current_units", "hourly_units"):
        if raw[key].get(HUMIDITY) != "%":
            raise ValueError("Expected humidity percent")
    observed = provider_time(raw["current"].get("time"))
    age = (now - observed).total_seconds()
    if age > 7200 or age < -900:
        raise ValueError("Stale or future weather observation")
    humidity = number(raw["current"].get(HUMIDITY))
    hours = raw["hourly"]
    times, values = hours.get("time"), hours.get(HUMIDITY)
    if not isinstance(times, list) or not isinstance(values, list) or len(times) != len(values):
        raise ValueError("Expected equally sized hourly arrays")
    # Check the next 24 whole-hour slots even for quarter-hour observations.
    start = observed.replace(minute=0, second=0, microsecond=0)
    forecast = {}
    for time, value in zip(times, values):
        parsed = provider_time(time)
        if 0 < (parsed - start).total_seconds() <= 86400:
            if parsed in forecast or parsed.minute or parsed.second or parsed.microsecond:
                raise ValueError("Duplicate or off-hour forecast timestamp")
            forecast[parsed] = number(value)
    if len(forecast) != 24:
        raise ValueError("Expected 24 consecutive forecast hours")
    peak_at = max(sorted(forecast), key=forecast.get)
    peak = forecast[peak_at]
    content = {
        "observed": stamp(observed),
        "humidity": humidity,
        "forecastMax": peak,
        "forecastPeakAt": stamp(peak_at),
    }
    digest = hashlib.sha256(json.dumps(content, sort_keys=True).encode()).hexdigest()
    return {
        **content,
        "fetchedAt": stamp(now),
        "hash": digest,
        "uid": "open-meteo:" + LOCATION + ":" + observed.strftime("%Y%m%dT%H%M%SZ"),
        "risk": max(humidity, peak) >= THRESHOLD,
    }


def ingest(raw, now=None):
    x = normalized(raw, now)
    newest = list(
        iris.sql.exec(
            "SELECT TOP 1 observedAt FROM CrunchCo.WeatherObservation WHERE locationId=? ORDER BY observedAt DESC,ID DESC",
            LOCATION,
        )
    )
    if newest and str(newest[0][0]) > x["observed"]:
        raise ValueError("Observation is older than the latest stored provider time")
    revisions = list(
        iris.sql.exec(
            "SELECT uid,payloadHash FROM CrunchCo.WeatherObservation WHERE observedAt=? AND locationId=? ORDER BY ID DESC",
            x["observed"],
            LOCATION,
        )
    )
    if revisions and revisions[0][1] == x["hash"]:
        return {"ok": True, "inserted": False, "observationId": revisions[0][0], "risk": x["risk"]}
    # Public forecast providers can revise values at the same observation time.
    # Append revisions so the prior source content remains auditable.
    if revisions:
        x["uid"] += ":r" + str(len(revisions) + 1)
    iris.execute("tstart")
    try:
        obj = iris.cls("CrunchCo.WeatherObservation")._New()
        for key, value in {
            "uid": x["uid"],
            "locationId": LOCATION,
            "observedAt": x["observed"],
            "fetchedAt": x["fetchedAt"],
            "humidity": x["humidity"],
            "forecastMax": x["forecastMax"],
            "forecastPeakAt": x["forecastPeakAt"],
            "source": "Open-Meteo",
            "sourceURL": "https://open-meteo.com/en/docs",
            "payloadHash": x["hash"],
            "threshold": THRESHOLD,
            "risk": int(x["risk"]),
        }.items():
            setattr(obj, key, value)
        iris.check_status(obj._Save())
        ids = list(iris.sql.exec("SELECT ID FROM SC_Data.Issue WHERE uid=?", ISSUE_ID))
        issue = iris.cls("SC.Data.Issue")._OpenId(ids[0][0]) if ids else None
        if x["risk"]:
            issue = iris.cls("SC.Data.Issue")._New() if issue is None else issue
            issue.uid = ISSUE_ID
            issue.impactedObjectType = "Location"
            issue.impactedObjectId = LOCATION
            issue.issueCategory = "Humidity"
            issue.triggerType = "externalEvent"
            issue.triggerObjectId = x["uid"]
            if ids and issue.status == "closed":
                issue.closeTime = ""
                issue.resolutionNote = ""
            issue.source = "CrunchCo Open-Meteo integration"
            issue.severity = 2
            issue.urgency = 2
            issue.status = "open"
            issue.description = (
                "High outdoor humidity risk: current "
                + str(x["humidity"])
                + "%; next 24h peak "
                + str(x["forecastMax"])
                + "%. Inspect warehouse humidity and vulnerable stock."
            )
            issue.issueData = json.dumps(
                {
                    "observationId": x["uid"],
                    "threshold": THRESHOLD,
                    "currentHumidity": x["humidity"],
                    "forecastMax": x["forecastMax"],
                    "forecastPeakAt": x["forecastPeakAt"],
                    "meaning": "outdoor model proxy; not an indoor sensor reading",
                }
            )
            iris.check_status(issue._Save())
        elif issue is not None and issue.status != "closed":
            issue.status = "closed"
            issue.resolutionNote = "Latest current and next-24-hour forecast humidity are below the configured threshold."
            issue.closeTime = x["fetchedAt"]
            iris.check_status(issue._Save())
        iris.execute("tcommit")
    except BaseException:
        iris.execute("trollback")
        raise
    return {
        "ok": True,
        "inserted": True,
        "observationId": x["uid"],
        "risk": x["risk"],
        "issueId": ISSUE_ID if x["risk"] else None,
    }


def latest(now=None):
    now = now or dt.datetime.now(UTC)
    columns = [
        "uid",
        "observedAt",
        "fetchedAt",
        "humidity",
        "forecastMax",
        "forecastPeakAt",
        "source",
        "sourceURL",
        "threshold",
        "risk",
    ]
    rows = list(
        iris.sql.exec(
            "SELECT TOP 1 "
            + ",".join(columns)
            + " FROM CrunchCo.WeatherObservation WHERE locationId=? ORDER BY observedAt DESC,ID DESC",
            LOCATION,
        )
    )
    issues = [
        {
            "issueId": r[0],
            "status": r[1],
            "description": r[2],
            "severity": r[3],
            "observationId": r[4],
        }
        for r in iris.sql.exec(
            "SELECT uid,status,description,severity,triggerObjectId FROM SC_Data.Issue WHERE uid=?",
            ISSUE_ID,
        )
    ]
    if not rows:
        return {
            "available": False,
            "state": "unavailable",
            "message": "No weather observations have been ingested.",
            "issues": issues,
        }
    record = dict(zip(columns, rows[0]))
    for key in ["observedAt", "fetchedAt", "forecastPeakAt"]:
        record[key] = str(record[key]).replace(" ", "T") + "Z"
    age = (now - utc(record["observedAt"])).total_seconds()
    return {
        "available": True,
        "state": "stale" if age > 7200 or age < -900 else ("high" if record["risk"] else "normal"),
        "ageSeconds": max(0, age),
        "observation": record,
        "issues": issues,
        "basis": "Outdoor weather model at warehouse coordinates, not an indoor humidity sensor.",
    }
