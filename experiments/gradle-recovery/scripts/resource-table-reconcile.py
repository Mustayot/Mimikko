#!/usr/bin/env python3
"""Reconcile a rebuilt resource table against the shipped name-to-id mapping, entry by entry.

The rebuild decision is sound only if every resource keeps the integer id the decompiled code
loads. This script answers that with four numbers, not with a spot check: how many entries
agree, how many the rebuild added, how many it lost, and how many names exist on both sides
under different ids. Each side is either the frozen `res/values/public.xml` (decoded from XML)
or a binary table read back through `aapt2 dump resources`, so the same code compares the
shipped APK against the rebuilt APK as well as the shipped XML against either.

`public.xml` is not the whole shipped table: it lists 7,895 public resources, while the shipped
`resources.arsc` also carries a handful of private entries that no `<public>` element names.
Comparing against the shipped APK therefore catches renumbering that the XML side cannot see.

Usage:
    python resource-table-reconcile.py --aapt2 <sdk>/build-tools/36.0.0/aapt2.exe --table build/pinned.apk
    python resource-table-reconcile.py --aapt2 <aapt2> --table build/pinned.apk --json
    python resource-table-reconcile.py --aapt2 <aapt2> --table build/pinned.apk `
        --factory <local-archive>/baseline/archived.apk --dump-out build/dump.txt

Requires: Python 3.9+ (standard library only) and aapt2 2.19+ on the machine.

Exit codes: 0 the two tables are identical, 1 any difference, 2 bad input.
"""

import argparse
import json
import os
import re
import subprocess
import sys
import xml.etree.ElementTree as ElementTree

# experiments/gradle-recovery/scripts/<this file> -> repository root, so the default input
# resolves from any working directory.
REPO_ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
DEFAULT_FACTORY = os.path.join(REPO_ROOT, "archived", "decoded", "res", "values", "public.xml")
DEFAULT_PACKAGE = "com.mimikko.mimikkoui"
SAMPLE_LIMIT = 25

# `aapt2 dump resources` prints one line per entry, indented under its type block:
#     resource 0x7f010000 anim/a PUBLIC
# The trailing word is a visibility flag and only appears for public entries.
RESOURCE_LINE = re.compile(r"^\s+resource 0x([0-9a-fA-F]{8}) ([A-Za-z0-9_-]+)/(\S+?)(?:\s|$)")
PACKAGE_LINE = re.compile(r"^Package name=(\S+) id=([0-9a-fA-F]+)")


def read_public_ids(public_xml):
    """Return {(type, name): id} from the frozen public.xml."""
    root = ElementTree.parse(public_xml).getroot()
    entries = {}
    for element in root:
        if element.tag != "public":
            continue
        entries[(element.get("type"), element.get("name"))] = int(element.get("id"), 16)
    return entries


def read_table_ids(aapt2, resource_file, package, dump_out=None):
    """Return {(type, name): id} for one package, read from the binary table via aapt2 dump."""
    command = [aapt2, "dump", "resources", resource_file]
    completed = subprocess.run(command, capture_output=True)
    if completed.returncode != 0:
        raise RuntimeError("aapt2 dump resources failed (exit %d): %s"
                           % (completed.returncode,
                              completed.stderr.decode("utf-8", "replace").strip()))
    # Windows trap: aapt2 writes the dump in the console code page, not UTF-8, so a strict
    # text-mode read raises UnicodeDecodeError on any non-ASCII string value. The entry lines
    # this script parses are pure ASCII, so decode leniently and keep the bytes for evidence.
    if dump_out:
        os.makedirs(os.path.dirname(os.path.abspath(dump_out)), exist_ok=True)
        with open(dump_out, "wb") as handle:
            handle.write(completed.stdout)
    text = completed.stdout.decode("utf-8", "replace")
    entries = {}
    current = None
    for line in text.splitlines():
        match = PACKAGE_LINE.match(line)
        if match:
            current = match.group(1)
            continue
        if current is not None and current != package:
            continue
        match = RESOURCE_LINE.match(line)
        if not match:
            continue
        res_id = int(match.group(1), 16)
        key = (match.group(2), match.group(3))
        if key in entries and entries[key] != res_id:
            raise RuntimeError("duplicate resource %s/%s in the table" % key)
        entries[key] = res_id
    return entries


