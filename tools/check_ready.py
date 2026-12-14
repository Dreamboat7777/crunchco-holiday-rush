"""Accept only a successful receipt from this invocation, even under python -O."""

import argparse
import json
from pathlib import Path

EVIDENCE = Path(__file__).resolve().parents[1] / "work/evidence"
EXPECTED = {"bootstrap": "ready", "verification": "passed", "weather-refresh": "passed"}


def check(kind, run_id, directory=EVIDENCE):
    path = directory / (kind + ".json")
    try:
        report = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, ValueError) as error:
        raise ValueError(
            f"No valid {kind} receipt for this run. Check the preceding IRIS output."
        ) from error
    if (
        not isinstance(report, dict)
        or not run_id
        or report.get("runId") != run_id
        or report.get("status") != EXPECTED[kind]
    ):
        raise ValueError(
            f"{kind} did not complete successfully for this run. Check the preceding IRIS output."
        )
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("run_id")
    parser.add_argument("kind", nargs="?", default="bootstrap", choices=EXPECTED)
    args = parser.parse_args()
    try:
        print(json.dumps(check(args.kind, args.run_id), indent=2))
    except ValueError as error:
        raise SystemExit(str(error)) from error
