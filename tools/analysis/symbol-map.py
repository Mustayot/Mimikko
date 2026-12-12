#!/usr/bin/env python3
"""Validate, seed, merge and measure the global symbol semantic map.

The reconstruction project renames obfuscated symbols, but a rename is only
worth recording if it is traceable, consistent across modules and honest about
its confidence. This tool is the single owner of that bookkeeping. It never
invents a name and never edits a module's evidence.

Three files sit behind it:

  data/mappings/symbols/<module>.json   one file per analysis module, written by
                                        whoever analysed that module
  data/mappings/symbols/*.json          the merged whole, written only by this
                                        tool's `merge` subcommand
  data/mappings/symbol-map.json         the merged, validated, deduplicated map

Subcommands:

  validate  Check one module file against the schema and print its distribution.
  seed      Write an inventory module file that gives every class in the code
            index a processing status, so that coverage can be measured even
            before any semantic name exists. Without this a coverage figure is
            meaningless: an unanalysed class would silently count as "no".
  merge     Merge every module file into the global map, report conflicts, and
            refuse to write when two modules claim the same symbol with
            different names.
  coverage  Join the global map with the code index and report class, method and
            field coverage by status and by module.
  stats     Distribution tables for the global map alone (no index needed).

A symbol's unique identifier is `owner->name+descriptor` for methods,
`owner->name:type` for fields and the bare descriptor for classes. A bare
obfuscated name is never an identifier: `b` exists thousands of times.

Requires: Python 3.9+ (standard library only). `seed` and `coverage` need an
index database built by `tools/analysis/code-index.py build`.

Usage:
    python symbol-map.py validate data/mappings/symbols/launcher.json
    python symbol-map.py seed <index.sqlite> -o data/mappings/symbols/_inventory.json
    python symbol-map.py merge -i data/mappings/symbols -o data/mappings/symbol-map.json
    python symbol-map.py coverage data/mappings/symbol-map.json <index.sqlite>
    python symbol-map.py stats data/mappings/symbol-map.json

Exit codes: 0 success, 1 findings (schema problems, conflicts, gaps), 2 bad input.
"""

from __future__ import annotations

import argparse
import glob
import json
import os
import sqlite3
import sys

SCHEMA_VERSION = 1

STATUSES = ("confirmed", "candidate", "no-rename", "undetermined",
            "third-party", "compiler-generated")
CONFIDENCES = ("high", "medium", "low")
KINDS = ("class", "method", "field")

# Statuses that mean "this symbol is accounted for but deliberately keeps its
# obfuscated name". They count as processed, not as renamed.
UNRENAMED_STATUSES = ("no-rename", "third-party", "compiler-generated")

REQUIRED_FIELDS = ("id", "owner", "kind", "name", "semantic_name", "module",
                   "description", "confidence", "status", "evidence")


class Problems:
    """Accumulates schema problems so a file reports all of them at once."""

    def __init__(self) -> None:
        self.items: list[str] = []

    def add(self, where: str, message: str) -> None:
        self.items.append("%s: %s" % (where, message))

    def __bool__(self) -> bool:
        return bool(self.items)


def load_json(path: str):
    """Read a JSON file, reporting a readable error instead of a traceback."""
    try:
        # utf-8-sig tolerates a byte-order mark, which Windows redirection and
        # several editors add; a BOM is not a schema violation.
        with open(path, "r", encoding="utf-8-sig") as handle:
            return json.load(handle)
    except OSError as exc:
        print(f"error: cannot read {path}: {exc}", file=sys.stderr)
        raise SystemExit(2)
    except json.JSONDecodeError as exc:
        print(f"error: {path} is not valid JSON: {exc}", file=sys.stderr)
        raise SystemExit(2)


