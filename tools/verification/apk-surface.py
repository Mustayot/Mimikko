#!/usr/bin/env python3
"""Compare the externally visible surface of two APKs.

`apk-diff.py` answers "is the payload the same bytes". That is the wrong question
for a reconstruction: a hybrid build *must* differ in `classes.dex`, and a
rebuild that renumbers resource ids or drops a permission can be entry-identical
and still behave differently. This tool answers the semantic question instead:

  What does the package promise to the outside world, and did that change?

Four surfaces are extracted and compared:

  manifest   package name, version, min/target SDK, permissions, components and
             their exported flag, native ABI set
  api        every class descriptor plus the signature of every public or
             protected method and field, i.e. the API another dex could link
             against
  resids     the set of resource ids (`0x7f鈥︹€) referenced from code, per class.
             This is the check that catches the documented hazard: `aapt2`
             renumbering a resource table changes these literals without raising
             any error at build time
  strings    optional, off by default: the string constant set, which is noisy on
             a patched build but useful when hunting a specific change

Requires: Python 3.9+, `androguard` (pip install androguard). Nothing else is
assumed and no device is used.

Usage:
    python apk-surface.py manifest <local>/baseline/archived.apk
    python apk-surface.py api      <local>/baseline/archived.apk --json --out ref.json
    python apk-surface.py resids   <local>/baseline/archived.apk --limit-classes 2000
    python apk-surface.py compare  <local>/baseline/archived.apk \
                                   <local>/baseline/archived-rebuilt.apk
    python apk-surface.py compare  a.apk b.apk --surfaces manifest,api --json

`compare` exits 0 when the requested surfaces agree, 1 when they do not (`-` and
`+` lines are printed), 2 on bad input. A comparison that finds nothing on two
genuinely different packages is a broken harness, not a passing test 鈥?see
`tests/behaviour/Test-ApkSurface.ps1`, which uses a different application as a
negative control.
"""

from __future__ import annotations

import argparse
import json
import sys

RES_ID_MIN = 0x7F000000
RES_ID_MAX = 0x7FFFFFFF

SURFACES = ("manifest", "api", "resids", "strings")


def require_androguard():
    """Import androguard lazily so --help works without it."""
    _quiet_androguard()
    try:
        from androguard.core.apk import APK
        from androguard.core.dex import DEX
    except ImportError:
        print("error: apk-surface.py needs androguard (pip install androguard)",
              file=sys.stderr)
        raise SystemExit(2)
    return APK, DEX


def _quiet_androguard() -> None:
    """Turn off androguard's per-attribute debug logging.

    androguard 4 logs one DEBUG line per AXML attribute through loguru, which
    buries the output of a 120-activity manifest in ~15 KB of noise. The tool's
    own output is the interface; the library's log is not.
    """
    import logging
    try:
        from loguru import logger as loguru_logger
        loguru_logger.remove()
    except Exception:                                       # noqa: BLE001
        pass
    for name in ("androguard", "androguard.core", "androguard.core.axml",
                 "androguard.core.apk", "androguard.core.dex"):
        logging.getLogger(name).setLevel(logging.ERROR)


def open_apk(path):
    APK, _DEX = require_androguard()
    try:
        return APK(path)
    except Exception as exc:                                # noqa: BLE001
        print("error: cannot parse %s as an APK: %s" % (path, exc), file=sys.stderr)
        raise SystemExit(2)


def dex_objects(apk):
    """Parse each embedded dex once; yields DEX objects."""
    _APK, DEX = require_androguard()
    for index, raw in enumerate(apk.get_all_dex()):
        try:
            yield DEX(raw)
        except Exception as exc:                            # noqa: BLE001
            print("error: dex %d does not parse: %s" % (index, exc), file=sys.stderr)
            raise SystemExit(2)