def compare(factory, candidate):
    """Classify every entry. Returns (counts, detail)."""
    matched = {}
    id_mismatch = {}
    for key, factory_id in factory.items():
        candidate_id = candidate.get(key)
        if candidate_id is None:
            continue
        if candidate_id == factory_id:
            matched[key] = factory_id
        else:
            id_mismatch[key] = (factory_id, candidate_id)
    missing = {key: value for key, value in factory.items() if key not in candidate}
    extra = {key: value for key, value in candidate.items() if key not in factory}

    def sample(mapping):
        keys = sorted(mapping)[:SAMPLE_LIMIT]
        out = []
        for key in keys:
            value = mapping[key]
            if isinstance(value, tuple):
                out.append({"resource": "%s/%s" % key, "factory_id": "0x%08x" % value[0],
                            "rebuilt_id": "0x%08x" % value[1]})
            else:
                out.append({"resource": "%s/%s" % key, "id": "0x%08x" % value})
        return out

    detail = {
        "matched": sample(matched),
        "id_mismatch": sample(id_mismatch),
        "missing": sample(missing),
        "extra": sample(extra),
    }
    counts = {
        "factory_entries": len(factory),
        "rebuilt_entries": len(candidate),
        "matched": len(matched),
        "id_mismatch": len(id_mismatch),
        "missing": len(missing),
        "extra": len(extra),
    }
    counts["identical"] = counts["matched"] == counts["factory_entries"] == counts["rebuilt_entries"]
    return counts, detail


def per_type(entries):
    counts = {}
    for res_type, _name in entries:
        counts[res_type] = counts.get(res_type, 0) + 1
    return dict(sorted(counts.items()))


def read_factory_ids(aapt2, factory, package):
    """Return ({(type, name): id}, kind), where kind names the form the factory side took."""
    if factory.lower().endswith(".xml"):
        return read_public_ids(factory), "public.xml"
    return read_table_ids(aapt2, factory, package), "binary table"


def main(argv):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--aapt2", required=True, help="path to aapt2, used to read the binary table")
    ap.add_argument("--table", required=True, help="rebuilt APK or extracted resources.arsc to read")
    ap.add_argument("--factory", default=DEFAULT_FACTORY,
                    help="factory side: the frozen res/values/public.xml, or the shipped APK "
                         "(default: %(default)s)")
    ap.add_argument("--package", default=DEFAULT_PACKAGE,
                    help="resource package of --table (default: %(default)s)")
    ap.add_argument("--factory-package",
                    help="resource package of --factory when it is a binary table; defaults to "
                         "--package. They differ when the rebuild is a different application "
                         "identity, and then the two tables are not directly comparable")
    ap.add_argument("--dump-out", help="also write the raw aapt2 dump of --table here, for evidence")
    ap.add_argument("--json", action="store_true", help="emit a JSON object instead of key=value lines")
    args = ap.parse_args(argv)

    for path in (args.aapt2, args.table, args.factory):
        if not os.path.isfile(path):
            sys.stderr.write("error: not a file: %s\n" % path)
            return 2
    try:
        factory, factory_kind = read_factory_ids(args.aapt2, args.factory,
                                                 args.factory_package or args.package)
    except ElementTree.ParseError as exc:
        sys.stderr.write("error: cannot parse %s as XML: %s\n" % (args.factory, exc))
        return 2
    except (TypeError, ValueError) as exc:
        sys.stderr.write("error: incomplete <public> element in %s: %s\n" % (args.factory, exc))
        return 2
    except RuntimeError as exc:
        sys.stderr.write("error: %s\n" % exc)
        return 2
    if not factory:
        sys.stderr.write("error: no entries read from the factory side %s for package %s\n"
                         % (args.factory, args.factory_package or args.package))
        return 2
    try:
        candidate = read_table_ids(args.aapt2, args.table, args.package, args.dump_out)
    except RuntimeError as exc:
        sys.stderr.write("error: %s\n" % exc)
        return 2
    if not candidate:
        sys.stderr.write("error: no resources read from %s for package %s; check --package\n"
                         % (args.table, args.package))
        return 2

    counts, detail = compare(factory, candidate)
    report = {
        "aapt2": args.aapt2,
        "table": args.table,
        "factory": args.factory,
        "factory_kind": factory_kind,
        "package": args.package,
        "factory_package": args.factory_package or args.package,
        "counts": counts,
        "factory_entries_by_type": per_type(factory),
        "rebuilt_entries_by_type": per_type(candidate),
        "samples": detail,
        "sample_limit": SAMPLE_LIMIT,
    }
    if args.json:
        print(json.dumps(report, indent=2, sort_keys=True))
    else:
        for key in ("factory_entries", "rebuilt_entries", "matched", "extra", "missing", "id_mismatch"):
            print("%s=%d" % (key, counts[key]))
        print("identical=%s" % str(counts["identical"]).lower())
        for category in ("extra", "missing", "id_mismatch"):
            for item in detail[category]:
                extra = ""
                if "factory_id" in item:
                    extra = " factory=%s rebuilt=%s" % (item["factory_id"], item["rebuilt_id"])
                else:
                    extra = " id=%s" % item["id"]
                print("%s %s/%s%s" % (category, item["resource"].split("/")[0],
                                      item["resource"].split("/", 1)[1], extra))
    return 0 if counts["identical"] else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
