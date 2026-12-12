#!/usr/bin/env python3
"""Assemble the readable semantic reference tree for the recovered symbols.

The frozen tree is 16,160 smali files; the jadx tree that makes it readable is a
generated artefact excluded from Git (`docs/decisions/0003`). Between the two sits
the thing a reader actually needs: for every symbol this project has named, the
Java source that symbol lives in, carrying the name, the module that claimed it,
the evidence and the confidence — on the same page.

This tool joins three existing artefacts and writes one directory:

  <local>/deobfuscated/<pkg>/<Name>.java   jadx output, class names recovered from
                                           the `.source` attribute
  data/mappings/class-name-map.json        obfuscated descriptor -> original name
  data/mappings/symbol-map.json            the semantic names and their status

For every class the symbol map touches, it copies the recovered Java and replaces
the header block with an English provenance header listing the class's mapped
members. Method and field names inside the body are **not** rewritten: rewriting
them needs an AST and a symbol resolver, and a textual pass over identifiers is
how a previous pass corrupted package paths (`data/mappings/deobfuscation-rules.md`
records that incident). The header states this, so nobody mistakes the body for
renamed code.

Subcommands:

  join    Write the annotated tree plus INDEX.json.
  index   Write only INDEX.json (fast; answers "which classes have semantics").
  verify  Re-assemble in memory and compare with the tree on disk; exits non-zero
          when the tree is stale or hand-edited.

Requires: Python 3.9+ (standard library only). Reads the local archive; writes
only to the output directory, which must never be inside the repository.

Usage:
    python reference-src.py index  <local>/deobfuscated -o <local>/reference-src
    python reference-src.py join   <local>/deobfuscated -o <local>/reference-src
    python reference-src.py verify <local>/deobfuscated -o <local>/reference-src
    python reference-src.py join   <local>/deobfuscated -o <local>/reference-src \
        --summary data/mappings/reference-src-summary.json

Exit codes: 0 success, 1 stale or inconsistent output, 2 bad input.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SCHEMA_VERSION = 1

HEADER_LINE = "=" * 74


def load_json(path: str):
    try:
        with open(path, "r", encoding="utf-8-sig") as handle:
            return json.load(handle)
    except OSError as exc:
        print("error: cannot read %s: %s" % (path, exc), file=sys.stderr)
        raise SystemExit(2)
    except json.JSONDecodeError as exc:
        print("error: %s is not valid JSON: %s" % (path, exc), file=sys.stderr)
        raise SystemExit(2)


def symbol_id(entry: dict) -> str:
    if entry.get("kind") == "class":
        return entry.get("id") or entry.get("owner") or ""
    if entry.get("kind") == "field":
        return "%s->%s:%s" % (entry["owner"], entry["name"], entry.get("type"))
    return "%s->%s%s" % (entry["owner"], entry["name"], entry.get("descriptor") or "")


def descriptor_to_relative(descriptor: str) -> str:
    """`Ldef/ath;` -> `def/ath.java`."""
    return descriptor[1:].rstrip(";") + ".java"


def split_descriptor(descriptor: str) -> tuple[str, str]:
    """`Ldef/a/b;` -> (`def/a`, `b`)."""
    body = descriptor[1:].rstrip(";")
    if "/" in body:
        package, simple = body.rsplit("/", 1)
        return package, simple
    return "", body


class SourceLocator:
    """Find the recovered Java file for a class descriptor."""

    def __init__(self, root: str, class_map: dict[str, dict]):
        self.root = root
        self.class_map = class_map
        self.cache: dict[str, str | None] = {}

    def locate(self, descriptor: str) -> str | None:
        if descriptor in self.cache:
            return self.cache[descriptor]
        found = None
        package, simple = split_descriptor(descriptor)
        candidates = []
        entry = self.class_map.get(descriptor)
        if entry and entry.get("original"):
            candidates.append(entry["original"])
        candidates.append(simple)
        for candidate in candidates:
            relative = (package + "/" if package else "") + candidate + ".java"
            path = os.path.join(self.root, relative.replace("/", os.sep))
            if os.path.isfile(path):
                found = path
                break
        self.cache[descriptor] = found
        return found


def strip_leading_block_comment(text: str) -> str:
    """Drop the generator's own leading comment block, if the file starts with one."""
    stripped = text.lstrip("\ufeff \t\r\n")
    if not stripped.startswith("/*"):
        return text
    end = stripped.find("*/")
    if end == -1:
        return text
    body = stripped[end + 2:]
    return body.lstrip("\r\n")


