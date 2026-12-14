"""Prepare the isolated runtime without overwriting an existing local configuration."""

import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import sys
import zipfile
from pinned_download import download, read_archive, TRANSIENT

ROOT = Path(__file__).resolve().parents[1]


def check_hash(data, expected):
    if hashlib.sha256(data).hexdigest() != expected:
        raise ValueError("Gateway template checksum mismatch. No existing file was replaced.")


def fetch_template(source, destination, transfer=download):
    repository = source["repository"].removeprefix("https://github.com/")
    commit = source["commit"]
    prefix = repository.split("/")[-1] + "-" + commit + "/"
    archive = destination.parent / "gateway-source.zip"
    try:
        transfer(f"https://codeload.github.com/{repository}/zip/{commit}", archive)
    except subprocess.CalledProcessError as exc:
        if exc.returncode not in TRANSIENT:
            raise
        print("Gateway archive transfer interrupted. Trying the pinned template.", file=sys.stderr)
        transfer(source["url"], destination)
    else:
        read_archive(archive, prefix, [(source["path"], destination)])


def prepare_gateway(root, offline=False, fetch=fetch_template):
    directory = root / "config/gateway"
    source = json.loads((directory / "upstream.json").read_text(encoding="utf-8"))
    target = directory / "CSP.ini"
    if target.is_symlink() or (target.exists() and not target.is_file()):
        raise ValueError("Expected a regular, unlinked gateway template at config/gateway/CSP.ini")
    if target.exists():
        check_hash(target.read_bytes(), source["preparedSha256"])
        return target
    if offline:
        raise ValueError(
            "Offline setup requires the verified config/gateway/CSP.ini. Run tools/prepare_runtime.py --gateway-only on a connected copy first."
        )
    with tempfile.TemporaryDirectory(dir=directory, prefix=".setup-") as temp:
        staged = Path(temp) / "CSP.ini"
        fetch(source, staged)
        data = staged.read_bytes()
        check_hash(data, source["downloadSha256"])
        prepared = data.replace(b"\r\n", b"\n").replace(b"\n", b"\r\n")
        check_hash(prepared, source["preparedSha256"])
        staged.write_bytes(prepared)
        staged.chmod(0o600)
        # Publish only verified bytes, without replacing a concurrently created file.
        target.hardlink_to(staged)
    return target


def prepare(root=ROOT, offline=False, gateway_only=False):
    template = prepare_gateway(root, offline)
    if gateway_only:
        return
    (root / "work/evidence").mkdir(parents=True, exist_ok=True)
    (root / "runtime/external").mkdir(parents=True, exist_ok=True)
    gateway = root / "runtime/webgateway"
    gateway.mkdir(parents=True, exist_ok=True)
    for source in (template.with_name("CSP.conf"), template):
        target = gateway / source.name
        if target.is_symlink() or (target.exists() and not target.is_file()):
            raise ValueError("Expected a regular Web Gateway configuration file: " + target.name)
        if not target.exists():
            with tempfile.TemporaryDirectory(dir=gateway) as temp:
                staged = Path(temp) / source.name
                shutil.copyfile(source, staged)
                # The Web Gateway container runs under its own UID on Linux.
                target.hardlink_to(staged)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--offline", action="store_true")
    parser.add_argument("--gateway-only", action="store_true")
    args = parser.parse_args()
    try:
        prepare(offline=args.offline, gateway_only=args.gateway_only)
    except (ValueError, OSError, subprocess.CalledProcessError, zipfile.BadZipFile) as error:
        raise SystemExit("Gateway preparation failed: " + str(error)) from error
    print(
        "Verified gateway template ready."
        if args.gateway_only
        else "Runtime prepared. Existing runtime files preserved."
    )
