#!/usr/bin/env python3
"""Structural queries over the DEX files of an APK (classes, methods, bytecode, strings).

This is the single entry point that replaced the ~40 one-shot `dump_*.py`,
`list_*.py`, `scan_*.py` and `probe_dex.py` scripts used while reverse
engineering this app. Every one of them hardcoded an APK path and one fixed
question; this tool parameterises the question instead.

If androguard is not available, use `tools/analysis/apk-inspect.py strings`
for plain string searching (no third-party dependency).

Requires:
    Python 3.9+
    androguard  (pip install androguard)  -- only for the structural subcommands
    loguru     (pulled in by androguard)

Usage:
    python dex-query.py classes     app.apk --pattern "servant/function"
    python dex-query.py methods     app.apk --class "Lcom/mimikko/servant/beans/"; 
    python dex-query.py methods     app.apk --pattern "^(isVip|getVipInfo)$" --class-pattern "def/"
    python dex-query.py dump        app.apk --class Ldef/bma; --method isVip --code
    python dex-query.py strings     app.apk --pattern "mimikko\\.cn" --limit 50
    python dex-query.py endpoints   app.apk --limit 200

Exit codes: 0 success (including "no match"), 1 runtime/dependency failure,
2 unusable input.
"""

from __future__ import annotations

import argparse
import re
import sys
import zipfile

DEX_NAME_RE = re.compile(r"^classes\d*\.dex$")


def require_androguard():
    try:
        from loguru import logger
        logger.remove()
        logger.disable("androguard")
        from androguard.core.dex import DEX  # noqa: F401
        return DEX
    except ImportError as exc:
        print(
            "error: androguard is required for this subcommand "
            f"({exc}).\n"
            "       install it with: python -m pip install androguard\n"
            "       or use: python apk-inspect.py strings <apk> --pattern ...",
            file=sys.stderr,
        )
        raise SystemExit(1)


def load_dexes(apk_path: str):
    """Return [(dex_name, DEX)] for every classes*.dex in the container."""
    DEX = require_androguard()
    try:
        zf = zipfile.ZipFile(apk_path)
    except FileNotFoundError:
        raise SystemExit(f"error: no such file: {apk_path}")
    except (zipfile.BadZipFile, OSError) as exc:
        raise SystemExit(f"error: cannot open {apk_path}: {exc}")
    out = []
    with zf:
        names = sorted(n for n in zf.namelist() if DEX_NAME_RE.match(n))
        if not names:
            raise SystemExit(f"error: no classes*.dex entries in {apk_path}")
        for name in names:
            out.append((name, DEX(zf.read(name))))
    return out


# ---------------------------------------------------------------------------
# subcommands
# ---------------------------------------------------------------------------
def cmd_classes(args) -> int:
    pattern = re.compile(args.pattern) if args.pattern else None
    prefix = args.package.replace(".", "/") if args.package else None
    hits = 0
    for dex_name, dex in load_dexes(args.apk):
        for cls in dex.get_classes():
            name = cls.get_name()
            if prefix and prefix not in name:
                continue
            if pattern and not pattern.search(name):
                continue
            print(f"[{dex_name}] {name}")
            hits += 1
            if args.limit and hits >= args.limit:
                print(f"# stopped at --limit {args.limit}", file=sys.stderr)
                return 0
    print(f"# {hits} classes", file=sys.stderr)
    return 0


def cmd_methods(args) -> int:
    pattern = re.compile(args.pattern) if args.pattern else None
    cls_pattern = re.compile(args.class_pattern) if args.class_pattern else None
    targets = {c.strip() for c in (args.class_ or [])}
    hits = 0
    for dex_name, dex in load_dexes(args.apk):
        for cls in dex.get_classes():
            cname = cls.get_name()
            if cls_pattern and not cls_pattern.search(cname):
                continue
            if targets and cname not in targets:
                continue
            for method in cls.get_methods():
                mname = method.get_name()
                if pattern and not pattern.search(mname):
                    continue
                print(f"[{dex_name}] {cname} -> {mname}{method.get_descriptor()}")
                hits += 1
                if args.limit and hits >= args.limit:
                    print(f"# stopped at --limit {args.limit}", file=sys.stderr)
                    return 0
    print(f"# {hits} methods", file=sys.stderr)
    return 0


def _find_class(dexes, cname: str):
    for dex_name, dex in dexes:
        cls = dex.get_class(cname)
        if cls:
            return dex_name, dex, cls
    return None, None, None