def build_header(descriptor: str, class_entry: dict | None,
                 members: list[dict], max_members: int) -> str:
    """The provenance block placed at the top of every emitted file."""
    recovered = (class_entry or {}).get("semantic_name") or "(not recovered)"
    recovery_source = (class_entry or {}).get("evidence") or []
    modules = sorted({member.get("module") for member in members if member.get("module")})
    lines = [
        "/* " + HEADER_LINE,
        " * Mimikko semantic reference - reading aid only",
        " * " + "-" * 71,
        " * NOT BUILDABLE. Generated by tools/analysis/reference-src.py; do not edit.",
        " * NOT REDISTRIBUTABLE. Derived from the vendor's compiled application and",
        " * kept outside the repository: docs/decisions/0003-generated-decompiled-",
        " * trees-stay-out-of-git.md.",
        " *",
        " * obfuscated class : %s" % descriptor,
        " * recovered name   : %s" % recovered,
    ]
    if class_entry:
        lines.append(" * status           : %s / confidence %s"
                     % (class_entry.get("status"), class_entry.get("confidence")))
        if recovery_source:
            lines.append(" * recovery source  : %s" % str(recovery_source[0])[:100])
    if modules:
        lines.append(" * claimed by       : %s" % ", ".join(modules))
    if members:
        lines += [" *", " * semantic members (data/mappings/symbol-map.json):"]
        for member in members[:max_members]:
            kind = member.get("kind")
            if kind == "field":
                name = "%s:%s" % (member.get("name"), member.get("type"))
            elif kind == "method":
                name = "%s%s" % (member.get("name"), member.get("descriptor") or "")
            else:
                name = "(class)"
            semantic = member.get("semantic_name") or "(kept obfuscated)"
            lines.append(" *   %-7s %-34s -> %s  [%s/%s]"
                         % (kind, name[:34], semantic[:38], member.get("status"),
                            member.get("confidence")))
        if len(members) > max_members:
            lines.append(" *   ... and %d more" % (len(members) - max_members))
    lines += [
        " *",
        " * Member names inside the body are NOT rewritten: that needs an AST and a",
        " * symbol resolver, and a textual rename would repeat the incident recorded",
        " * in data/mappings/deobfuscation-rules.md.",
        " *",
        " * The body still carries the vendor's own compiled constants, including its",
        " * embedded key literals. Never quote one into a repository file without the",
        " * redaction in docs/development/sensitive-data-policy.md.",
        " * " + HEADER_LINE + " */",
        "",
    ]
    return "\n".join(lines)


def collect(repo: str) -> tuple[dict[str, dict], dict[str, list[dict]]]:
    """Return (class-level semantic entries, members grouped by owner)."""
    class_map = load_json(os.path.join(repo, "data/mappings/class-name-map.json"))
    by_descriptor = {entry["descriptor"]: entry
                     for entry in class_map.get("entries") or []
                     if entry.get("descriptor")}
    symbol_map = load_json(os.path.join(repo, "data/mappings/symbol-map.json"))
    classes: dict[str, dict] = {}
    members: dict[str, list[dict]] = {}
    for entry in symbol_map.get("symbols") or []:
        owner = entry.get("owner") or entry.get("id")
        if entry.get("kind") == "class":
            classes[owner] = entry
        else:
            members.setdefault(owner, []).append(entry)
    for values in members.values():
        values.sort(key=lambda item: (item.get("kind"), item.get("name") or ""))
    return by_descriptor, classes, members


def plan(repo: str, root: str) -> tuple[list[dict], dict]:
    """Work out which classes to emit, without writing anything."""
    by_descriptor, classes, members = collect(repo)
    locator = SourceLocator(root, by_descriptor)
    touched = sorted(set(classes) | set(members))
    entries = []
    missing = []
    for descriptor in touched:
        source = locator.locate(descriptor)
        class_entry = classes.get(descriptor)
        member_entries = members.get(descriptor, [])
        if source is None:
            missing.append(descriptor)
            continue
        relative = os.path.relpath(source, root).replace(os.sep, "/")
        entries.append({
            "descriptor": descriptor,
            "source": relative,
            "output": relative,
            "recovered": (by_descriptor.get(descriptor) or {}).get("original"),
            "class_symbol": class_entry,
            "members": member_entries,
        })
    counts = {
        "classes_with_symbols": len(touched),
        "resolved": len(entries),
        "missing_source": len(missing),
        "with_class_symbol": sum(1 for item in entries if item["class_symbol"]),
        "member_symbols": sum(len(item["members"]) for item in entries),
    }
    return entries, {"counts": counts, "missing": missing}


JADX_BANNER_RE = re.compile(r"/\* loaded from:[^*]*\*/")
WINDOWS_PATH_RE = re.compile(r"[A-Za-z]:[\\/][^\s*\"'<>|]*")


def sanitize(body: str) -> str:
    """Remove machine paths from the reference view.

    jadx stamps a `/* loaded from: ... */` banner naming the deodexed container by
    its absolute path on the machine that ran it. That path is personal, useless to
    a reader, and copying one line of an excerpt into a document would break the
    repository's own path rule. The reference view is a reading aid, so the path is
    dropped rather than preserved verbatim.
    """
    body = JADX_BANNER_RE.sub("/* loaded from: source path omitted */", body)
    return WINDOWS_PATH_RE.sub("<path omitted>", body)


def render(entry: dict, max_members: int) -> str:
    with open(entry["source_abs"], "r", encoding="utf-8", errors="replace") as handle:
        original = handle.read()
    body = sanitize(strip_leading_block_comment(original))
    header = build_header(entry["descriptor"], entry.get("class_symbol"),
                          entry["members"], max_members)
    return header + body


