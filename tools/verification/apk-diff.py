#!/usr/bin/env python3
"""Byte-level comparison of two APK containers, entry by entry.

The rebuild claim for this project is "apktool output is byte-identical to the
archived APK apart from the signature". That claim is only meaningful if it is
re-measured, so this tool does the measurement: per-entry SHA-256, size and CRC
comparison plus the two-way set difference.

It replaces the one-shot `tmp_cmp_t5_t9.py`, `tmp_diff_decoded.py`,
`cmp_official.py` and `diff_official.py` probes.

Requires: Python 3.9+ (standard library only).

Usage:
    python apk-diff.py a.apk b.apk
    python apk-diff.py archived.apk archived-rebuilt.apk --ignore '^META-INF/.*\\.(RSA|SF|DSA|EC)$'
    python apk-diff.py a.apk b.apk --json

Exit codes: 0 containers equivalent (after --ignore), 1 differences found, 2 bad input.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
import zipfile

# Signature blocks change on every re-sign and never indicate a code difference.
DEFAULT_IGNORE = (r"^META-INF/MANIFEST\.MF$",
                  r"^META-INF/[^/]+\.(RSA|SF|DSA|EC)$")


def digest(zf: zipfile.ZipFile, name: str) -> str:
    sha = hashlib.sha256()
    with zf.open(name) as handle:
        while True:
            block = handle.read(1 << 20)
            if not block:
                break
            sha.update(block)
    return sha.hexdigest()


def index(zf: zipfile.ZipFile) -> dict[str, tuple[int, int, str]]:
    out: dict[str, tuple[int, int, str]] = {}
    for info in zf.infolist():
        if info.filename.endswith("/"):
            continue
        out[info.filename] = (info.file_size, info.CRC, digest(zf, info.filename))
    return out


def compare(path_a: str, path_b: str, ignore: list[str]) -> dict:
    try:
        zip_a = zipfile.ZipFile(path_a)
        zip_b = zipfile.ZipFile(path_b)
    except FileNotFoundError as exc:
        raise SystemExit(f"error: no such file: {exc.filename}")
    except (zipfile.BadZipFile, OSError) as exc:
        raise SystemExit(f"error: cannot read containers: {exc}")

    with zip_a, zip_b:
        left = index(zip_a)
        right = index(zip_b)

    patterns = [re.compile(pattern) for pattern in ignore]
    def ignored(name: str) -> bool:
        return any(pattern.search(name) for pattern in patterns)

    only_a = sorted(n for n in left if n not in right and not ignored(n))
    only_b = sorted(n for n in right if n not in left and not ignored(n))
    changed = sorted(n for n in left if n in right
                     and left[n][2] != right[n][2] and not ignored(n))
    ignored_changed = sorted(n for n in left if n in right
                             and left[n][2] != right[n][2] and ignored(n))
    return {
        "a": path_a,
        "b": path_b,
        "entries_a": len(left),
        "entries_b": len(right),
        "only_in_a": only_a,
        "only_in_b": only_b,
        "changed": [(name, left[name][0], right[name][0]) for name in changed],
        "ignored_changed": ignored_changed,
        "bytes_a": sum(v[0] for v in left.values()),
        "bytes_b": sum(v[0] for v in right.values()),
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="apk-diff.py",
        description="Compare two APK containers entry by entry (size, CRC, SHA-256).",
        epilog="Requires: Python 3.9+ standard library. Read-only.")
    parser.add_argument("a", help="reference container")
    parser.add_argument("b", help="container to compare against the reference")
    parser.add_argument("--ignore", action="append", default=list(DEFAULT_IGNORE),
                        help="regex of entry names to treat as expected to differ "
                             "(default: META-INF signature files)")
    parser.add_argument("--no-ignore", action="store_true",
                        help="compare every entry, including signature files")
    parser.add_argument("--json", action="store_true")
    parser.add_argument("--limit", type=int, default=40, help="rows printed per section")
    args = parser.parse_args(argv)

    ignore = [] if args.no_ignore else args.ignore
    result = compare(args.a, args.b, ignore)

    differences = (len(result["only_in_a"]) + len(result["only_in_b"])
                   + len(result["changed"]))
    if args.json:
        print(json.dumps({**result, "differences": differences}, indent=2))
        return 0 if differences == 0 else 1

    print(f"A = {result['a']}  entries={result['entries_a']} bytes={result['bytes_a']}")
    print(f"B = {result['b']}  entries={result['entries_b']} bytes={result['bytes_b']}")

    def section(title: str, rows: list, render) -> None:
        print(f"\n## {title} ({len(rows)})")
        for row in rows[: args.limit]:
            print("  " + render(row))
        if len(rows) > args.limit:
            print(f"  ... {len(rows) - args.limit} more")

    section("only in A", result["only_in_a"], lambda row: row)
    section("only in B", result["only_in_b"], lambda row: row)
    section("content differs", result["changed"],
            lambda row: f"{row[0]}  A={row[1]}B B={row[2]}B")
    section("ignored (signature) differences", result["ignored_changed"], lambda row: row)

    if differences == 0:
        print("\n# containers are equivalent for every non-ignored entry")
        return 0
    print(f"\n# {differences} unexpected difference(s)")
    return 1


if __name__ == "__main__":
    sys.exit(main())