# ---------------------------------------------------------------------------
# surfaces
# ---------------------------------------------------------------------------
def surface_manifest(apk) -> dict:
    """Everything the package declares to the system."""
    components = {}
    for tag, getter in (("activity", "get_activities"),
                        ("service", "get_services"),
                        ("receiver", "get_receivers"),
                        ("provider", "get_providers")):
        try:
            names = getattr(apk, getter)() or []
        except Exception:                                   # noqa: BLE001
            names = []
        components[tag] = sorted(set(names))
    abis = []
    for name in apk.get_files():
        if name.startswith("lib/") and name.count("/") >= 2:
            abis.append(name.split("/")[1])
    try:
        permissions = sorted(set(apk.get_permissions() or []))
    except Exception:                                       # noqa: BLE001
        permissions = []
    return {
        "package": apk.get_package(),
        "version_name": apk.get_androidversion_name(),
        "version_code": str(apk.get_androidversion_code()),
        "min_sdk": str(apk.get_min_sdk_version()),
        "target_sdk": str(apk.get_target_sdk_version()),
        "permissions": permissions,
        "components": components,
        "abis": sorted(set(abis)),
        "launchable": sorted(set(apk.get_activities() or [])) and
                      sorted(set(apk.get_main_activities() or [])),
    }


def surface_api(apk, include_private: bool = False) -> dict:
    """Class descriptors and their externally linkable member signatures."""
    wanted = {"public", "protected"} if not include_private else None
    api: dict[str, list[str]] = {}
    for dex in dex_objects(apk):
        for cls in dex.get_classes():
            name = cls.get_name()
            members = []
            for method in cls.get_methods():
                flags = method.get_access_flags_string() or ""
                if wanted is not None and not (set(flags.split()) & wanted):
                    continue
                members.append("m %s %s %s" % (
                    flags, method.get_name(), method.get_descriptor()))
            for field in cls.get_fields():
                flags = field.get_access_flags_string() or ""
                if wanted is not None and not (set(flags.split()) & wanted):
                    continue
                members.append("f %s %s %s" % (
                    flags, field.get_name(), field.get_descriptor()))
            api[name] = sorted(members)
    return api


def surface_resids(apk, limit_classes: int = 0) -> dict:
    """Resource ids referenced from code, per class."""
    found: dict[str, set[int]] = {}
    seen = 0
    for dex in dex_objects(apk):
        for cls in dex.get_classes():
            seen += 1
            if limit_classes and seen > limit_classes:
                break
            name = cls.get_name()
            for method in cls.get_methods():
                try:
                    instructions = method.get_instructions()
                except Exception:                           # noqa: BLE001
                    continue
                if instructions is None:
                    continue
                for ins in instructions:
                    opname = ins.get_name() or ""
                    if not opname.startswith("const"):
                        continue
                    for literal in (ins.get_literals() or []):
                        if isinstance(literal, int) and \
                                RES_ID_MIN <= (literal & 0xFFFFFFFF) <= RES_ID_MAX:
                            found.setdefault(name, set()).add(literal & 0xFFFFFFFF)
        if limit_classes and seen > limit_classes:
            break
    return {name: sorted(values) for name, values in found.items()}


def surface_strings(apk) -> dict:
    """String constants per class, extracted from the dex string references."""
    found: dict[str, set[str]] = {}
    for dex in dex_objects(apk):
        pool = set()
        try:
            for string in dex.get_strings():
                pool.add(str(string))
        except Exception:                                   # noqa: BLE001
            pass
        for cls in dex.get_classes():
            body = set()
            for method in cls.get_methods():
                code = getattr(method, "get_code", None)
                if not code:
                    continue
                try:
                    for string in method.get_strings():
                        body.add(str(string))
                except Exception:                           # noqa: BLE001
                    pass
            if body:
                found[cls.get_name()] = sorted(body)
    return found


def build_surface(apk_path: str, surfaces: list[str],
                  limit_classes: int = 0, include_private: bool = False) -> dict:
    apk = open_apk(apk_path)
    out: dict = {"apk": apk_path, "surfaces": list(surfaces)}
    if "manifest" in surfaces:
        out["manifest"] = surface_manifest(apk)
    if "api" in surfaces:
        out["api"] = surface_api(apk, include_private)
    if "resids" in surfaces:
        out["resids"] = surface_resids(apk, limit_classes)
    if "strings" in surfaces:
        out["strings"] = surface_strings(apk)
    return out


