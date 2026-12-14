"""Bounded HTTPS transfers and allowlisted reads for the two pinned GitHub sources."""

from pathlib import Path
import stat
import subprocess
import time
import zipfile

MAX_BYTES = 16 * 1024 * 1024
# DNS, connection, interrupted transfer, timeout and stream errors only.
TRANSIENT = frozenset({6, 7, 18, 28, 52, 55, 56, 92})


def download(url, destination):
    """Retry a transient connection failure once. A failed transfer is never published."""
    for attempt in range(2):
        try:
            subprocess.run(
                [
                    "curl",
                    "--disable",
                    "--fail",
                    "--silent",
                    "--show-error",
                    "--location",
                    "--proto",
                    "=https",
                    "--proto-redir",
                    "=https",
                    "--tlsv1.2",
                    "--connect-timeout",
                    "12",
                    "--max-time",
                    "40",
                    "--max-filesize",
                    str(MAX_BYTES),
                    "--output",
                    str(destination),
                    url,
                ],
                check=True,
            )
            return
        except subprocess.CalledProcessError as exc:
            if attempt or exc.returncode not in TRANSIENT:
                raise
            time.sleep(1)


def read_archive(archive, prefix, jobs):
    """Use only the caller's paths. No archive-supplied path is used as a local filename."""
    with zipfile.ZipFile(archive) as z:
        names = z.namelist()
        total = 0
        for remote, destination in jobs:
            name = prefix + remote
            if names.count(name) != 1:
                raise ValueError("Expected one archive member: " + remote)
            entry = z.getinfo(name)
            total += entry.file_size
            if total > MAX_BYTES or entry.is_dir() or stat.S_ISLNK(entry.external_attr >> 16):
                raise ValueError("Unexpected archive size or member type")
            Path(destination).write_bytes(z.read(entry))
