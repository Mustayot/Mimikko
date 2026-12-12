#!/usr/bin/env python3
"""Turn a java-recovery.py compile report into a compilable-rate table.

A class "compiles" when the compile report contains no diagnostic attributed to that file.
That is the only defensible definition available offline: the closure around the class may
fail, but the class itself is then not the reason.

Usage:
    python compile-rate.py --report reports/sample-androidjar-sourcepath.json \
        --sample build/sample-classes.txt [--out reports/compile-rate.md]

`--sample` is the file select-sample.py writes: `<path>\t<stratum>` per line.

Output: one `stratum[...]` line per stratum, `compilable=<n>`, `sample=<n>`, `rate=<pct>`,
and optionally a Markdown table. Exit codes: 0 written, 2 bad input.
"""

import argparse
import collections
import json
import os
import sys


def main(argv):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--report", required=True)
    ap.add_argument("--sample", required=True)
    ap.add_argument("--out", help="write a Markdown table here")
    ap.add_argument("--label", default="", help="label used in the Markdown heading")
    args = ap.parse_args(argv)

    if not os.path.isfile(args.report):
        sys.stderr.write("error: report not found: %s\n" % args.report)
        return 2
    if not os.path.isfile(args.sample):
        sys.stderr.write("error: sample list not found: %s\n" % args.sample)
        return 2

    strata = {}
    with open(args.sample, encoding="utf-8-sig") as fh:
        for line in fh:
            line = line.strip()
            if not line:
                continue
            parts = line.split("\t")
            strata[parts[0]] = parts[1] if len(parts) > 1 else "(unlabelled)"

    with open(args.report, encoding="utf-8") as fh:
        report = json.load(fh)
    own = {row["file"]: row["diagnostics"] for row in report["summary"].get("per_file", [])}

    by_stratum = collections.defaultdict(lambda: [0, 0])
    for path, stratum in strata.items():
        key = path.replace("\\", "/")
        by_stratum[stratum][1] += 1
        if own.get(key, 0) == 0:
            by_stratum[stratum][0] += 1

    total_ok = sum(v[0] for v in by_stratum.values())
    total = sum(v[1] for v in by_stratum.values())
    lines = []
    for stratum in sorted(by_stratum):
        ok, n = by_stratum[stratum]
        pct = (100.0 * ok / n) if n else 0.0
        print("stratum[%s]: compilable=%d sample=%d rate=%.1f%%" % (stratum, ok, n, pct))
        lines.append((stratum, ok, n, pct))
    overall = (100.0 * total_ok / total) if total else 0.0
    print("compilable=%d" % total_ok)
    print("sample=%d" % total)
    print("rate=%.2f%%" % overall)
    print("closure_files_with_diagnostics=%d" % report["summary"].get("files_with_diagnostics", -1))
    print("closure_diagnostics=%d" % report["summary"].get("diagnostics", -1))

    if args.out:
        os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
        md = []
        if args.label:
            md.append("## %s" % args.label)
            md.append("")
        md.append("| stratum | compilable | sample | rate |")
        md.append("|---|---|---|---|")
        for stratum, ok, n, pct in lines:
            md.append("| %s | %d | %d | %.1f %% |" % (stratum, ok, n, pct))
        md.append("| **all** | **%d** | **%d** | **%.2f %%** |" % (total_ok, total, overall))
        md.append("")
        md.append("A class counts as compilable when no diagnostic is attributed to its own "
                  "file. The closure around it may still fail; %d files in the closure carried "
                  "diagnostics, %d in total."
                  % (report["summary"].get("files_with_diagnostics", -1),
                     report["summary"].get("diagnostics", -1)))
        with open(args.out, "w", encoding="utf-8", newline="\n") as fh:
            fh.write("\n".join(md) + "\n")
        print("out=%s" % args.out)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
