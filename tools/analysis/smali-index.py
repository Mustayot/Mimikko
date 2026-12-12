#!/usr/bin/env python3
"""Static analysis of a decoded smali tree (apktool output).

Consolidates the ad-hoc `probe1..probe6.py`, `smali_refcheck.py` and
`find_lock_usage*.py` probes into one parameterised tool. Four subcommands:

  census    per dex-root / per-package file and byte census
  sources   .source directive recovery statistics (obfuscation evidence)
  refcheck  dangling method/field references inside the tree
  grep      regex search over smali lines

`refcheck` exists because `apktool b` does not validate references: a bad
`invoke-*` or `sget` compiles fine and then raises VerifyError /
NoSuchMethodError at class load on ART, which kills the process during
Application.onCreate. Catching that offline is much cheaper than a device run.

Requires: Python 3.9+ (standard library only).

Usage:
    python smali-index.py census  archived/decoded
    python smali-index.py sources archived/decoded --limit 20
    python smali-index.py refcheck archived/decoded
    python smali-index.py grep    archived/decoded --pattern "mimikkoui[a-z]+key" --limit 20

`<tree>` is the apktool project root: the directory that contains smali/,
smali_classes2/, ... (or a single smali root).

Exit codes: 0 clean / success, 1 findings (refcheck) or failure, 2 bad input.
"""

from __future__ import annotations

import argparse
import collections
import os
import re
import sys

SMALI_ROOT_RE = re.compile(r"^smali(_classes\d+)?$")
CLASS_DIRECTIVE_RE = re.compile(r"^\.class\s+.*?(L[^;\s]+;)", re.M)
SUPER_RE = re.compile(r"^\.super\s+(L[^;\s]+;)", re.M)
IMPLEMENTS_RE = re.compile(r"^\.implements\s+(L[^;\s]+;)", re.M)
SOURCE_RE = re.compile(r'^\.source\s+"(.*)"\s*$', re.M)
FIELD_DECL_RE = re.compile(r"^\.field\s+.*?([A-Za-z_$][\w$]*)\s*:\s*(\S+)\s*$", re.M)
METHOD_DECL_RE = re.compile(r"^\.method\s+.*?([\w$<>]+)\(([^)]*)\)(\S+)\s*$", re.M)

INVOKE_RE = re.compile(r"^\s*invoke-\w+(?:/range)?\s+\{[^}]*\},\s*(L[^;\s]+;)->([\w$<>]+)\(([^)]*)\)(\S+)")
FIELD_REF_RE = re.compile(r"^\s*(?:s|i)get-\w+|^\s*(?:s|i)put-\w+")
FIELD_TARGET_RE = re.compile(r",\s*(L[^;\s]+;)->([A-Za-z_$][\w$]*):(\S+)\s*$")


def resolve_roots(tree: str) -> list[str]:
    """Return the smali roots under `tree` (or `tree` itself if it is one)."""
    if not os.path.isdir(tree):
        raise SystemExit(f"error: not a directory: {tree}")
    subdirs = [d for d in sorted(os.listdir(tree)) if SMALI_ROOT_RE.match(d)
               and os.path.isdir(os.path.join(tree, d))]
    if subdirs:
        return [os.path.join(tree, d) for d in subdirs]
    if any(f.endswith(".smali") for f in os.listdir(tree)[:200]):
        return [tree]
    raise SystemExit(
        f"error: {tree} contains neither smali*/ directories nor .smali files")


def iter_smali(roots: list[str]):
    """Yield (root, path) for every .smali file under the given roots."""
    for root in roots:
        for dirpath, _dirs, files in os.walk(root):
            for name in files:
                if name.endswith(".smali"):
                    yield root, os.path.join(dirpath, name)


def descriptor_for(root: str, path: str) -> str:
    """Reconstruct the class descriptor from a .smali path and its root."""
    rel = os.path.relpath(path, root).replace(os.sep, "/")
    return "L" + rel[: -len(".smali")] + ";"


def read_text(path: str) -> str:
    with open(path, "r", encoding="utf-8", errors="replace") as handle:
        return handle.read()