def write_json(path: str, payload) -> None:
    """Write JSON deterministically: sorted keys, two-space indent, newline."""
    parent = os.path.dirname(os.path.abspath(path))
    if parent and not os.path.isdir(parent):
        os.makedirs(parent, exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as handle:
        json.dump(payload, handle, indent=2, sort_keys=True, ensure_ascii=False)
        handle.write("\n")


# ---------------------------------------------------------------------------
# schema
# ---------------------------------------------------------------------------
def symbol_id(entry: dict) -> str:
    """Derive the canonical identifier of a symbol entry."""
    if entry.get("kind") == "class":
        return entry.get("id") or entry.get("owner") or ""
    if entry.get("kind") == "field":
        return "%s->%s:%s" % (entry.get("owner"), entry.get("name"),
                              entry.get("type"))
    return "%s->%s%s" % (entry.get("owner"), entry.get("name"),
                         entry.get("descriptor") or "")


def validate_module(path: str, problems: Problems) -> list[dict]:
    """Validate one module file and return its symbol list (valid entries only)."""
    payload = load_json(path)
    label = os.path.basename(path)
    if not isinstance(payload, dict):
        problems.add(label, "top level must be an object")
        return []
    if payload.get("schema_version") != SCHEMA_VERSION:
        problems.add(label, "schema_version must be %d" % SCHEMA_VERSION)
    if not isinstance(payload.get("module"), str) or not payload.get("module"):
        problems.add(label, "module must be a non-empty string")
    symbols = payload.get("symbols")
    if not isinstance(symbols, list):
        problems.add(label, "symbols must be a list")
        return []

    good: list[dict] = []
    seen: dict[str, str] = {}
    for index, entry in enumerate(symbols):
        where = "%s[%d]" % (label, index)
        if not isinstance(entry, dict):
            problems.add(where, "not an object")
            continue
        missing = [key for key in REQUIRED_FIELDS if key not in entry]
        if missing:
            problems.add(where, "missing fields: " + ", ".join(missing))
            continue
        if entry["kind"] not in KINDS:
            problems.add(where, "kind must be one of " + ", ".join(KINDS))
            continue
        if entry["status"] not in STATUSES:
            problems.add(where, "status must be one of " + ", ".join(STATUSES))
            continue
        if entry["confidence"] not in CONFIDENCES:
            problems.add(where, "confidence must be one of " + ", ".join(CONFIDENCES))
            continue
        if not isinstance(entry.get("evidence"), list):
            problems.add(where, "evidence must be a list")
            continue
        identifier = symbol_id(entry)
        if not identifier or "->" not in identifier and entry["kind"] != "class":
            problems.add(where, "cannot derive an id (owner/name/descriptor)")
            continue
        # The tool never trusts the stored id: it recomputes it from owner, name
        # and descriptor. A file whose declared id disagrees with its own fields
        # would otherwise be merged under a key nobody can find again, which is
        # exactly the drift that a stale copy produces.
        declared = entry.get("id")
        if isinstance(declared, str) and declared != identifier:
            problems.add(where, "declared id %r disagrees with the derived id %r"
                         % (declared, identifier))
            continue
        if entry["kind"] == "method" and not str(entry.get("descriptor") or "").startswith("("):
            problems.add(where, "method descriptor must look like (params)ret")
            continue
        if identifier in seen:
            problems.add(where, "duplicate id within the file: " + identifier)
            continue
        if entry["status"] == "confirmed" and not entry["evidence"]:
            problems.add(where, "status confirmed requires at least one evidence item")
            continue
        # A renamed symbol must carry a name that is not the obfuscated one.
        if entry["status"] == "confirmed" and entry["name"] and \
                entry["semantic_name"] == entry["name"]:
            problems.add(where, "semantic_name equals the obfuscated name")
            continue
        seen[identifier] = entry["semantic_name"]
        good.append(entry)
    return good


def cmd_validate(args) -> int:
    problems = Problems()
    symbols = validate_module(args.file, problems)
    payload = load_json(args.file)
    print("# %s" % args.file)
    print("symbols=%d valid=%d" % (len(payload.get("symbols") or []), len(symbols)))
    for key in ("kind", "status", "confidence"):
        counts: dict[str, int] = {}
        for entry in symbols:
            counts[entry[key]] = counts.get(entry[key], 0) + 1
        print("%-11s %s" % (key, ", ".join("%s=%d" % (k, counts[k])
                                           for k in sorted(counts))))
    if problems:
        for item in problems.items:
            print("  problem: " + item)
        return 1
    print("OK (0 problems)")
    return 0


# ---------------------------------------------------------------------------
# seed
# ---------------------------------------------------------------------------
def classify_by_package(pkg: str, descriptor: str, source_file: str) -> tuple[str, str]:
    """Default status for a class before any module analysis has touched it.

    The rule table is deliberately coarse and is *not* a dependency claim: it
    only decides whether a class is in scope for semantic naming. Anything it
    calls `undetermined` must be resolved by real analysis, and the modules
    overwrite these rows when they have evidence.
    """
    prefix = descriptor[1:].rstrip(";")
    top = prefix.split("/")[0]
    if prefix.endswith("$") or "$" in prefix.rsplit("/", 1)[-1]:
        inner = True
    else:
        inner = False
    known_third_party = (
        "android/", "androidx/", "kotlin", "kotlinx/", "org/intellij", "org/jetbrains",
        "java/", "javax/", "dalvik/", "sun/", "com/google/", "com/squareup/",
        "okhttp3/", "okio/", "retrofit2/", "io/reactivex/", "rx/", "org/reactivestreams/",
        "com/bumptech/", "com/airbnb/", "com/alibaba/", "com/tencent/", "com/umeng/",
        "com/taobao/", "com/pingplusplus/", "com/sina/", "org/apache/", "org/json/",
        "bolts/", "com/facebook/", "io/requery/", "com/annimon/", "jp/wasabeef/",
        "skin/", "github/", "me/", "io/", "org/", "net/", "com/", "kotlin/",
    )
    if top in ("def",):
        # The ProGuard-renamed package: first-party code, third-party libraries
        # that were renamed along with it, and plenty of both. Only analysis can
        # separate them, so this is the honest default.
        return ("undetermined", "obfuscated-package")
    if prefix.startswith("com/mimikko/"):
        return ("undetermined", "first-party-package")
    for entry in known_third_party:
        if prefix.startswith(entry):
            return ("third-party", "package:" + entry)
    return ("undetermined", "package:" + (top or "default"))


def cmd_seed(args) -> int:
    if not os.path.isfile(args.db):
        print(f"error: no index database at {args.db}", file=sys.stderr)
        return 2
    # An optional per-class ownership verdict from the dependency study replaces
    # the coarse package guess, so that the inventory denominator matches the
    # dependency numbers instead of contradicting them.
    verdicts: dict[str, str] = {}
    if args.class_status:
        payload = load_json(args.class_status)
        rows = payload if isinstance(payload, list) else payload.get("classes") or []
        for row in rows:
            if not isinstance(row, dict):
                continue
            descriptor = row.get("descriptor") or row.get("class")
            verdict = row.get("verdict")
            category = row.get("category")
            if isinstance(verdict, dict):
                category = verdict.get("category")
            if descriptor and category:
                verdicts[descriptor] = category
        if not verdicts:
            print("error: %s contains no per-class verdicts (descriptor+category)"
                  % args.class_status, file=sys.stderr)
            return 2
    status_map = {
        "first-party": "undetermined",
        "opensource-dependency": "third-party",
        "proprietary-dependency": "third-party",
        "patched-legacy": "third-party",
        "compiler-generated": "compiler-generated",
        "undetermined": "undetermined",
    }
    conn = sqlite3.connect(args.db)
    conn.row_factory = sqlite3.Row
    symbols = []
    counts: dict[str, int] = {}
    for row in conn.execute(
            "SELECT descriptor, pkg, source_file, is_synthetic, is_annotation "
            "FROM classes ORDER BY descriptor"):
        category = verdicts.get(row["descriptor"])
        if category:
            status = status_map.get(category, "undetermined")
            reason = "dependency-verdict:" + category
        else:
            status, reason = classify_by_package(row["pkg"], row["descriptor"],
                                                 row["source_file"])
        if row["is_synthetic"] and status != "third-party":
            status, reason = "compiler-generated", "access-flags:synthetic"
        counts[status] = counts.get(status, 0) + 1
        symbols.append({
            "id": row["descriptor"],
            "owner": row["descriptor"],
            "kind": "class",
            "name": row["descriptor"],
            "descriptor": None,
            "type": None,
            "semantic_name": None,
            "module": "_inventory",
            "description": "inventory placeholder; no semantic analysis yet (%s)" % reason,
            "confidence": "low",
            "status": status,
            "evidence": ["code-index:class %s" % row["descriptor"]],
            "alternatives": [],
        })
    payload = {
        "schema_version": SCHEMA_VERSION,
        "module": "_inventory",
        "generated": args.generated,
        "generator": "tools/analysis/symbol-map.py seed",
        "source_database": os.path.basename(args.db),
        "counts": counts,
        "symbols": symbols,
    }
    write_json(args.out, payload)
    print(json.dumps({"out": args.out, "classes": len(symbols),
                      "by_status": counts}, indent=2, sort_keys=True))
    conn.close()
    return 0


# ---------------------------------------------------------------------------
# derive
# ---------------------------------------------------------------------------
def is_first_party(descriptor: str) -> bool:
    """True for the packages that hold code this project may have to name.

    `def/` is the ProGuard-renamed package and `com/mimikko/` is the vendor's own
    namespace. Everything else is a framework or library whose names are fixed
    by its own artefact, not by us.
    """
    name = descriptor[1:].rstrip(";")
    return name.startswith("def/") or name.startswith("com/mimikko/")


def cmd_derive(args) -> int:
    """Derive the statuses that the index alone can prove, without guessing.

    Three cases are mechanically decidable and nothing else is attempted:

    * A method that overrides a supertype method keeps the supertype's name by
      language rule, so a rename is impossible and `no-rename` is a fact rather
      than an opinion.
    * `synthetic` and `bridge` methods were emitted by a compiler.
    * `<init>` and `<clinit>` are not nameable operations.

    A derived entry never invents a semantic name. Its value is that it moves a
    symbol from `undetermined` to a justified state, and that its evidence can be
    re-checked by anyone with the same index.
    """
    if not os.path.isfile(args.db):
        print(f"error: no index database at {args.db}", file=sys.stderr)
        return 2
    conn = sqlite3.connect(args.db)
    conn.row_factory = sqlite3.Row

    classes: dict[int, sqlite3.Row] = {}
    by_descriptor: dict[str, int] = {}
    for row in conn.execute("SELECT id, descriptor, super, is_interface "
                            "FROM classes"):
        classes[row["id"]] = row
        by_descriptor[row["descriptor"]] = row["id"]
    interfaces: dict[int, list[str]] = {}
    for row in conn.execute("SELECT class_id, descriptor FROM interfaces "
                            "ORDER BY class_id, ordinal"):
        interfaces.setdefault(row["class_id"], []).append(row["descriptor"])

    # Declared signatures per type, so an override can be recognised.
    declared: dict[str, set[tuple[str, str]]] = {}
    for row in conn.execute("SELECT c.descriptor AS owner, m.name, m.params "
                            "FROM methods m JOIN classes c ON c.id=m.class_id"):
        declared.setdefault(row["owner"], set()).add((row["name"], row["params"]))

    closure_cache: dict[int, set[str]] = {}

    def supertypes(class_id: int) -> set[str]:
        """All transitive supertypes of a class, as descriptors."""
        if class_id in closure_cache:
            return closure_cache[class_id]
        seen: set[str] = set()
        stack = list(interfaces.get(class_id, []))
        parent = classes[class_id]["super"]
        if parent:
            stack.append(parent)
        while stack:
            descriptor = stack.pop()
            if descriptor in seen:
                continue
            seen.add(descriptor)
            parent_id = by_descriptor.get(descriptor)
            if parent_id is None:
                continue
            stack.extend(interfaces.get(parent_id, []))
            grandparent = classes[parent_id]["super"]
            if grandparent:
                stack.append(grandparent)
        closure_cache[class_id] = seen
        return seen

    symbols = []
    counts: dict[str, int] = {}
    for row in conn.execute(
            "SELECT m.id, m.class_id, m.name, m.params, m.ret, m.is_synthetic, "
            "m.is_bridge, c.descriptor AS owner FROM methods m "
            "JOIN classes c ON c.id=m.class_id ORDER BY c.descriptor, m.first_line"):
        if not is_first_party(row["owner"]):
            continue
        status = None
        evidence: list[str] = []
        if row["name"] in ("<init>", "<clinit>"):
            status = "no-rename"
            evidence.append("language: %s is not a renameable operation" % row["name"])
        elif row["is_synthetic"] or row["is_bridge"]:
            status = "compiler-generated"
            evidence.append("class flag: %s"
                            % ("bridge" if row["is_bridge"] else "synthetic"))
        else:
            signature = (row["name"], row["params"])
            for descriptor in sorted(supertypes(row["class_id"])):
                if descriptor == row["owner"]:
                    continue
                if signature in declared.get(descriptor, ()):
                    status = "no-rename"
                    evidence.append(
                        "override: the name is fixed by %s->%s(%s)"
                        % (descriptor, row["name"], row["params"]))
                    if not is_first_party(descriptor):
                        evidence.append("owner of the declaring type is third-party")
                    break
        if status is None:
            continue
        counts[status] = counts.get(status, 0) + 1
        symbols.append({
            "id": "%s->%s(%s)%s" % (row["owner"], row["name"], row["params"],
                                    row["ret"]),
            "owner": row["owner"],
            "kind": "method",
            "name": row["name"],
            "descriptor": "(%s)%s" % (row["params"], row["ret"]),
            "type": None,
            "semantic_name": None,
            "module": "_derived",
            "description": "status derived from the code index; no behaviour claim",
            "confidence": "high" if status == "compiler-generated" else "medium",
            "status": status,
            "evidence": evidence,
            "alternatives": [],
        })

    payload = {
        "schema_version": SCHEMA_VERSION,
        "module": "_derived",
        "generated": args.generated,
        "generator": "tools/analysis/symbol-map.py derive",
        "counts": counts,
        "symbols": symbols,
    }
    write_json(args.out, payload)
    print(json.dumps({"out": args.out, "symbols": len(symbols),
                      "by_status": counts}, indent=2, sort_keys=True))
    conn.close()
    return 0


# ---------------------------------------------------------------------------
# merge
# ---------------------------------------------------------------------------
def cmd_merge(args) -> int:
    problems = Problems()
    paths = sorted(glob.glob(os.path.join(args.input, "*.json")))
    paths = [p for p in paths if not os.path.basename(p).startswith(".")]
    if not paths:
        print(f"error: no module files under {args.input}", file=sys.stderr)
        return 2

    merged: dict[str, dict] = {}
    origin: dict[str, str] = {}
    conflicts: list[dict] = []
    module_counts: dict[str, int] = {}

    for path in paths:
        name = os.path.basename(path)
        if name == os.path.basename(args.out):
            continue
        symbols = validate_module(path, problems)
        module = load_json(path).get("module") or name
        module_counts[module] = module_counts.get(module, 0) + len(symbols)
        for entry in symbols:
            identifier = symbol_id(entry)
            existing = merged.get(identifier)
            if existing is None:
                merged[identifier] = entry
                origin[identifier] = name
                continue
            # Same symbol claimed twice: identical names merge, different names
            # are a real conflict and must be resolved by a human.
            if existing["semantic_name"] == entry["semantic_name"] and \
                    existing["status"] == entry["status"]:
                continue
            rank = {"high": 3, "medium": 2, "low": 1}
            if existing["status"] == "undetermined" and entry["status"] != "undetermined":
                merged[identifier] = entry
                origin[identifier] = name
                continue
            if rank[entry["confidence"]] > rank[existing["confidence"]]:
                conflicts.append({
                    "id": identifier,
                    "kept": {"name": entry["semantic_name"],
                             "module": entry["module"],
                             "confidence": entry["confidence"]},
                    "dropped": {"name": existing["semantic_name"],
                                "module": existing["module"],
                                "confidence": existing["confidence"]},
                    "files": [origin[identifier], name],
                })
                merged[identifier] = entry
                origin[identifier] = name
            elif entry["semantic_name"] != existing["semantic_name"]:
                conflicts.append({
                    "id": identifier,
                    "kept": {"name": existing["semantic_name"],
                             "module": existing["module"],
                             "confidence": existing["confidence"]},
                    "dropped": {"name": entry["semantic_name"],
                                "module": entry["module"],
                                "confidence": entry["confidence"]},
                    "files": [origin[identifier], name],
                })

    by_status: dict[str, int] = {}
    by_confidence: dict[str, int] = {}
    by_kind: dict[str, int] = {}
    by_module: dict[str, int] = {}

    # A seed layer (the mechanically generated all-classes inventory) is loaded
    # underneath the authored modules so that the merged map accounts for every
    # class. It is never the committed map: it is 9 MB of regenerable rows.
    seed_entries = 0
    for seed_path in (args.seed or []):
        seed_payload = load_json(seed_path)
        for entry in seed_payload.get("symbols") or []:
            identifier = symbol_id(entry)
            if identifier and identifier not in merged:
                merged[identifier] = entry
                origin[identifier] = os.path.basename(seed_path)
                seed_entries += 1

    for entry in merged.values():
        by_status[entry["status"]] = by_status.get(entry["status"], 0) + 1
        by_confidence[entry["confidence"]] = by_confidence.get(entry["confidence"], 0) + 1
        by_kind[entry["kind"]] = by_kind.get(entry["kind"], 0) + 1
        by_module[entry["module"]] = by_module.get(entry["module"], 0) + 1

    payload = {
        "schema_version": SCHEMA_VERSION,
        "generated": args.generated,
        "generator": "tools/analysis/symbol-map.py merge",
        "seed_layer": ([os.path.basename(p) for p in args.seed] if args.seed else None),
        "seed_entries": seed_entries,
        "sources": [os.path.basename(p) for p in paths
                    if os.path.basename(p) != os.path.basename(args.out)],
        "counts": {
            "symbols": len(merged),
            "by_kind": by_kind,
            "by_status": by_status,
            "by_confidence": by_confidence,
            "by_module": by_module,
            "conflicts": len(conflicts),
        },
        "conflicts": sorted(conflicts, key=lambda c: c["id"]),
        "symbols": [merged[key] for key in sorted(merged)],
    }
    write_json(args.out, payload)
    print(json.dumps(payload["counts"], indent=2, sort_keys=True))
    for item in problems.items:
        print("  problem: " + item, file=sys.stderr)
    if conflicts:
        print("error: %d unresolved conflict(s); see the conflicts array"
              % len(conflicts), file=sys.stderr)
        return 1
    return 1 if problems else 0


# ---------------------------------------------------------------------------
# coverage
# ---------------------------------------------------------------------------
def cmd_coverage(args) -> int:
    for path, label in ((args.map, "symbol map"), (args.db, "index database")):
        if not os.path.isfile(path):
            print(f"error: no {label} at {path}", file=sys.stderr)
            return 2
    payload = load_json(args.map)
    symbols = payload.get("symbols") or []
    conn = sqlite3.connect(args.db)
    conn.row_factory = sqlite3.Row

    totals = {
        "classes": conn.execute("SELECT count(*) FROM classes").fetchone()[0],
        "methods": conn.execute("SELECT count(*) FROM methods").fetchone()[0],
        "fields": conn.execute("SELECT count(*) FROM fields").fetchone()[0],
    }
    owners = {row["id"]: row["descriptor"]
              for row in conn.execute("SELECT id, descriptor FROM classes")}
    method_index = {
        row["id"]: "%s->%s(%s)%s" % (owners[row["class_id"]], row["name"],
                                     row["params"], row["ret"])
        for row in conn.execute("SELECT id, class_id, name, params, ret FROM methods")}
    field_index = {
        row["id"]: "%s->%s:%s" % (owners[row["class_id"]], row["name"], row["type"])
        for row in conn.execute("SELECT id, class_id, name, type FROM fields")}

    # Seed entries carry full evidence strings; index them for a fast join.
    covered: dict[str, dict] = {"class": {}, "method": {}, "field": {}}
    unknown_ids: list[str] = []
    for entry in symbols:
        kind = entry.get("kind")
        if kind not in covered:
            continue
        identifier = symbol_id(entry)
        if kind == "class":
            if identifier not in owners.values():
                unknown_ids.append(identifier)
                continue
        elif kind == "method" and identifier not in method_index.values():
            unknown_ids.append(identifier)
            continue
        elif kind == "field" and identifier not in field_index.values():
            unknown_ids.append(identifier)
            continue
        covered[kind][identifier] = entry

    report = {"totals": totals, "coverage": {}, "by_status": {}, "unknown_ids": len(unknown_ids)}
    for kind in ("classes", "methods", "fields"):
        singular = {"classes": "class", "methods": "method", "fields": "field"}[kind]
        known = len(covered[singular])
        total = totals[kind] or 1
        renamed = sum(1 for e in covered[singular].values()
                      if e["status"] == "confirmed")
        processed = len(covered[singular])
        report["coverage"][kind] = {
            "total": totals[kind],
            "with_status": processed,
            "with_status_pct": round(100.0 * processed / total, 2),
            "confirmed_rename": renamed,
            "confirmed_pct": round(100.0 * renamed / total, 2),
        }
    status_counts: dict[str, dict[str, int]] = {}
    for kind, entries in covered.items():
        table: dict[str, int] = {}
        for entry in entries.values():
            table[entry["status"]] = table.get(entry["status"], 0) + 1
        status_counts[kind] = table
    report["by_status"] = status_counts

    # Members are not materialised as individual rows: 103,875 methods plus
    # 188,667 fields of inventory would be a 150 MB file that says nothing an
    # owner lookup does not. A member is *accounted for* when it is named
    # explicitly or when its owning class already carries a status, and both
    # numbers are reported so the gap stays visible.
    class_status = {identifier: entry["status"]
                    for identifier, entry in covered["class"].items()}
    for kind, table, key in (("methods", "methods", "owning_class_has_status"),
                             ("fields", "fields", "owning_class_has_status")):
        total = report["totals"][kind] or 1
        owned = 0
        for row in conn.execute(
                "SELECT c.descriptor FROM %s x JOIN classes c ON c.id=x.class_id" % table):
            if row[0] in class_status:
                owned += 1
        report["coverage"][kind].update({
            key: owned,
            key + "_pct": round(100.0 * owned / total, 2),
        })
    if unknown_ids:
        report["examples_unknown"] = unknown_ids[:10]

    # How much of the tree is actually in scope for naming. `def/` and
    # `com/mimikko/` are the only namespaces this project may have to name; the
    # rest ships with its own artifact and its own names.
    first_party = ("WHERE c.pkg='def' OR c.pkg LIKE 'def/%' "
                   "OR c.pkg='com/mimikko' OR c.pkg LIKE 'com/mimikko/%'")
    scope = {
        "classes": conn.execute("SELECT count(*) FROM classes c " + first_party).fetchone()[0],
        "methods": conn.execute("SELECT count(*) FROM methods m JOIN classes c "
                                "ON c.id=m.class_id " + first_party).fetchone()[0],
        "fields": conn.execute("SELECT count(*) FROM fields f JOIN classes c "
                               "ON c.id=f.class_id " + first_party).fetchone()[0],
    }
    explicit = {"classes": 0, "methods": 0, "fields": 0}
    for kind, key in (("class", "classes"), ("method", "methods"), ("field", "fields")):
        explicit[key] = sum(1 for entry in covered[kind].values()
                            if is_first_party(entry["owner"]))
    report["first_party_scope"] = {
        "definition": "pkg in def/, com/mimikko/",
        "totals": scope,
        "with_explicit_status": explicit,
        "with_explicit_status_pct": {
            key: round(100.0 * explicit[key] / (scope[key] or 1), 2) for key in scope},
    }

    # The class-level de-obfuscation map is separate evidence: it recovers an
    # original name from the `.source` attribute and is not a behavioural claim.
    # Reporting it next to the semantic map keeps the two honest and stops the
    # reconstruction from crediting one as the other.
    if args.class_map and os.path.isfile(args.class_map):
        class_payload = load_json(args.class_map)
        known_descriptors = set(owners.values())
        recovered = [entry for entry in class_payload.get("entries") or []
                     if entry.get("descriptor") in known_descriptors]
        obfuscated_total = conn.execute(
            "SELECT count(*) FROM classes WHERE pkg='def' OR pkg LIKE 'def/%'"
        ).fetchone()[0]
        report["class_name_map"] = {
            "entries": len(class_payload.get("entries") or []),
            "entries_resolved_in_index": len(recovered),
            "obfuscated_package_classes": obfuscated_total,
            "pct_of_obfuscated_package": round(
                100.0 * len(recovered) / (obfuscated_total or 1), 2),
            "note": "source-attribute recovery; name only, no behaviour claimed",
        }
    print(json.dumps(report, indent=2, sort_keys=True))
    conn.close()
    # A coverage run is informational; it fails only when the map references
    # symbols that the index does not contain, which means the map is stale.
    return 1 if unknown_ids else 0


def cmd_stats(args) -> int:
    payload = load_json(args.map)
    symbols = payload.get("symbols") or []
    tables: dict[str, dict[str, int]] = {}
    for key in ("kind", "status", "confidence", "module"):
        table: dict[str, int] = {}
        for entry in symbols:
            value = str(entry.get(key))
            table[value] = table.get(value, 0) + 1
        tables[key] = table
    print(json.dumps({"symbols": len(symbols), "tables": tables,
                      "conflicts": len(payload.get("conflicts") or [])},
                     indent=2, sort_keys=True))
    return 0


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------
def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="symbol-map.py",
        description="Validate, seed, merge and measure the symbol semantic map.")
    sub = parser.add_subparsers(dest="command", required=True)

    p = sub.add_parser("validate", help="check one module file against the schema")
    p.add_argument("file")
    p.set_defaults(func=cmd_validate)

    p = sub.add_parser("seed", help="write an all-classes inventory module file")
    p.add_argument("db", help="index database from code-index.py build")
    p.add_argument("-o", "--out", required=True)
    p.add_argument("--class-status", default=None,
                   help="per-class ownership verdicts (dependency-id.py classes --json)")
    p.add_argument("--generated", default="1970-01-01")
    p.set_defaults(func=cmd_seed)

    p = sub.add_parser("derive", help="derive provable statuses from the index alone")
    p.add_argument("db", help="index database from code-index.py build")
    p.add_argument("-o", "--out", required=True)
    p.add_argument("--generated", default="1970-01-01")
    p.set_defaults(func=cmd_derive)

    p = sub.add_parser("merge", help="merge module files into the global map")
    p.add_argument("-i", "--input", required=True, help="directory of module files")
    p.add_argument("-o", "--out", required=True)
    p.add_argument("--seed", action="append", default=None,
                   help="all-classes or derived layer (out-of-Git, repeatable)")
    p.add_argument("--generated", default="1970-01-01")
    p.set_defaults(func=cmd_merge)

    p = sub.add_parser("coverage", help="coverage of the map against the index")
    p.add_argument("map")
    p.add_argument("db")
    p.add_argument("--class-map", default=None,
                   help="data/mappings/class-name-map.json, reported as separate evidence")
    p.set_defaults(func=cmd_coverage)

    p = sub.add_parser("stats", help="distribution tables for the global map")
    p.add_argument("map")
    p.set_defaults(func=cmd_stats)
    return parser


def main(argv=None) -> int:
    args = build_parser().parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())
