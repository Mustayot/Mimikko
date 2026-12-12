#!/usr/bin/env python3
"""Print the resource ids the shipped resources.arsc gives to named string resources.

Reads the `res_names` table of the smali index. The point is to obtain the identifiers that
the archived APK actually uses, so that a regenerated resource table can be compared with it
or pinned to it.

Usage:
    python shipped-ids.py --db <index.sqlite> a b c
    python shipped-ids.py --db <index.sqlite> --type string a b c

Output: one `<name>=<decimal id>` per line, on stdout, so a caller can parse it.
Exit codes: 0 found at least one, 1 a requested name is absent, 2 bad input.
"""

import argparse
import sqlite3
import sys


def main(argv):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--db", required=True)
    ap.add_argument("--type", default="string", help="resource type, e.g. string or id")
    ap.add_argument("names", nargs="+")
    args = ap.parse_args(argv)

    con = sqlite3.connect(args.db)
    missing = 0
    for name in args.names:
        row = con.execute(
            "select res_id from res_names where res_type = ? and res_name = ?", (args.type, name)).fetchone()
        if row is None:
            sys.stderr.write("error: no %s resource named %s in the index\n" % (args.type, name))
            missing += 1
            continue
        print("%s=%d" % (name, row[0]))
    return 1 if missing else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