def cmd_join(args) -> int:
    if not os.path.isdir(args.tree):
        print("error: no recovered Java tree at %s" % args.tree, file=sys.stderr)
        return 2
    if os.path.abspath(args.out).startswith(os.path.abspath(REPO_ROOT) + os.sep):
        print("error: the reference tree must live outside the repository", file=sys.stderr)
        return 2
    entries, meta = plan(args.repo, args.tree)
    written = 0
    failed: list[str] = []
    for entry in entries:
        entry["source_abs"] = os.path.join(args.tree, entry["source"].replace("/", os.sep))
        try:
            text = render(entry, args.max_members)
        except OSError as exc:
            failed.append("%s: %s" % (entry["descriptor"], exc))
            continue
        target = os.path.join(args.out, entry["output"].replace("/", os.sep))
        parent = os.path.dirname(target)
        if parent and not os.path.isdir(parent):
            os.makedirs(parent, exist_ok=True)
        with open(target, "w", encoding="utf-8", newline="\n") as handle:
            handle.write(text)
        written += 1

    index = {
        "schema_version": SCHEMA_VERSION,
        "generated": args.generated,
        "generator": "tools/analysis/reference-src.py join",
        "tree": os.path.basename(os.path.normpath(args.tree)),
        "counts": dict(meta["counts"], files_written=written, render_failures=len(failed)),
        "entries": [{key: entry[key] for key in
                     ("descriptor", "source", "output", "recovered")} | {
                        "modules": sorted({m.get("module") for m in entry["members"]
                                           if m.get("module")}),
                        "member_symbols": len(entry["members"])}
                    for entry in entries],
    }
    os.makedirs(args.out, exist_ok=True)
    with open(os.path.join(args.out, "INDEX.json"), "w", encoding="utf-8",
              newline="\n") as handle:
        json.dump(index, handle, indent=2, sort_keys=True)
        handle.write("\n")
    if args.summary:
        summary = {key: index[key] for key in
                   ("schema_version", "generated", "generator", "tree", "counts")}
        summary["missing_classes"] = meta["missing"][:20]
        with open(args.summary, "w", encoding="utf-8", newline="\n") as handle:
            json.dump(summary, handle, indent=2, sort_keys=True)
            handle.write("\n")
    print(json.dumps(index["counts"], indent=2, sort_keys=True))
    for problem in failed[:10]:
        print("  render failure: " + problem, file=sys.stderr)
    return 0 if not failed else 1


def cmd_index(args) -> int:
    if not os.path.isdir(args.tree):
        print("error: no recovered Java tree at %s" % args.tree, file=sys.stderr)
        return 2
    entries, meta = plan(args.repo, args.tree)
    payload = {"counts": meta["counts"], "missing": meta["missing"][:50]}
    print(json.dumps(payload, indent=2, sort_keys=True))
    return 0


def cmd_verify(args) -> int:
    if not os.path.isdir(args.tree) or not os.path.isdir(args.out):
        print("error: need both the recovered tree and an existing reference tree",
              file=sys.stderr)
        return 2
    entries, meta = plan(args.repo, args.tree)
    stale = []
    missing = []
    for entry in entries:
        entry["source_abs"] = os.path.join(args.tree, entry["source"].replace("/", os.sep))
        target = os.path.join(args.out, entry["output"].replace("/", os.sep))
        if not os.path.isfile(target):
            missing.append(entry["output"])
            continue
        with open(target, "r", encoding="utf-8", errors="replace") as handle:
            on_disk = handle.read()
        if on_disk != render(entry, args.max_members):
            stale.append(entry["output"])
    print("entries=%d missing=%d stale=%d"
          % (len(entries), len(missing), len(stale)))
    for item in (missing + stale)[:20]:
        print("  " + item)
    return 0 if not (missing or stale) else 1


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="reference-src.py",
        description="Assemble the annotated semantic reference tree.")
    sub = parser.add_subparsers(dest="command", required=True)

    def add_common(sp):
        sp.add_argument("tree", help="recovered Java tree (jadx + .source renaming)")
        sp.add_argument("-o", "--out", required=True,
                        help="output directory, outside the repository")
        sp.add_argument("--repo", default=REPO_ROOT, help="repository root")
        sp.add_argument("--max-members", type=int, default=40,
                        help="member rows listed in a file header")
        sp.add_argument("--generated", default="1970-01-01")

    sp = sub.add_parser("join", help="write the annotated tree and INDEX.json")
    add_common(sp)
    sp.add_argument("--summary", default=None,
                    help="also write a small counts-only summary here")
    sp.set_defaults(func=cmd_join)

    sp = sub.add_parser("index", help="report the plan without writing files")
    add_common(sp)
    sp.set_defaults(func=cmd_index)

    sp = sub.add_parser("verify", help="check the tree on disk against a fresh render")
    add_common(sp)
    sp.set_defaults(func=cmd_verify)
    return parser


def main(argv=None) -> int:
    args = build_parser().parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())
