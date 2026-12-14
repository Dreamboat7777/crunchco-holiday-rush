"""Pinned public fixture integrity checks shared by setup and import."""

import csv, hashlib, io, json, pathlib

REPOSITORY = "isc-chlangle/sc-developer-contest-setup"
COMMIT = "90f15b90705043aab2cd79092db925acc3604a62"


def load_manifest(root):
    manifest = json.loads((pathlib.Path(root) / "official-manifest.json").read_text())
    if manifest["repository"] != REPOSITORY or manifest["commit"] != COMMIT:
        raise ValueError("Official repository or fixed commit differs")
    files = manifest["files"]
    names = [entry["name"] for entry in files]
    if (
        len(files) != 17
        or len(set(names)) != 17
        or any(pathlib.Path(n).name != n or not n.endswith(".csv") for n in names)
    ):
        raise ValueError("Expected exactly 17 distinct safe CSV filenames")
    return manifest


def check_bytes(data, entry, name):
    if hashlib.sha256(data).hexdigest() != entry["sha256"]:
        raise ValueError("SHA-256 mismatch: " + name)
    git_blob = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    if git_blob != entry["git_blob"]:
        raise ValueError("Git blob mismatch: " + name)
    return {"name": name, "sha256": entry["sha256"], "git_blob": git_blob, "bytes": len(data)}


def verified_csvs(directory, manifest):
    """Parse the same in-memory bytes we hashed. Callers exhaust each table before import."""
    directory = pathlib.Path(directory)
    expected = {entry["name"] for entry in manifest["files"]}
    if {p.name for p in directory.iterdir() if p.suffix.lower() == ".csv"} != expected:
        raise ValueError("Missing or unexpected CSV file in dataset directory")
    for name in expected | {"LICENSE"}:
        path = directory / name
        if path.is_symlink() or not path.is_file():
            raise ValueError("Expected a regular file: " + name)
    check_bytes((directory / "LICENSE").read_bytes(), manifest["license"], "LICENSE")
    for entry in manifest["files"]:
        name = entry["name"]
        data = (directory / name).read_bytes()
        item = check_bytes(data, entry, name)
        with io.StringIO(data.decode("utf-8"), newline="") as source:
            reader = csv.DictReader(source, strict=True)
            if not reader.fieldnames or len(set(reader.fieldnames)) != len(reader.fieldnames):
                raise ValueError("Missing or duplicate column name: " + name)
            yield entry, item, reader


def verify_directory(directory, manifest):
    checked = []
    for entry, item, reader in verified_csvs(directory, manifest):
        count = sum(1 for _ in reader)
        if count != entry["rows"]:
            raise ValueError("CSV row count mismatch: " + entry["name"])
        checked.append({**item, "rows": count})
    license_info = manifest["license"]
    checked.append(
        {
            "name": "LICENSE",
            "sha256": license_info["sha256"],
            "git_blob": license_info["git_blob"],
            "bytes": (pathlib.Path(directory) / "LICENSE").stat().st_size,
        }
    )
    return checked
