"""Refuse to start or run commands against a different checkout or a second owner."""

import os
from pathlib import Path
import subprocess


def check_owner(project, root, owners, local_projects=()):
    for owner in owners:
        if not owner or Path(owner).resolve() != root.resolve():
            raise ValueError(
                f"Compose project {project!r} belongs to a different directory. "
                "Use that checkout, or choose another COMPOSE_PROJECT_NAME and unused ports."
            )
    if any(name != project for name in local_projects):
        raise ValueError(
            "This directory already supplies another Compose project. "
            "Use its original COMPOSE_PROJECT_NAME or a separate checkout with its own runtime."
        )


def labels(key, value, field):
    result = subprocess.run(
        [
            "docker",
            "ps",
            "-a",
            "--filter",
            "label=com.docker.compose.project" + key + "=" + value,
            "--format",
            '{{.Label "com.docker.compose.project' + field + '"}}',
        ],
        check=False,
        text=True,
        stdout=subprocess.PIPE,
    )
    if result.returncode:
        raise SystemExit("Could not inspect Docker projects. Check Docker Desktop and permissions.")
    return result.stdout.splitlines()


if __name__ == "__main__":
    project = os.environ.get("COMPOSE_PROJECT_NAME") or "crunchco-holiday-rush"
    root = Path(__file__).resolve().parents[1]
    try:
        check_owner(
            project,
            root,
            labels("", project, ".working_dir"),
            labels(".working_dir", str(root), ""),
        )
    except ValueError as error:
        raise SystemExit(str(error)) from error
