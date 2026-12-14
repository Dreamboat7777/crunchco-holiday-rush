#!/usr/bin/env python3
"""Download fixed official files or stage an explicitly supplied verified offline copy."""
import argparse
import concurrent.futures
import datetime
import json
import pathlib
import shutil
import subprocess
import sys
import tempfile
import uuid

from dataset_source import load_manifest, verify_directory, REPOSITORY, COMMIT
from pinned_download import download, read_archive, TRANSIENT

ROOT = pathlib.Path(__file__).resolve().parents[1]
BASE = "https://raw.githubusercontent.com/" + REPOSITORY + "/" + COMMIT + "/"
ARCHIVE = f"https://codeload.github.com/{REPOSITORY}/zip/{COMMIT}"
PREFIX = REPOSITORY.split("/")[-1] + "-" + COMMIT + "/"


def fetch(remote_path, destination):
    download(BASE + remote_path, destination)


def download_archive(destination):
    download(ARCHIVE, destination)


def stage_downloads(jobs, folder, fetcher, archive_fetcher):
    if archive_fetcher is not None:
        archive = folder / "upstream.zip"
        try:
            archive_fetcher(archive)
        except subprocess.CalledProcessError as exc:
            # Only transient curl transport failures can use the alternate official endpoint.
            # TLS errors, HTTP rejection, malformed archives and failed hashes remain fatal.
            if exc.returncode not in TRANSIENT:
                raise
            print(
                "Official archive transfer interrupted. Trying the pinned individual files.",
                file=sys.stderr,
            )
        else:
            read_archive(archive, PREFIX, jobs)
            return "fixed commit HTTPS archive"
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        futures = [pool.submit(fetcher, remote, path) for remote, path in jobs]
        for future in futures:
            future.result()
    return "fixed commit individual HTTPS files"


def prepare(root=ROOT, offline=None, fetcher=fetch, *, allow_download=True, archive_fetcher=None):
    root = pathlib.Path(root)
    manifest = load_manifest(root)
    work = root / "work"
    work.mkdir(exist_ok=True)
    destination = work / "dataset"
    # Always validate an explicit offline source, even if a valid local copy exists.
    if offline is not None:
        offline = pathlib.Path(offline).expanduser().resolve()
        verify_directory(offline, manifest)
    if destination.is_symlink():
        raise ValueError("work/dataset cannot be a symbolic link")
    if destination.exists():
        checked = verify_directory(destination, manifest)
        return {"mode": "verified existing local directory", "downloadedFiles": 0, "files": checked}
    if not allow_download and offline is None:
        raise ValueError("Offline setup needs a verified work/dataset or --dataset-dir")
    with tempfile.TemporaryDirectory(prefix=".dataset-", dir=work) as temporary:
        stage = pathlib.Path(temporary) / "verified"
        stage.mkdir()
        if offline is not None:
            for entry in manifest["files"]:
                shutil.copyfile(offline / entry["name"], stage / entry["name"])
            shutil.copyfile(offline / "LICENSE", stage / "LICENSE")
            mode = "explicit verified offline directory"
            downloaded = 0
        else:
            jobs = [
                ("dataset/" + entry["name"], stage / entry["name"]) for entry in manifest["files"]
            ] + [("LICENSE", stage / "LICENSE")]
            mode = stage_downloads(jobs, pathlib.Path(temporary), fetcher, archive_fetcher)
            downloaded = len(jobs)
        checked = verify_directory(stage, manifest)
        # Publish a complete, verified directory only. Existing data is never replaced.
        if destination.exists():
            raise ValueError(
                "Dataset directory appeared during preparation; retry after checking it"
            )
        stage.rename(destination)
    return {"mode": mode, "downloadedFiles": downloaded, "files": checked}


def main():
    parser = argparse.ArgumentParser(description=__doc__, allow_abbrev=False)
    parser.add_argument(
        "--dataset-dir",
        type=pathlib.Path,
        help="Offline directory containing all 17 pinned CSVs and LICENSE. Source is never modified.",
    )
    parser.add_argument(
        "--offline",
        action="store_true",
        help="Forbid downloads. Reuse work/dataset or supply --dataset-dir.",
    )
    args = parser.parse_args()
    evidence = ROOT / "work/evidence"
    evidence.mkdir(parents=True, exist_ok=True)
    report = {
        "runId": str(uuid.uuid4()),
        "at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "repository": REPOSITORY,
        "commit": COMMIT,
        "destination": "work/dataset",
        "sourceKind": (
            "offline" if args.offline or args.dataset_dir else "download-or-verified-local"
        ),
    }
    try:
        report.update(
            prepare(
                offline=args.dataset_dir,
                allow_download=not args.offline,
                archive_fetcher=download_archive,
            ),
            status="passed",
        )
    except Exception as exc:
        report.update(status="failed", error=str(exc))
        (evidence / "dataset-preparation.json").write_text(json.dumps(report, indent=2))
        raise SystemExit(
            "Dataset preparation failed; Docker startup/import not attempted: " + str(exc)
        )
    (evidence / "dataset-preparation.json").write_text(json.dumps(report, indent=2))
    print(
        json.dumps(
            {
                "status": report["status"],
                "mode": report["mode"],
                "commit": COMMIT,
                "downloadedFiles": report["downloadedFiles"],
                "verifiedCsvFiles": 17,
                "verifiedRows": sum(f.get("rows", 0) for f in report["files"]),
            }
        )
    )


if __name__ == "__main__":
    main()