# ---------------------------------------------------------------------------
# census
# ---------------------------------------------------------------------------
def cmd_census(args) -> int:
    roots = resolve_roots(args.tree)
    total_files = 0
    total_bytes = 0
    per_root = collections.Counter()
    per_pkg = collections.Counter()
    pkg_bytes = collections.Counter()
    for root in roots:
        count = 0
        for _root, path in iter_smali([root]):
            count += 1
            size = os.path.getsize(path)
            total_bytes += size
            rel = os.path.relpath(path, root).replace(os.sep, "/")
            parts = rel.split("/")
            pkg = parts[0] if len(parts) > 1 else "(default)"
            per_pkg[pkg] += 1
            pkg_bytes[pkg] += size
        per_root[os.path.basename(root)] = count
        total_files += count

    print(f"# {args.tree}")
    print(f"files={total_files} bytes={total_bytes} roots={len(roots)}")
    print("\n## per dex root")
    for name, count in sorted(per_root.items()):
        print(f"  {name:<18} {count:>6}")
    print(f"\n## per top-level package (top {args.top})")
    for pkg, count in per_pkg.most_common(args.top):
        print(f"  {pkg:<18} {count:>6}  {pkg_bytes[pkg] / 1024.0:>10.0f} KiB")
    return 0


# ---------------------------------------------------------------------------
# sources
# ---------------------------------------------------------------------------
def cmd_sources(args) -> int:
    roots = resolve_roots(args.tree)
    total = 0
    with_source = 0
    by_source: dict[str, list[str]] = {}
    missing: list[str] = []
    for root, path in iter_smali(roots):
        total += 1
        desc = descriptor_for(root, path)
        match = SOURCE_RE.search(read_text(path)[:4000])
        if not match:
            missing.append(desc)
            continue
        with_source += 1
        by_source.setdefault(match.group(1), []).append(desc)

    duplicates = {src: classes for src, classes in by_source.items()
                  if len(classes) > 1
                  and not all("$" in c for c in classes)}
    pct = (100.0 * with_source / total) if total else 0.0
    print(f"# {args.tree}")
    print(f"classes={total} with_source={with_source} ({pct:.1f}%) "
          f"distinct_sources={len(by_source)} without_source={len(missing)}")
    print(f"source names shared by several top-level classes: {len(duplicates)}")
    shown = 0
    for src, classes in sorted(duplicates.items(), key=lambda kv: -len(kv[1])):
        print(f"\n  {src}  ({len(classes)} classes)")
        for desc in sorted(classes)[:6]:
            print(f"    {desc}")
        if len(classes) > 6:
            print(f"    ... {len(classes) - 6} more")
        shown += 1
        if shown >= args.limit:
            break
    if missing and args.list_missing:
        print("\n## classes without .source")
        for desc in missing[: args.limit]:
            print(f"  {desc}")
    return 0


# ---------------------------------------------------------------------------
# refcheck
# ---------------------------------------------------------------------------
class ClassTable:
    def __init__(self) -> None:
        self.methods: dict[str, set[str]] = {}
        self.fields: dict[str, set[str]] = {}
        self.supers: dict[str, str | None] = {}
        self.ifaces: dict[str, list[str]] = {}

    def add(self, desc, methods, fields, super_desc, ifaces) -> None:
        self.methods[desc] = methods
        self.fields[desc] = fields
        self.supers[desc] = super_desc
        self.ifaces[desc] = ifaces

    def has_method(self, desc: str, signature: str) -> bool | None:
        """True/False, or None when the answer depends on an out-of-tree class."""
        seen: set[str] = set()
        queue = [desc]
        unknown = False
        while queue:
            current = queue.pop()
            if current in seen:
                continue
            seen.add(current)
            if current not in self.methods:
                unknown = True
                continue
            if signature in self.methods[current]:
                return True
            parent = self.supers.get(current)
            if parent:
                queue.append(parent)
            queue.extend(self.ifaces.get(current, []))
        return None if unknown else False

    def has_field(self, desc: str, signature: str) -> bool | None:
        seen: set[str] = set()
        queue = [desc]
        unknown = False
        while queue:
            current = queue.pop()
            if current in seen:
                continue
            seen.add(current)
            if current not in self.fields:
                unknown = True
                continue
            if signature in self.fields[current]:
                return True
            parent = self.supers.get(current)
            if parent:
                queue.append(parent)
            queue.extend(self.ifaces.get(current, []))
        return None if unknown else False


def build_table(roots: list[str], limit_files: int = 0) -> ClassTable:
    table = ClassTable()
    for index, (root, path) in enumerate(iter_smali(roots)):
        if limit_files and index >= limit_files:
            break
        text = read_text(path)
        cls = CLASS_DIRECTIVE_RE.search(text)
        if not cls:
            continue
        desc = cls.group(1)
        super_match = SUPER_RE.search(text)
        methods = {
            f"{name}({params}){ret}" for name, params, ret in METHOD_DECL_RE.findall(text)
        }
        fields = {f"{name}:{dtype}" for name, dtype in FIELD_DECL_RE.findall(text)}
        table.add(desc, methods, fields,
                  super_match.group(1) if super_match else None,
                  IMPLEMENTS_RE.findall(text))
    return table