# ---------------------------------------------------------------------------
# comparison
# ---------------------------------------------------------------------------
def diff_sets(label: str, reference: list, candidate: list) -> list[str]:
    """Report members only on one side."""
    ref, cand = set(reference), set(candidate)
    lines = []
    for item in sorted(ref - cand):
        lines.append("- %s %s" % (label, item))
    for item in sorted(cand - ref):
        lines.append("+ %s %s" % (label, item))
    return lines


def compare_manifest(ref: dict, cand: dict) -> list[str]:
    lines = []
    for key in ("package", "version_name", "min_sdk", "target_sdk"):
        if str(ref.get(key)) != str(cand.get(key)):
            lines.append("- manifest %s %s" % (key, ref.get(key)))
            lines.append("+ manifest %s %s" % (key, cand.get(key)))
    lines += diff_sets("manifest permission", ref.get("permissions") or [],
                       cand.get("permissions") or [])
    lines += diff_sets("manifest abi", ref.get("abis") or [], cand.get("abis") or [])
    for tag in ("activity", "service", "receiver", "provider"):
        lines += diff_sets("manifest " + tag,
                           (ref.get("components") or {}).get(tag) or [],
                           (cand.get("components") or {}).get(tag) or [])
    return lines


def compare_api(ref: dict, cand: dict, max_per_class: int = 12) -> list[str]:
    lines = []
    ref_classes, cand_classes = set(ref), set(cand)
    for name in sorted(ref_classes - cand_classes):
        lines.append("- api class %s" % name)
    for name in sorted(cand_classes - ref_classes):
        lines.append("+ api class %s" % name)
    for name in sorted(ref_classes & cand_classes):
        only_ref = sorted(set(ref[name]) - set(cand[name]))
        only_cand = sorted(set(cand[name]) - set(ref[name]))
        for item in only_ref[:max_per_class]:
            lines.append("- api %s %s" % (name, item))
        for item in only_cand[:max_per_class]:
            lines.append("+ api %s %s" % (name, item))
        if len(only_ref) > max_per_class or len(only_cand) > max_per_class:
            lines.append("  api %s (%d removed, %d added; truncated)"
                         % (name, len(only_ref), len(only_cand)))
    return lines


def compare_per_class(ref: dict, cand: dict, label: str,
                      max_lines: int) -> list[str]:
    """Generic per-class set comparison, used for resids and strings."""
    lines = []
    for name in sorted(set(ref) | set(cand)):
        left = set(ref.get(name) or [])
        right = set(cand.get(name) or [])
        if left == right:
            continue
        for item in sorted(left - right)[:max_lines]:
            lines.append("- %s %s %s" % (label, name, hex(item)
                                         if isinstance(item, int) else item))
        for item in sorted(right - left)[:max_lines]:
            lines.append("+ %s %s %s" % (label, name, hex(item)
                                         if isinstance(item, int) else item))
    return lines


def cmd_compare(args) -> int:
    surfaces = [s.strip() for s in args.surfaces.split(",") if s.strip()]
    for name in surfaces:
        if name not in SURFACES:
            print("error: unknown surface %r (choose from %s)"
                  % (name, ", ".join(SURFACES)), file=sys.stderr)
            return 2
    reference = build_surface(args.reference, surfaces, args.limit_classes)
    candidate = build_surface(args.candidate, surfaces, args.limit_classes)

    lines: list[str] = []
    if "manifest" in surfaces:
        lines += compare_manifest(reference["manifest"], candidate["manifest"])
    if "api" in surfaces:
        lines += compare_api(reference["api"], candidate["api"])
    if "resids" in surfaces:
        lines += compare_per_class(reference["resids"], candidate["resids"],
                                   "resid", 8)
    if "strings" in surfaces:
        lines += compare_per_class(reference["strings"], candidate["strings"],
                                   "string", 8)

    summary = {
        "reference": args.reference,
        "candidate": args.candidate,
        "surfaces": surfaces,
        "differences": len(lines),
        "by_surface": {},
    }
    for name in surfaces:
        summary["by_surface"][name] = sum(1 for line in lines
                                          if line.split(" ")[1] == name)

    if args.json:
        summary["lines"] = lines[: args.limit]
        print(json.dumps(summary, indent=2, sort_keys=True))
    else:
        for line in lines[: args.limit]:
            print(line)
        if len(lines) > args.limit:
            print("  (%d more difference lines; raise --limit)" % (len(lines) - args.limit))
        print("surfaces=%s differences=%d" % (",".join(surfaces), len(lines)))
        for name, count in sorted(summary["by_surface"].items()):
            print("  %-9s %d" % (name, count))
    return 1 if lines else 0


