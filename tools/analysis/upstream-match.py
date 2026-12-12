#!/usr/bin/env python3
"""Match an upstream Java tree against the classes in the code index.

The reconstruction claims the desktop core is AOSP Launcher3 at a specific tag,
and that claim decides how much of the application can be rebuilt from upstream
source instead of from smali. A claim that large must be checkable against the
real upstream tree, not only against the class inventory of the frozen build.

Three matches are possible for an upstream file:

  descriptor   `Lcom/android/launcher3/Launcher;` exists in the index — the class
               survived obfuscation under its original name
  source       no such descriptor, but a class in the index carries this file
               name in its `.source` attribute — the class was renamed into
               `def/` (or elsewhere) and can still be traced back
  none         nothing in the frozen build descends from that upstream file

The reverse direction is reported too: classes living under the upstream package
in the frozen build whose `.source` matches no upstream file, which is what a
first-party addition inside vendor code looks like.

Requires: Python 3.9+ (standard library only) and an index database built by
`tools/analysis/code-index.py build`. The upstream tree is not distributed with
this repository; check it out yourself, for example
`git clone --depth 1 --branch android-8.1.0_r1 \\
  https://android.googlesource.com/platform/packages/apps/Launcher3 <dir>`.

Usage:
    python upstream-match.py <upstream-root> --db <index.sqlite>
    python upstream-match.py <upstream-root> --db <index.sqlite> --json
    python upstream-match.py <upstream-root> --db <index.sqlite> \
        --prefix com/android/launcher3 --list-limit 40

Exit codes: 0 success, 1 nothing matched (the tree and the index do not describe
the same program), 2 bad input.
"""

from __future__ import annotations

import argparse
import collections
import json
import os
import sqlite3
import sys


def load_index(db: str):
    """Return (descriptor -> row, file name -> [descriptors]) from the index."""
    if not os.path.isfile(db):
        print("error: no index database at %s" % db, file=sys.stderr)
        raise SystemExit(2)
    conn = sqlite3.connect(db)
    conn.row_factory = sqlite3.Row
    by_descriptor: dict[str, sqlite3.Row] = {}
    by_source: dict[str, list[str]] = collections.defaultdict(list)
    for row in conn.execute(
            "SELECT descriptor, source_file, pkg, is_interface FROM classes"):
        by_descriptor[row["descriptor"]] = row
        if row["source_file"]:
            by_source[row["source_file"]].append(row["descriptor"])
    return by_descriptor, by_source, conn


def upstream_files(root: str, prefix: str) -> list[str]:
    """Java files under `<root>/src/<prefix>`, relative to the source root."""
    source_root = os.path.join(root, "src")
    if not os.path.isdir(source_root):
        print("error: %s has no src/ directory" % root, file=sys.stderr)
        raise SystemExit(2)
    base = os.path.join(source_root, prefix.replace("/", os.sep))
    if not os.path.isdir(base):
        print("error: %s has no src/%s" % (root, prefix), file=sys.stderr)
        raise SystemExit(2)
    found = []
    for dirpath, _dirs, files in os.walk(base):
        for name in sorted(files):
            if not name.endswith(".java"):
                continue
            rel = os.path.relpath(os.path.join(dirpath, name), source_root)
            found.append(rel.replace(os.sep, "/"))
    return sorted(found)


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(
        prog="upstream-match.py",
        description="Match an upstream Java tree against the code index.")
    parser.add_argument("upstream", help="upstream project root (contains src/)")
    parser.add_argument("--db", required=True, help="index database")
    parser.add_argument("--prefix", default="com/android/launcher3",
                        help="package prefix to compare (default: the Launcher3 one)")
    parser.add_argument("--list-limit", type=int, default=20)
    parser.add_argument("--json", action="store_true")
    args = parser.parse_args(argv)

    by_descriptor, by_source, conn = load_index(args.db)
    files = upstream_files(args.upstream, args.prefix)

    exact, via_source, unmatched = [], [], []
    for rel in files:
        descriptor = "L" + rel[: -len(".java")] + ";"
        if descriptor in by_descriptor:
            exact.append((rel, descriptor))
            continue
        basename = rel.rsplit("/", 1)[-1]
        candidates = by_source.get(basename) or []
        if candidates:
            via_source.append((rel, sorted(candidates)))
        else:
            unmatched.append(rel)

    matched_descriptors = {descriptor for _rel, descriptor in exact}
    matched_descriptors |= {item for _rel, items in via_source for item in items}
    prefix_like = "L" + args.prefix + "/%"
    extra = []
    for row in conn.execute(
            "SELECT descriptor, source_file FROM classes WHERE descriptor LIKE ? "
            "ORDER BY descriptor", (prefix_like,)):
        if row["descriptor"] in matched_descriptors:
            continue
        if row["source_file"] and row["source_file"] in {
                rel.rsplit("/", 1)[-1] for rel in files}:
            continue
        extra.append((row["descriptor"], row["source_file"]))

    online = sum(1 for rel in files if rel.rsplit("/", 1)[-1] == "package-info.java")
    report = {
        "upstream_root": args.upstream,
        "prefix": args.prefix,
        "counts": {
            "upstream_java_files": len(files),
            "excluded_package_info": online,
            "matched_by_descriptor": len(exact),
            "matched_by_source_attribute": len(via_source),
            "unmatched_upstream_files": len(unmatched),
            "index_classes_in_prefix": len(exact) + len(extra),
            "index_classes_with_no_upstream_file": len(extra),
        },
        "unmatched_upstream": unmatched[: args.list_limit],
        "index_only": [{"descriptor": d, "source_file": s}
                       for d, s in extra[: args.list_limit]],
        "matched_by_source_attribute": [
            {"upstream": rel, "index": items}
            for rel, items in via_source[: args.list_limit]],
    }
    conn.close()

    if args.json:
        print(json.dumps(report, indent=2, sort_keys=True))
    else:
        for key, value in report["counts"].items():
            print("%-34s %d" % (key, value))
        if unmatched:
            print("\nupstream files with no counterpart in the frozen build:")
            for rel in unmatched[: args.list_limit]:
                print("  " + rel)
        if extra:
            print("\nclasses in the upstream package with no upstream source file:")
            for descriptor, source in extra[: args.list_limit]:
                print("  %s (%s)" % (descriptor, source or "no .source"))
        if via_source:
            print("\ntraced through the .source attribute:")
            for rel, items in via_source[: args.list_limit]:
                print("  %-58s %s" % (rel, ", ".join(items)))
    return 0 if (exact or via_source) else 1


if __name__ == "__main__":
    sys.exit(main())
