#!/usr/bin/env python3
"""Select a stratified, defensible sample of first-party classes for the compile-rate test.

The universe is taken from the repository's own dependency contract
(`data/contracts/dependencies.json`, `first_party.blocks`), not from a guess about which
packages are interesting. Inside that universe the sample is stratified by the role a class
plays, so the result is not dominated by whichever kind of class happens to be most common.

Excluded on purpose, and each exclusion is mechanical rather than editorial:

  * inner and anonymous classes (a `$` in the descriptor) — they cannot be compiled alone;
  * generated resource tables — a class carrying ten or more `0x7f…` literal fields is an
    obfuscated `R`, and the project already measures those separately;
  * interfaces and annotations as their own stratum? no: they are kept, they are cheap;
  * `package-info` and empty stubs.

Usage:
    python select-sample.py --db <index.sqlite> --decompiled <jadx tree> --out sample.txt \
        [--per-stratum 60]

Output is one line per class: `<path relative to the decompiled tree><tab><stratum>`.
Deterministic: sorted by path inside each stratum, so a re-run selects the same classes.

Requires: Python 3.9+, standard library only.
Exit codes: 0 written, 2 bad input.
"""

import argparse
import json
import os
import re
import sqlite3
import sys

def find_repo_root(start):
    """Walk up until the repository root is found, rather than counting parents."""
    path = os.path.abspath(start)
    while True:
        if os.path.isfile(os.path.join(path, "AGENTS.md")) and os.path.isdir(os.path.join(path, "tools")):
            return path
        parent = os.path.dirname(path)
        if parent == path:
            fail("could not locate the repository root from %s" % start)
        path = parent


def fail(msg):
    sys.stderr.write("error: %s\n" % msg)
    sys.exit(2)


STRATA = [
    # (stratum, predicate on (descriptor, super, source_file, is_interface, path, simple_name))
    ("activity", lambda d, sup, src, iface, path, name: not iface and sup and sup.endswith("Activity;")),
    ("fragment", lambda d, sup, src, iface, path, name: not iface and sup and "/Fragment;" in sup),
    ("adapter", lambda d, sup, src, iface, path, name: not iface and sup and "Adapter;" in sup),
    ("service", lambda d, sup, src, iface, path, name: not iface and sup and "Service;" in sup),
    ("bean", lambda d, sup, src, iface, path, name: not iface and ("/beans/" in path or re.search(
        r"(Bean|Model|Info|Data|Entity|Item|Response|Result|Vo)$", name))),
    ("util", lambda d, sup, src, iface, path, name: not iface and ("/utils/" in path or re.search(
        r"(Util|Utils|Tool|Tools|Helper|Manager|ManagerImpl)$", name))),
    ("interface", lambda d, sup, src, iface, path, name: iface),
    ("other", lambda d, sup, src, iface, path, name: True),
]


def main(argv):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--db", required=True)
    ap.add_argument("--decompiled", required=True)
    ap.add_argument("--contract", default=os.path.join(find_repo_root(os.path.dirname(os.path.abspath(__file__))),
                                                      "data/contracts/dependencies.json"))
    ap.add_argument("--out", required=True)
    ap.add_argument("--per-stratum", type=int, default=60)
    args = ap.parse_args(argv)

    if not os.path.isfile(args.db):
        fail("index database not found: %s" % args.db)
    with open(args.contract, encoding="utf-8") as fh:
        contract = json.load(fh)
    prefixes = [b["block"] for b in contract["first_party"]["blocks"] if b["block"].startswith(("com/", "def"))]
    # "def (obfuscated core)" carries a human label; the prefix is the token before the space.
    prefixes = [p.split()[0] for p in prefixes]

    con = sqlite3.connect(args.db)
    cur = con.cursor()
    rows = list(cur.execute(
        "select id, descriptor, super, source_file, is_interface from classes"))

    resid_counts = {}
    for cid, initial in cur.execute("select class_id, initial from fields where type='I' and initial like '0x7f%'"):
        resid_counts[cid] = resid_counts.get(cid, 0) + 1

    by_stratum = {name: [] for name, _ in STRATA}
    for cid, desc, sup, src, iface in rows:
        if "$" in desc:
            continue
        body = desc[1:-1]
        if not any(body == p or body.startswith(p + "/") for p in prefixes):
            continue
        if resid_counts.get(cid, 0) >= 10:
            continue  # an obfuscated R table, measured separately
        if src and src in ("package-info.java",):
            continue
        simple = body.rsplit("/", 1)[-1]
        rel_path = body + ".java"
        if not os.path.isfile(os.path.join(args.decompiled, rel_path.replace("/", os.sep))):
            continue
        for name, pred in STRATA:
            if pred(desc, sup, src, iface, rel_path, simple):
                by_stratum[name].append(rel_path)
                break

    lines = []
    summary = []
    for name, _ in STRATA:
        picked = sorted(set(by_stratum[name]))[: args.per_stratum]
        summary.append((name, len(set(by_stratum[name])), len(picked)))
        for p in picked:
            lines.append("%s\t%s" % (p, name))

    out_dir = os.path.dirname(os.path.abspath(args.out))
    if out_dir and not os.path.isdir(out_dir):
        os.makedirs(out_dir, exist_ok=True)
    with open(args.out, "w", encoding="utf-8", newline="\n") as fh:
        fh.write("\n".join(lines) + "\n")

    print("first_party_prefixes=%s" % ",".join(prefixes))
    for name, available, picked in summary:
        print("stratum[%s]: available=%d sampled=%d" % (name, available, picked))
    print("sample_size=%d" % len(lines))
    print("out=%s" % args.out)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