def cmd_dump(args) -> int:
    dexes = load_dexes(args.apk)
    cname = args.class_
    if not cname.startswith("L"):
        cname = "L" + cname.replace(".", "/") + ";"
    dex_name, _dex, cls = _find_class(dexes, cname)
    if not cls:
        print(f"error: class not found in any dex: {cname}", file=sys.stderr)
        return 1

    print(f"# {cname}  (from {dex_name})")
    print("\n## fields")
    for field in cls.get_fields():
        print(f"  {field.get_name()} : {field.get_descriptor()}")

    print("\n## methods")
    methods = list(cls.get_methods())
    for method in methods:
        print(f"  {method.get_name()}{method.get_descriptor()}")

    if not args.code:
        print(f"\n# {len(methods)} methods (use --code to disassemble)", file=sys.stderr)
        return 0

    wanted = set(args.method or [])
    shown = 0
    for method in methods:
        mname = method.get_name()
        if wanted and mname not in wanted:
            continue
        code = method.get_code()
        print(f"\n## bytecode {mname}{method.get_descriptor()}")
        if not code:
            print("  (no code body)")
            continue
        try:
            for ins in code.get_bc().get_instructions():
                print(f"  {ins.get_name()} {ins.get_output()}")
        except Exception as exc:  # androguard raises assorted errors on odd opcodes
            print(f"  (disassembly failed: {exc})")
        shown += 1
    print(f"\n# disassembled {shown} method(s)", file=sys.stderr)
    return 0


def cmd_strings(args) -> int:
    pattern = re.compile(args.pattern)
    seen: set[str] = set()
    hits = 0
    for dex_name, dex in load_dexes(args.apk):
        for value in dex.get_strings():
            if not value or value in seen or not pattern.search(value):
                continue
            seen.add(value)
            print(f"{dex_name}\t{value}")
            hits += 1
            if args.limit and hits >= args.limit:
                print(f"# stopped at --limit {args.limit}", file=sys.stderr)
                return 0
    print(f"# {hits} distinct strings", file=sys.stderr)
    return 0


ENDPOINT_PATTERNS = (
    re.compile(r"^/(?:client|api|apiclient|user|servant|clothes|commodity|download|"
               r"love|skin|stage|character|exchange|vip|wallpaper|note)[A-Za-z0-9_/\-]*$"),
    re.compile(r"^https?://[A-Za-z0-9.\-]+/[A-Za-z0-9_/\-.]*$"),
)


def cmd_endpoints(args) -> int:
    """List retrofit-shaped route literals and base URLs found in the DEX pools."""
    extra = re.compile(args.pattern) if args.pattern else None
    seen: set[str] = set()
    for dex_name, dex in load_dexes(args.apk):
        for value in dex.get_strings():
            if not value or value in seen:
                continue
            if not any(p.match(value) for p in ENDPOINT_PATTERNS):
                continue
            if extra and not extra.search(value):
                continue
            seen.add(value)
            print(f"{dex_name}\t{value}")
            if args.limit and len(seen) >= args.limit:
                print(f"# stopped at --limit {args.limit}", file=sys.stderr)
                return 0
    print(f"# {len(seen)} route/base-url literals", file=sys.stderr)
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="dex-query.py",
        description="Query classes, methods, bytecode, strings and route literals "
                    "inside the DEX files of an APK.",
        epilog="Requires: python 3.9+, androguard. Read-only: never modifies the APK.",
    )
    sub = parser.add_subparsers(dest="command", required=True)

    p = sub.add_parser("classes", help="list class descriptors matching a regex")
    p.add_argument("apk")
    p.add_argument("--pattern", help="regex matched against the full L...; descriptor")
    p.add_argument("--package", help="only classes whose descriptor contains this package")
    p.add_argument("--limit", type=int, default=0)
    p.set_defaults(func=cmd_classes)

    p = sub.add_parser("methods", help="list methods matching a regex")
    p.add_argument("apk")
    p.add_argument("--pattern", help="regex matched against the method name")
    p.add_argument("--class-pattern", help="regex matched against the class descriptor")
    p.add_argument("--class", dest="class_", action="append",
                   help="exact class descriptor (repeatable)")
    p.add_argument("--limit", type=int, default=0)
    p.set_defaults(func=cmd_methods)

    p = sub.add_parser("dump", help="dump one class, optionally with bytecode")
    p.add_argument("apk")
    p.add_argument("--class", dest="class_", required=True,
                   help="descriptor (Lcom/foo/Bar;) or dotted name (com.foo.Bar)")
    p.add_argument("--method", action="append", help="only these method names")
    p.add_argument("--code", action="store_true", help="disassemble bytecode")
    p.set_defaults(func=cmd_dump)

    p = sub.add_parser("strings", help="search the DEX string pools")
    p.add_argument("apk")
    p.add_argument("--pattern", required=True)
    p.add_argument("--limit", type=int, default=0)
    p.set_defaults(func=cmd_strings)

    p = sub.add_parser("endpoints", help="list retrofit-shaped route and base-url literals")
    p.add_argument("apk")
    p.add_argument("--pattern", help="extra regex filter")
    p.add_argument("--limit", type=int, default=0)
    p.set_defaults(func=cmd_endpoints)
    return parser


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    try:
        return args.func(args)
    except SystemExit:
        raise
    except Exception as exc:  # noqa: BLE001 - report, never traceback at the user
        print(f"error: {type(exc).__name__}: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
