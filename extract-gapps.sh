#!/usr/bin/env bash
# Restore the Android 16 x86_64 GApps APKs from the adjacent release archive.
set -euo pipefail
export LC_ALL=C
shopt -s nullglob

if (( $# != 0 )); then
    printf 'Usage: %s\n' "$0" >&2
    exit 2
fi

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
archive="$root/zendroid-avd-gapps-api36-x86_64.tar.gz"
parts=("$archive".part-*)
if (( ${#parts[@]} )); then
    if [[ -e "$archive" ]]; then
        printf 'Keep either %s or its split parts beside the script.\n' "${archive##*/}" >&2
        exit 1
    fi
    for i in "${!parts[@]}"; do
        printf -v suffix '%03d' "$i"
        if [[ "${parts[i]}" != "$archive.part-$suffix" || ! -f "${parts[i]}" ]]; then
            printf 'Missing or invalid archive part: %s.part-%s\n' "${archive##*/}" "$suffix" >&2
            exit 1
        fi
    done
else
    if [[ ! -f "$archive" ]]; then
        printf 'Place %s or its split parts beside the script.\n' "${archive##*/}" >&2
        exit 1
    fi
    parts=("$archive")
fi

cat -- "${parts[@]}" | python3 - "$root" 3<&0 <<'PY'
import gzip
import hashlib
import re
import shutil
import sys
import tarfile
from pathlib import Path, PurePosixPath
from tempfile import TemporaryDirectory

APK_COUNT = 34


def load_checksums(file):
    checksums = {}
    for line in file.read_text(encoding="utf-8").splitlines():
        digest, name = line.split(maxsplit=1)
        path = PurePosixPath(name)
        if (
            not re.fullmatch(r"[0-9a-f]{64}", digest)
            or path.parts[:1] != ("prebuilts",)
            or ".." in path.parts
            or name != path.as_posix()
            or path.suffix != ".apk"
            or name in checksums
        ):
            raise ValueError(f"Invalid SHA256SUMS entry: {name}")
        checksums[name] = digest
    if len(checksums) != APK_COUNT:
        raise ValueError(f"SHA256SUMS must list {APK_COUNT} APKs.")
    return checksums


def extract(stream, staging, checksums):
    seen = set()
    with tarfile.open(fileobj=stream, mode="r|") as archive:
        for member in archive:
            name = member.name
            if not member.isfile() or name not in checksums or name in seen:
                raise ValueError(f"Unexpected archive entry: {name!r}")
            target = staging / name
            target.parent.mkdir(parents=True, exist_ok=True)
            with archive.extractfile(member) as source, target.open("xb") as output:
                shutil.copyfileobj(source, output)
            verify_checksum(target, checksums[name])
            seen.add(name)
    missing = checksums.keys() - seen
    if missing:
        raise ValueError("Missing archive entries: " + ", ".join(sorted(missing)))
    # Read through the gzip trailer so a truncated archive fails before installation.
    while stream.read(1024 * 1024):
        pass


def verify_checksum(path, expected):
    digest = hashlib.sha256()
    with path.open("rb") as apk:
        for chunk in iter(lambda: apk.read(1024 * 1024), b""):
            digest.update(chunk)
    if digest.hexdigest() != expected:
        raise ValueError(f"SHA-256 mismatch: {path}")


def main():
    gapps = Path(sys.argv[1])
    destination = gapps / "prebuilts"
    checksums = load_checksums(gapps / "SHA256SUMS")
    with TemporaryDirectory(prefix=".gapps-extract-", dir=gapps) as temp:
        staging = Path(temp)
        with open(3, "rb") as compressed, gzip.GzipFile(fileobj=compressed) as stream:
            extract(stream, staging, checksums)

        if destination.is_symlink() or (destination.exists() and not destination.is_dir()):
            raise ValueError(f"Expected a directory at {destination}")
        if destination.is_dir():
            try:
                for name, digest in checksums.items():
                    verify_checksum(gapps / name, digest)
            except (OSError, ValueError) as error:
                raise ValueError(f"Existing prebuilts differ. Move them aside to unpack again. {error}") from error
            print(f"Archive and existing prebuilts/ verified ({APK_COUNT} APKs).")
        else:
            (staging / "prebuilts").rename(destination)
            print(f"Extracted and verified {APK_COUNT} APKs in prebuilts/.")


try:
    main()
except (EOFError, OSError, ValueError, tarfile.TarError) as error:
    sys.exit(f"GApps extraction failed: {error}")
PY
