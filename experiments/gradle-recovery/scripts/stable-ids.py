#!/usr/bin/env python3
"""Generate an aapt2 --stable-ids file covering every resource in the shipped public.xml.

The archived resource table assigns an integer id to each of its resources, and the decompiled
code carries those ids as literals. A regenerated table reassigns them, so the only way a
rebuild keeps the literals meaningful is to hand aapt2 the shipped mapping before it links.
This script produces that file from the frozen `res/values/public.xml`, which is the shipped
name-to-id mapping in text form, and refuses to write a partial or ambiguous one.

Usage:
    python stable-ids.py --out build/stable-ids.txt
    python stable-ids.py --public-xml archived/decoded/res/values/public.xml `
        --package com.mimikko.mimikkoui --out build/stable-ids.txt --json

Requires: Python 3.9+ (standard library only).

Exit codes: 0 written, 2 bad input (unreadable file, no entries, duplicate name or id).
"""

import argparse
import json
import os
import sys
import xml.etree.ElementTree as ElementTree

# experiments/gradle-recovery/scripts/<this file> -> repository root, so the default input
# resolves from any working directory.
REPO_ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
DEFAULT_PUBLIC_XML = os.path.join(REPO_ROOT, "archived", "decoded", "res", "values", "public.xml")
DEFAULT_PACKAGE = "com.mimikko.mimikkoui"


def read_public_ids(public_xml):
    """Return [(type, name, id)] in file order, or raise ValueError describing the defect."""
    try:
        root = ElementTree.parse(public_xml).getroot()
    except ElementTree.ParseError as exc:
        raise ValueError("not parseable as XML: %s" % exc)
    entries = []
    for element in root:
        if element.tag != "public":
            continue
        res_type = (element.get("type") or "").strip()
        res_name = (element.get("name") or "").strip()
        raw_id = (element.get("id") or "").strip()
        if not res_type or not res_name or not raw_id:
            raise ValueError("incomplete <public> element: %r" % (element.attrib,))
        try:
            res_id = int(raw_id, 16)
        except ValueError:
            raise ValueError("id is not hexadecimal: type=%s name=%s id=%r" % (res_type, res_name, raw_id))
        entries.append((res_type, res_name, res_id))
    if not entries:
        raise ValueError("no <public> elements found")
    seen_names = {}
    seen_ids = {}
    for res_type, res_name, res_id in entries:
        key = (res_type, res_name)
        if key in seen_names:
            raise ValueError("duplicate name %s/%s" % key)
        seen_names[key] = res_id
        if res_id in seen_ids:
            raise ValueError("duplicate id 0x%08x: %s/%s and %s/%s" % ((res_id,) + seen_ids[res_id] + key))
        seen_ids[res_id] = key
    return entries


def main(argv):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--public-xml", default=DEFAULT_PUBLIC_XML,
                    help="frozen res/values/public.xml (default: %(default)s)")
    ap.add_argument("--package", default=DEFAULT_PACKAGE,
                    help="package name the ids belong to, as aapt2 wants it prefixed (default: %(default)s)")
    ap.add_argument("--out", required=True, help="stable-ids file to write")
    ap.add_argument("--json", action="store_true", help="emit a JSON summary instead of key=value lines")
    args = ap.parse_args(argv)

    if not os.path.isfile(args.public_xml):
        sys.stderr.write("error: public.xml not found: %s\n" % args.public_xml)
        return 2
    try:
        entries = read_public_ids(args.public_xml)
    except ValueError as exc:
        sys.stderr.write("error: %s: %s\n" % (args.public_xml, exc))
        return 2

    lines = ["%s:%s/%s = 0x%08x" % (args.package, res_type, res_name, res_id)
             for res_type, res_name, res_id in entries]
    out_dir = os.path.dirname(os.path.abspath(args.out))
    if out_dir:
        os.makedirs(out_dir, exist_ok=True)
    # aapt2 parses this file itself; LF endings and no BOM are what it expects.
    with open(args.out, "w", encoding="utf-8", newline="\n") as handle:
        handle.write("\n".join(lines) + "\n")

    types = {}
    for res_type, _name, _id in entries:
        types[res_type] = types.get(res_type, 0) + 1
    summary = {
        "public_xml": args.public_xml.replace(os.sep, "/"),
        "stable_ids": args.out.replace(os.sep, "/"),
        "package": args.package,
        "entries": len(entries),
        "types": len(types),
        "id_min": "0x%08x" % min(entry[2] for entry in entries),
        "id_max": "0x%08x" % max(entry[2] for entry in entries),
        "entries_by_type": dict(sorted(types.items())),
    }
    if args.json:
        print(json.dumps(summary, indent=2, sort_keys=True))
    else:
        for key in ("public_xml", "stable_ids", "package", "entries", "types", "id_min", "id_max"):
            print("%s=%s" % (key, summary[key]))
        for res_type, count in summary["entries_by_type"].items():
            print("entries_by_type.%s=%d" % (res_type, count))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
