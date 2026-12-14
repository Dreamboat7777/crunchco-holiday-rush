#!/usr/bin/env python3
"""Exercise setup's integrity and failure boundaries using the just-downloaded public data."""
import argparse
import json
import pathlib
import shutil
import subprocess
import sys
import tempfile
import zipfile

ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))
from dataset_source import load_manifest, verify_directory
from prepare_dataset import PREFIX, prepare


def main():
    if not __debug__:
        raise RuntimeError("Verification requires assertions")
    parser = argparse.ArgumentParser()
    parser.add_argument("--dataset-dir", type=pathlib.Path, default=ROOT / "work/dataset")
    args = parser.parse_args()
    manifest = load_manifest(ROOT)
    source = args.dataset_dir.resolve()
    verify_directory(source, manifest)
    checks = []
    with tempfile.TemporaryDirectory(prefix="crunchco-dataset-check-") as temp:
        temp = pathlib.Path(temp)

        def root(name):
            dest = temp / name
            dest.mkdir()
            shutil.copyfile(ROOT / "official-manifest.json", dest / "official-manifest.json")
            return dest

        offline = root("offline")
        result = prepare(offline, source, allow_download=False)
        assert result["downloadedFiles"] == 0
        verify_directory(offline / "work/dataset", manifest)
        checks.append("explicit offline input validates all files without network")

        def never_fetch(*args):
            raise AssertionError("offline attempted a network request")

        assert prepare(offline, fetcher=never_fetch, allow_download=False)["downloadedFiles"] == 0
        checks.append("existing verified directory is reused without downloads")
        try:
            prepare(root("empty-cache"), fetcher=never_fetch, allow_download=False)
        except ValueError:
            checks.append("offline without data fails before network access")
        else:
            raise AssertionError("missing offline data accepted")
        extra = temp / "extra"
        shutil.copytree(source, extra)
        (extra / "surprise.CSV").write_text("unexpected")
        try:
            verify_directory(extra, manifest)
        except ValueError:
            checks.append("unexpected CSV rejected")
        else:
            raise AssertionError("extra CSV accepted")
        (extra / "surprise.CSV").unlink()
        (extra / "LICENSE").write_text("changed")
        try:
            verify_directory(extra, manifest)
        except ValueError:
            checks.append("incorrect license rejected")
        else:
            raise AssertionError("bad license accepted")
        (extra / "LICENSE").unlink()
        (extra / "LICENSE").symlink_to(source / "LICENSE")
        try:
            verify_directory(extra, manifest)
        except ValueError:
            checks.append("linked input rejected")
        else:
            raise AssertionError("symlink accepted")
        broken = temp / "broken"
        shutil.copytree(source, broken)
        file = broken / manifest["files"][0]["name"]
        file.write_bytes(file.read_bytes() + b"\n")
        target = root("bad-offline")
        try:
            prepare(target, broken)
        except ValueError:
            pass
        else:
            raise AssertionError("changed content accepted")
        assert not (target / "work/dataset").exists()
        checks.append("changed source content rejected before publishing dataset")
        try:
            prepare(offline, broken)
        except ValueError:
            checks.append("valid cache cannot mask a changed explicit source")
        else:
            raise AssertionError("changed explicit source obscured by a valid cache")
        (broken / manifest["files"][1]["name"]).unlink()
        try:
            verify_directory(broken, manifest)
        except ValueError:
            pass
        else:
            raise AssertionError("missing source accepted")
        checks.append("missing source file rejected")
        damaged = offline / "work/dataset" / manifest["files"][0]["name"]
        damaged.write_bytes(b"tampered")
        before = damaged.read_bytes()
        try:
            prepare(offline)
        except ValueError:
            pass
        else:
            raise AssertionError("changed existing dataset accepted")
        assert damaged.read_bytes() == before
        checks.append("invalid existing dataset is preserved and blocks setup")
        failed = root("failed-network")

        def bad_fetch(remote, dest):
            dest.write_bytes(b"partial response")
            raise RuntimeError("simulated network interruption")

        try:
            prepare(failed, fetcher=bad_fetch)
        except RuntimeError:
            pass
        else:
            raise AssertionError("network failure accepted")
        assert not (failed / "work/dataset").exists() and not list(
            (failed / "work").glob(".dataset-*")
        )
        checks.append("interrupted downloads publish no partial directory")
        success = root("download-path")

        def public_fixture_fetch(remote, dest):
            shutil.copyfile(source / pathlib.Path(remote).name, dest)

        result = prepare(success, fetcher=public_fixture_fetch)
        assert result["downloadedFiles"] == 18
        verify_directory(success / "work/dataset", manifest)
        checks.append("download staging publishes only complete verified data and license")

        def archive(path, fault=None):
            with zipfile.ZipFile(path, "w") as z:
                for entry in manifest["files"]:
                    name = entry["name"]
                    z.write(source / name, PREFIX + "dataset/" + name)
                if fault != "missing":
                    z.writestr(
                        PREFIX + "LICENSE",
                        b"bad" if fault == "changed" else (source / "LICENSE").read_bytes(),
                    )
                z.writestr(PREFIX + "not-in-manifest.txt", b"ignore this file")

        zipped = root("archive")
        result = prepare(zipped, fetcher=never_fetch, archive_fetcher=archive)
        assert result["mode"] == "fixed commit HTTPS archive" and result["downloadedFiles"] == 18
        assert len(list((zipped / "work/dataset").iterdir())) == 18
        verify_directory(zipped / "work/dataset", manifest)
        checks.append("official archive publishes exactly the 18 allowlisted files")
        for fault in ("changed", "missing"):
            invalid = root("archive-" + fault)
            try:
                prepare(
                    invalid, fetcher=never_fetch, archive_fetcher=lambda path: archive(path, fault)
                )
            except ValueError:
                pass
            else:
                raise AssertionError("invalid archive accepted")
            assert not (invalid / "work/dataset").exists()
            checks.append(f"{fault} archive member stops setup without fallback")

        def fail(code):
            def blocked(path):
                raise subprocess.CalledProcessError(code, "simulated curl")

            return blocked

        recovered = root("timeout")
        result = prepare(recovered, fetcher=public_fixture_fetch, archive_fetcher=fail(28))
        assert result["mode"] == "fixed commit individual HTTPS files"
        verify_directory(recovered / "work/dataset", manifest)
        checks.append("temporary archive timeout can use pinned individual files")
        for code in (22, 60):
            denied = root("refused-" + str(code))
            try:
                prepare(denied, fetcher=never_fetch, archive_fetcher=fail(code))
            except subprocess.CalledProcessError as error:
                assert error.returncode == code
            else:
                raise AssertionError("refused transfer accepted")
            assert not (denied / "work/dataset").exists()
        checks.append("HTTP and certificate failures are never retried through another endpoint")
    report = {
        "status": "passed",
        "scope": "dataset setup integrity; real network download recorded separately",
        "checks": checks,
    }
    out = ROOT / "work/evidence"
    out.mkdir(parents=True, exist_ok=True)
    (out / "dataset-tests.json").write_text(json.dumps(report, indent=2))
    print(json.dumps(report))


if __name__ == "__main__":
    main()