def cmd_refcheck(args) -> int:
    roots = resolve_roots(args.tree)
    print(f"# building symbol table from {args.tree}", file=sys.stderr)
    table = build_table(roots, args.max_scan)
    print(f"# {len(table.methods)} classes indexed; scanning references", file=sys.stderr)

    dangling = 0
    unverifiable = 0
    files_with_issues = 0
    for root, path in iter_smali(roots):
        text = read_text(path)
        hits = []
        for lineno, line in enumerate(text.split("\n"), start=1):
            stripped = line.strip()
            if stripped.startswith("invoke-"):
                match = INVOKE_RE.match(line)
                if not match:
                    continue
                target, name, params, ret = match.groups()
                if target not in table.methods:
                    continue
                verdict = table.has_method(target, f"{name}({params}){ret}")
                if verdict is False:
                    hits.append((lineno, f"unresolved method {target}->{name}({params}){ret}"))
                elif verdict is None:
                    unverifiable += 1
            elif FIELD_REF_RE.match(line):
                match = FIELD_TARGET_RE.search(line)
                if not match:
                    continue
                target, name, dtype = match.groups()
                if target not in table.methods:
                    continue
                verdict = table.has_field(target, f"{name}:{dtype}")
                if verdict is False:
                    hits.append((lineno, f"unresolved field {target}->{name}:{dtype}"))
                elif verdict is None:
                    unverifiable += 1
        if hits:
            files_with_issues += 1
            rel = os.path.relpath(path, args.tree)
            for lineno, message in hits[: args.per_file]:
                print(f"{rel}:{lineno}: {message}")
            dangling += len(hits)
            if args.max_findings and dangling >= args.max_findings:
                print(f"# stopped at --max-findings {args.max_findings}", file=sys.stderr)
                break

    print(f"\n# files_with_findings={files_with_issues} dangling_refs={dangling} "
          f"unverifiable_refs={unverifiable}")
    if dangling == 0:
        print("# no dangling references inside the tree")
        return 0
    return 1


# ---------------------------------------------------------------------------
# grep
# ---------------------------------------------------------------------------
def cmd_grep(args) -> int:
    roots = resolve_roots(args.tree)
    pattern = re.compile(args.pattern)
    hits = 0
    for root, path in iter_smali(roots):
        rel = os.path.relpath(path, args.tree)
        for lineno, line in enumerate(read_text(path).split("\n"), start=1):
            if pattern.search(line):
                print(f"{rel}:{lineno}: {line.strip()[:200]}")
                hits += 1
                if args.limit and hits >= args.limit:
                    print(f"# stopped at --limit {args.limit}", file=sys.stderr)
                    return 0
    print(f"# {hits} matching lines", file=sys.stderr)
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="smali-index.py",
        description="Static analysis over a decoded smali tree: census, .source recovery "
                    "statistics, dangling reference check, regex search.",
        epilog="Requires: Python 3.9+ standard library. Read-only.",
    )
    sub = parser.add_subparsers(dest="command", required=True)

    p = sub.add_parser("census", help="file/byte census per dex root and package")
    p.add_argument("tree", help="apktool project root or a single smali root")
    p.add_argument("--top", type=int, default=25)
    p.set_defaults(func=cmd_census)

    p = sub.add_parser("sources", help=".source directive recovery statistics")
    p.add_argument("tree")
    p.add_argument("--limit", type=int, default=10, help="duplicate groups to print")
    p.add_argument("--list-missing", action="store_true",
                   help="also list classes without a .source directive")
    p.set_defaults(func=cmd_sources)

    p = sub.add_parser("refcheck", help="find dangling method/field references")
    p.add_argument("tree")
    p.add_argument("--per-file", type=int, default=10, help="findings printed per file")
    p.add_argument("--max-findings", type=int, default=500)
    p.add_argument("--max-scan", type=int, default=0,
                   help="index at most N files (debugging aid)")
    p.set_defaults(func=cmd_refcheck)

    p = sub.add_parser("grep", help="regex search over smali lines")
    p.add_argument("tree")
    p.add_argument("--pattern", required=True)
    p.add_argument("--limit", type=int, default=0)
    p.set_defaults(func=cmd_grep)
    return parser


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    try:
        return args.func(args)
    except SystemExit:
        raise
    except OSError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
