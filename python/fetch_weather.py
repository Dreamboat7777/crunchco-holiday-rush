#!/usr/bin/env python3
"""Atomically stage the latest public weather response. Leave prior evidence intact on failure."""
import argparse
import datetime
import json
import pathlib
import subprocess
import tempfile

URL = "https://api.open-meteo.com/v1/forecast?latitude=40.264070&longitude=-76.795410&current=relative_humidity_2m&hourly=relative_humidity_2m&forecast_days=2&timezone=UTC"


def fetch(output):
    response = subprocess.run(
        [
            "curl",
            "--disable",
            "--fail",
            "--silent",
            "--show-error",
            "--connect-timeout",
            "10",
            "--max-time",
            "30",
            URL,
        ],
        check=True,
        capture_output=True,
        text=True,
    )
    raw = json.loads(response.stdout)
    if not isinstance(raw, dict) or not isinstance(raw.get("current"), dict):
        raise ValueError("Provider omitted the current weather")
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output.parent) as temp:
        staged = pathlib.Path(temp) / "response.json"
        staged.write_text(json.dumps(raw, indent=2, allow_nan=False) + "\n", encoding="utf-8")
        staged.replace(output)
    print(
        json.dumps(
            {
                "sourceURL": URL,
                "fetchedAt": datetime.datetime.now(datetime.timezone.utc).isoformat(),
                "destination": str(output),
                "current": raw["current"],
            }
        )
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", required=True, type=pathlib.Path)
    try:
        fetch(parser.parse_args().output)
    except (ValueError, OSError, subprocess.CalledProcessError) as error:
        raise SystemExit("Weather download failed: " + str(error)) from error