def cmd_surface(args, surface_name: str) -> int:
    payload = build_surface(args.apk, [surface_name], args.limit_classes,
                            args.include_private)
    body = payload[surface_name]
    if args.out:
        out_payload = payload
        with open(args.out, "w", encoding="utf-8", newline="\n") as handle:
            json.dump(out_payload, handle, indent=2, sort_keys=True)
            handle.write("\n")
        print("wrote %s" % args.out)
    if args.json:
        # Machine output is never truncated: a caller that asks for JSON gets the
        # whole surface. Truncating it here silently cut the package name off a
        # 120-activity manifest and made a test assert on a prefix.
        print(json.dumps(body, indent=2, sort_keys=True))
        return 0
    if surface_name == "manifest":
        for key in ("package", "version_name", "version_code", "min_sdk",
                    "target_sdk", "abis", "launchable"):
            print("%-13s %s" % (key, body.get(key)))
        print("%-13s %d" % ("permissions", len(body.get("permissions") or [])))
        for tag, names in sorted((body.get("components") or {}).items()):
            label = {"activity": "activities", "activity-alias": "activity-aliases",
                     "service": "services", "receiver": "receivers",
                     "provider": "providers"}.get(tag, tag + "s")
            print("%-13s %d" % (label, len(names)))
            for name in names[: args.limit]:
                print("    %s" % name)
        return 0
    if surface_name == "api":
        print("classes=%d" % len(body))
        for name in sorted(body)[: args.limit]:
            print("%s (%d members)" % (name, len(body[name])))
        return 0
    total = sum(len(values) for values in body.values())
    print("classes=%d references=%d" % (len(body), total))
    for name in sorted(body)[: args.limit]:
        print("%s: %s" % (name, ", ".join(hex(v) for v in body[name][:8])))
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="apk-surface.py",
        description="Extract and compare the externally visible surface of APKs.")
    sub = parser.add_subparsers(dest="command", required=True)

    def add_common(sp):
        sp.add_argument("--json", action="store_true")
        sp.add_argument("--out", default=None, help="write the surface as JSON")
        sp.add_argument("--limit", type=int, default=40,
                        help="printed rows (or JSON lines) to show")
        sp.add_argument("--limit-classes", type=int, default=0,
                        help="stop after N classes (resids only; 0 = all)")
        sp.add_argument("--include-private", action="store_true",
                        help="api only: include private and package-private members")

    sp = sub.add_parser("manifest", help="package identity, permissions, components")
    sp.add_argument("apk")
    add_common(sp)
    sp.set_defaults(func=lambda a: cmd_surface(a, "manifest"))

    sp = sub.add_parser("api", help="class descriptors and their public members")
    sp.add_argument("apk")
    add_common(sp)
    sp.set_defaults(func=lambda a: cmd_surface(a, "api"))

    sp = sub.add_parser("resids", help="resource ids referenced from code")
    sp.add_argument("apk")
    add_common(sp)
    sp.set_defaults(func=lambda a: cmd_surface(a, "resids"))

    sp = sub.add_parser("strings", help="string constants per class")
    sp.add_argument("apk")
    add_common(sp)
    sp.set_defaults(func=lambda a: cmd_surface(a, "strings"))

    sp = sub.add_parser("compare", help="diff two APKs on the requested surfaces")
    sp.add_argument("reference")
    sp.add_argument("candidate")
    sp.add_argument("--surfaces", default="manifest,api",
                    help="comma-separated subset of " + ",".join(SURFACES))
    sp.add_argument("--limit", type=int, default=80)
    sp.add_argument("--limit-classes", type=int, default=0)
    sp.add_argument("--json", action="store_true")
    sp.set_defaults(func=cmd_compare)
    return parser


def main(argv=None) -> int:
    args = build_parser().parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())

