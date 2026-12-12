#!/usr/bin/env python3
"""Build and query the machine-readable code index of the archived smali tree.

The archived application exists only as 16,160 obfuscated smali files. Every
symbolic question an analysis agent asks ("what calls this method", "which
classes implement this interface", "which resource ids does this class touch")
has to be answered from that tree, deterministically and cheaply, without any
model reading 120 MB of smali.

This tool builds one SQLite database from the tree and answers queries against
it. It is the shared substrate for dependency identification, symbol mapping and
source reconstruction; the database is regenerable and therefore lives outside
Git in the local archive.

Subcommands:

  build      Parse every smali file under a tree and write the index database.
  class      One class: header, supertypes, fields, methods, annotations.
  method     One method: signature, location, callees, field reads/writes,
             string and resource constants (the implementation is printed from
             the smali by line range unless --no-body).
  callers    Reverse call graph: who invokes this method.
  callees    Forward call graph: what this method invokes.
  refs       Field reverse index: who reads/writes this field.
  strings    String constants, filterable by class, method or regex.
  resources  Resource id references, resolved to public.xml names when the map
             is indexed.
  search     Regex search over class descriptors, field names and method names.
  context    The eight-part report for one symbol: implementation, owning class,
             callers, callees, fields, strings and resources, type hierarchy,
             and the project documents that mention it.
  stats      Row counts and coverage ratios, machine-readable with --json.
  sql        Read-only SQL escape hatch for compound questions.

Requires: Python 3.9+ (standard library only). `build` reads the decoded
apktool project (the directory holding smali/, smali_classes2/, ...) and
optionally res/values/public.xml. Nothing else is assumed installed.

Usage:
    python code-index.py build archived/decoded -o <local>/index/mimikko.sqlite
    python code-index.py stats  <local>/index/mimikko.sqlite
    python code-index.py class  <local>/index/mimikko.sqlite Ldef/aux;
    python code-index.py method <local>/index/mimikko.sqlite '<local>/index/mimikko.sqlite' Ldef/ath;->a(Ljava/lang/String;)Ljava/lang/String;
    python code-index.py callers <local>/index/mimikko.sqlite 'Ldef/aux;->x(Ljava/io/File;)V'
    python code-index.py context <local>/index/mimikko.sqlite 'Ldef/bma;-><init>(Landroid/content/Context;)V'
    python code-index.py sql    <local>/index/mimikko.sqlite \
        "select count(*) from methods where is_native=1"

A symbol argument is either a bare obfuscated name (resolved when unique), a
class descriptor `Ldef/aux;`, or a fully qualified member
`Ldef/aux;->name(params)ret`.

Exit codes: 0 success, 1 nothing found, 2 bad input.

The index is a derived artefact. Never commit it: it is regenerable with one
command and it is larger than the material it describes.
"""

from __future__ import annotations

import argparse
import json
import multiprocessing
import os
import re
import sqlite3
import sys

SCHEMA_VERSION = 1

SMALI_ROOT_RE = re.compile(r"^smali(_classes\d+)?$")

# --- class level -----------------------------------------------------------
CLASS_RE = re.compile(r"^\.class\s+(.*?)(L[^;\s]+;)\s*$")
SUPER_RE = re.compile(r"^\.super\s+(L[^;\s]+;)\s*$")
IMPL_RE = re.compile(r"^\.implements\s+(L[^;\s]+;)\s*$")
SOURCE_RE = re.compile(r'^\.source\s+"(.*)"\s*$')

# --- members ---------------------------------------------------------------
FIELD_RE = re.compile(
    r"^\.field\s+([^:=]*?)\s*([A-Za-z_$][\w$]*)\s*:\s*(\S+?)(?:\s*=\s*(.*))?$")
METHOD_RE = re.compile(
    r"^\.method\s+(.*?)([\w$<>]+)\(([^)]*)\)(\S+)\s*$")
END_METHOD_RE = re.compile(r"^\.end method\b")
PARAM_RE = re.compile(r'^\.param\s+(p\d+|[a-z]\d+)\s*,?\s*(?:"(.*)")?\s*$')
LOCAL_RE = re.compile(r'^\.local\s+(\S+),\s*"(.*)".*:\s*(\S+)\s*$')

# --- instructions ----------------------------------------------------------
INVOKE_RE = re.compile(
    r"^\s*invoke-(virtual|direct|static|super|interface)(?:/range)?\s+\{[^}]*\},\s*"
    r"(L[^;]+;)->([^(\s]+)\(([^)]*)\)(\S+)\s*$")
FIELD_OP_RE = re.compile(
    r"^\s*(sget|sput|iget|iput)(?:-[a-z]+)?\s+[^,]+,"
    r"(?:\s*[^,]+,\s*)?(L[^;]+;)->([^:\s]+):(\S+)\s*$")
NEW_INSTANCE_RE = re.compile(r"^\s*new-instance\s+\S+,\s*(L[^;]+;)\s*$")
NEW_ARRAY_RE = re.compile(r"^\s*new-array\s+\S+,\s*\S+,\s*\[?(L[^;]+;|.)\s*$")
CHECK_CAST_RE = re.compile(r"^\s*check-cast\s+\S+,\s*(L[^;]+;)\s*$")
INSTANCE_OF_RE = re.compile(r"^\s*instance-of\s+\S+,\s*\S+,\s*(L[^;]+;)\s*$")
CONST_CLASS_RE = re.compile(r"^\s*const-class\s+\S+,\s*(L[^;]+;)\s*$")
CONST_STRING_RE = re.compile(r'^\s*const-string(?:/jumbo)?\s+\S+,\s*"(.*)"\s*$')
CONST_INT_RE = re.compile(r"^\s*const(?:/high16|-wide)?\s+\S+,\s*(-?0x[0-9a-fA-F]+)\s*$")
LINE_RE = re.compile(r"^\s*\.line\s+(\d+)\s*$")

# --- annotations -----------------------------------------------------------
ANNOTATION_OPEN_RE = re.compile(r"^\.annotation\s+(\w+)\s+(L[^;\s]+;)\s*$")
ANNOTATION_END_RE = re.compile(r"^\.end annotation\b")
ANNOTATION_KV_RE = re.compile(r"^\s*([\w$]+)\s*=\s*(.*?)\s*$")
ANNOTATION_VALUE_RE = re.compile(r"^\s*(L[^;\s]+;|\[[^\s]*|[\w$]+)\s*$")

# --- manifest --------------------------------------------------------------
COMPONENT_TAG_RE = re.compile(r"<(activity|activity-alias|service|receiver|provider)\b")

# Resource references are `const vN, 0x7f......`; other const values are
# ordinary integers, so the filter is on the resource id namespace only.
RES_ID_MIN = 0x7F000000
RES_ID_MAX = 0x7FFFFFFF

REFLECTION_SIGNATURES = {
    ("Ljava/lang/Class;", "forName"),
    ("Ljava/lang/Class;", "getMethod"),
    ("Ljava/lang/Class;", "getMethods"),
    ("Ljava/lang/Class;", "getDeclaredMethod"),
    ("Ljava/lang/Class;", "getDeclaredMethods"),
    ("Ljava/lang/Class;", "getField"),
    ("Ljava/lang/Class;", "getDeclaredField"),
    ("Ljava/lang/Class;", "getDeclaredFields"),
    ("Ljava/lang/Class;", "getConstructor"),
    ("Ljava/lang/Class;", "getDeclaredConstructor"),
    ("Ljava/lang/Class;", "newInstance"),
    ("Ljava/lang/Class;", "getClassLoader"),
    ("Ljava/lang/Class;", "asSubclass"),
}

CLASS_LOADER_OWNERS = (
    "Ldalvik/system/DexClassLoader;",
    "Ldalvik/system/PathClassLoader;",
    "Ldalvik/system/InMemoryDexClassLoader;",
    "Ldalvik/system/BaseDexClassLoader;",
    "Ldalvik/system/DexFile;",
)


# ---------------------------------------------------------------------------
# schema
# ---------------------------------------------------------------------------
SCHEMA = """
PRAGMA journal_mode = OFF;
PRAGMA synchronous = OFF;

CREATE TABLE meta(key TEXT PRIMARY KEY, value TEXT);

CREATE TABLE classes(
    id INTEGER PRIMARY KEY,
    descriptor TEXT NOT NULL UNIQUE,
    smali_path TEXT NOT NULL,
    dex_root TEXT NOT NULL,
    access TEXT NOT NULL,
    super TEXT,
    source_file TEXT,
    pkg TEXT,
    is_interface INTEGER NOT NULL DEFAULT 0,
    is_abstract INTEGER NOT NULL DEFAULT 0,
    is_enum INTEGER NOT NULL DEFAULT 0,
    is_annotation INTEGER NOT NULL DEFAULT 0,
    is_synthetic INTEGER NOT NULL DEFAULT 0,
    inner_name TEXT,
    outer TEXT,
    declaring_class TEXT,
    lines INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE interfaces(
    class_id INTEGER NOT NULL,
    ordinal INTEGER NOT NULL,
    descriptor TEXT NOT NULL
);

CREATE TABLE fields(
    id INTEGER PRIMARY KEY,
    class_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    type TEXT NOT NULL,
    access TEXT NOT NULL,
    is_static INTEGER NOT NULL DEFAULT 0,
    is_final INTEGER NOT NULL DEFAULT 0,
    initial TEXT
);

CREATE TABLE methods(
    id INTEGER PRIMARY KEY,
    class_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    params TEXT NOT NULL,
    ret TEXT NOT NULL,
    access TEXT NOT NULL,
    is_static INTEGER NOT NULL DEFAULT 0,
    is_abstract INTEGER NOT NULL DEFAULT 0,
    is_native INTEGER NOT NULL DEFAULT 0,
    is_synthetic INTEGER NOT NULL DEFAULT 0,
    is_bridge INTEGER NOT NULL DEFAULT 0,
    is_constructor INTEGER NOT NULL DEFAULT 0,
    is_clinit INTEGER NOT NULL DEFAULT 0,
    first_line INTEGER NOT NULL DEFAULT 0,
    last_line INTEGER NOT NULL DEFAULT 0,
    insns INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE calls(
    id INTEGER PRIMARY KEY,
    method_id INTEGER NOT NULL,
    owner TEXT NOT NULL,
    name TEXT NOT NULL,
    params TEXT NOT NULL,
    ret TEXT NOT NULL,
    kind TEXT NOT NULL,
    line INTEGER
);

CREATE TABLE field_refs(
    id INTEGER PRIMARY KEY,
    method_id INTEGER NOT NULL,
    op TEXT NOT NULL,
    owner TEXT NOT NULL,
    name TEXT NOT NULL,
    type TEXT NOT NULL,
    line INTEGER
);

CREATE TABLE type_refs(
    id INTEGER PRIMARY KEY,
    method_id INTEGER NOT NULL,
    kind TEXT NOT NULL,
    type TEXT NOT NULL
);

CREATE TABLE strings(
    id INTEGER PRIMARY KEY,
    class_id INTEGER NOT NULL,
    method_id INTEGER,
    value TEXT NOT NULL,
    line INTEGER
);

CREATE TABLE resources(
    id INTEGER PRIMARY KEY,
    class_id INTEGER NOT NULL,
    method_id INTEGER,
    res_id INTEGER NOT NULL,
    res_name TEXT,
    line INTEGER
);

CREATE TABLE annotations(
    id INTEGER PRIMARY KEY,
    owner_kind TEXT NOT NULL,
    owner_id INTEGER NOT NULL,
    type TEXT NOT NULL,
    visibility TEXT NOT NULL,
    name TEXT,
    value TEXT
);

CREATE TABLE native_loads(
    id INTEGER PRIMARY KEY,
    class_id INTEGER NOT NULL,
    method_id INTEGER,
    library TEXT NOT NULL
);

CREATE TABLE res_names(
    res_id INTEGER PRIMARY KEY,
    res_type TEXT NOT NULL,
    res_name TEXT NOT NULL
);

CREATE TABLE manifest_components(
    kind TEXT NOT NULL,
    name TEXT NOT NULL,
    detail TEXT
);

CREATE TABLE files(
    dex_root TEXT NOT NULL,
    smali_path TEXT NOT NULL,
    bytes INTEGER NOT NULL
);
"""

INDEXES = """
CREATE INDEX idx_classes_pkg ON classes(pkg);
CREATE INDEX idx_classes_super ON classes(super);
CREATE INDEX idx_classes_source ON classes(source_file);
CREATE INDEX idx_iface_desc ON interfaces(descriptor);
CREATE INDEX idx_fields_class ON fields(class_id);
CREATE INDEX idx_fields_name ON fields(name);
CREATE INDEX idx_methods_class ON methods(class_id);
CREATE INDEX idx_methods_name ON methods(name);
CREATE INDEX idx_calls_method ON calls(method_id);
CREATE INDEX idx_calls_target ON calls(owner, name);
CREATE INDEX idx_frefs_method ON field_refs(method_id);
CREATE INDEX idx_frefs_target ON field_refs(owner, name);
CREATE INDEX idx_trefs_method ON type_refs(method_id);
CREATE INDEX idx_trefs_type ON type_refs(type);
CREATE INDEX idx_strings_class ON strings(class_id);
CREATE INDEX idx_strings_method ON strings(method_id);
CREATE INDEX idx_resources_method ON resources(method_id);
CREATE INDEX idx_resources_id ON resources(res_id);
CREATE INDEX idx_annotations_owner ON annotations(owner_kind, owner_id);
"""


# ---------------------------------------------------------------------------
# parsing
# ---------------------------------------------------------------------------
def resolve_roots(tree: str) -> list[str]:
    """Return the smali roots under `tree` (or `tree` itself when it is one)."""
    if not os.path.isdir(tree):
        raise SystemExit(f"error: not a directory: {tree}")
    subdirs = [d for d in sorted(os.listdir(tree))
               if SMALI_ROOT_RE.match(d) and os.path.isdir(os.path.join(tree, d))]
    if subdirs:
        return [os.path.join(tree, d) for d in subdirs]
    for _dirpath, _dirs, files in os.walk(tree):
        if any(name.endswith(".smali") for name in files):
            return [tree]
    raise SystemExit(
        f"error: {tree} contains neither smali*/ directories nor .smali files")


def iter_smali(roots: list[str]):
    """Yield (root, path) for every .smali file, in a stable order."""
    for root in roots:
        for dirpath, dirs, files in os.walk(root):
            dirs.sort()
            for name in sorted(files):
                if name.endswith(".smali"):
                    yield root, os.path.join(dirpath, name)


def descriptor_for(root: str, path: str) -> str:
    """Reconstruct the class descriptor from a .smali path and its root."""
    rel = os.path.relpath(path, root).replace(os.sep, "/")
    return "L" + rel[: -len(".smali")] + ";"


def unescape(smali_string: str) -> str:
    """Undo the smali string escapes that matter for text matching."""
    if "\\" not in smali_string:
        return smali_string
    out = []
    i = 0
    simple = {"n": "\n", "t": "\t", "r": "\r", "b": "\b", "f": "\f",
              '"': '"', "'": "'", "\\": "\\", "0": "\0"}
    while i < len(smali_string):
        ch = smali_string[i]
        if ch == "\\" and i + 1 < len(smali_string):
            nxt = smali_string[i + 1]
            if nxt == "u" and i + 5 < len(smali_string) + 1:
                try:
                    out.append(chr(int(smali_string[i + 2:i + 6], 16)))
                    i += 6
                    continue
                except ValueError:
                    pass
            out.append(simple.get(nxt, nxt))
            i += 2
            continue
        out.append(ch)
        i += 1
    text = "".join(out)
    # A smali string literal can carry UTF-16 escapes (`\ud83d\ude00`). Decoding
    # them one code unit at a time leaves lone surrogates, which SQLite refuses
    # to store as UTF-8; re-pair them through UTF-16 and replace what is left.
    if any("\ud800" <= ch <= "\udfff" for ch in text):
        text = text.encode("utf-16", "surrogatepass").decode("utf-16", "replace")
    return text


def parse_file(job):
    """Parse one smali file into plain rows. Runs inside a worker process."""
    root, path = job[0], job[1]
    try:
        with open(path, "r", encoding="utf-8", errors="replace") as handle:
            lines = handle.read().splitlines()
    except OSError:
        return None

    descriptor = descriptor_for(root, path)
    rel_path = job[2]
    rec = {
        "descriptor": descriptor,
        "smali_path": rel_path,
        "dex_root": os.path.basename(root),
        "access": "",
        "super": None,
        "source_file": None,
        "fields": [],
        "methods": [],
        "interfaces": [],
        "calls": [],
        "field_refs": [],
        "type_refs": [],
        "strings": [],
        "resources": [],
        "annotations": [],
        "native_loads": [],
        "inner_name": None,
        "outer": None,
        "declaring_class": None,
        "lines": len(lines),
    }

    # annotation stack: list of dicts with type/visibility/owner
    stack: list[dict] = []
    # current member: ("class"|"field"|"method", index-into-list or None)
    member_kind = "class"
    member_index = None
    current_line = None
    have_header = False

    def close_annotation():
        if not stack:
            return
        ann = stack.pop()
        kind = ann["owner_kind"]
        idx = ann["owner"]
        rec["annotations"].append((kind, idx, ann["type"], ann["visibility"],
                                   ann["name"], ann["value"]))
        # Look through the annotation values we just emitted for the
        # InnerClass / EnclosingMethod hints.
        text = ann.get("joined") or ""
        if ann["type"] == "Ldalvik/annotation/InnerClass;":
            m = re.search(r'name\s*=\s*"([^"]*)"', text)
            if m:
                rec["inner_name"] = m.group(1) or None
        elif ann["type"] == "Ldalvik/annotation/EnclosingClass;":
            m = re.search(r"value\s*=\s*(L[^;\s]+;)", text)
            if m:
                rec["outer"] = m.group(1)
        elif ann["type"] == "Ldalvik/annotation/EnclosingMethod;":
            m = re.search(r"value\s*=\s*(L[^;\s]+;->[^;\s]*;?)", text)
            if m:
                rec["declaring_class"] = m.group(1)

    for lineno, raw in enumerate(lines, start=1):
        line = raw.rstrip()

        # Member annotations are indented; a raw startswith() here once dropped
        # every method, field and parameter annotation in the tree, including the
        # whole Retrofit interface surface. Strip first, then match.
        stripped = line.strip()
        if stripped.startswith(".annotation "):
            m = ANNOTATION_OPEN_RE.match(stripped)
            if m:
                visibility, atype = m.group(1), m.group(2)
                if member_kind == "method":
                    owner_kind = "param" if stack and stack[0]["owner_kind"] == "param" else "method"
                    owner = member_index if owner_kind == "method" else stack[0]["owner"]
                elif member_kind == "field":
                    owner_kind, owner = "field", member_index
                else:
                    owner_kind, owner = "class", 0
                stack.append({"type": atype, "visibility": visibility,
                              "owner_kind": owner_kind, "owner": owner,
                              "name": None, "value": None, "joined": ""})
            continue
        if ANNOTATION_END_RE.match(stripped):
            close_annotation()
            continue
        if stack:
            # Inside an annotation body: capture name = value and element arrays.
            ann = stack[-1]
            ann["joined"] += " " + line.strip()
            m = ANNOTATION_KV_RE.match(line)
            if m and not line.strip().startswith(".end"):
                ann["name"], ann["value"] = m.group(1), m.group(2)
            elif ANNOTATION_VALUE_RE.match(line) and ann["value"] is None:
                ann["value"] = line.strip()
            continue

        if not have_header:
            m = CLASS_RE.match(line)
            if m:
                rec["access"] = m.group(1).strip()
                have_header = True
                continue
        m = SUPER_RE.match(line)
        if m:
            rec["super"] = m.group(1)
            continue
        m = IMPL_RE.match(line)
        if m:
            rec["interfaces"].append(m.group(1))
            continue
        m = SOURCE_RE.match(line)
        if m:
            rec["source_file"] = m.group(1)
            continue

        m = FIELD_RE.match(line)
        if m:
            access, name, ftype = m.group(1).strip(), m.group(2), m.group(3)
            initial = m.group(4)
            rec["fields"].append((name, ftype, access, initial))
            member_kind, member_index = "field", len(rec["fields"]) - 1
            continue

        m = METHOD_RE.match(line)
        if m:
            access, name, params, ret = (m.group(1).strip(), m.group(2),
                                         m.group(3), m.group(4))
            rec["methods"].append({
                "name": name, "params": params, "ret": ret, "access": access,
                "first_line": lineno, "last_line": lineno, "insns": 0,
                "calls": [], "field_refs": [], "type_refs": [], "strings": [],
                "resources": [], "native_loads": [],
            })
            member_kind = "method"
            member_index = len(rec["methods"]) - 1
            current_line = None
            continue

        if END_METHOD_RE.match(line):
            if member_index is not None and member_kind == "method":
                rec["methods"][member_index]["last_line"] = lineno
            member_kind, member_index = "class", None
            continue

        if line.strip() == ".end field":
            member_kind, member_index = "class", None
            continue

        if member_kind != "method" or member_index is None:
            continue

        method = rec["methods"][member_index]
        method["insns"] += 1

        m = LINE_RE.match(line)
        if m:
            current_line = int(m.group(1))
            continue
        m = PARAM_RE.match(line)
        if m:
            continue

        m = INVOKE_RE.match(line)
        if m:
            kind, owner, name, params, ret = m.groups()
            method["calls"].append((owner, name, params, ret, kind, current_line))
            if (owner, name) in REFLECTION_SIGNATURES or owner in CLASS_LOADER_OWNERS:
                member = "reflection"
                method.setdefault(member, []).append((owner, name, kind))
            continue

        m = FIELD_OP_RE.match(line)
        if m:
            op, owner, name, ftype = m.groups()
            method["field_refs"].append((op, owner, name, ftype, current_line))
            continue

        m = NEW_INSTANCE_RE.match(line)
        if m:
            method["type_refs"].append(("new-instance", m.group(1)))
            continue
        m = CHECK_CAST_RE.match(line)
        if m:
            method["type_refs"].append(("check-cast", m.group(1)))
            continue
        m = INSTANCE_OF_RE.match(line)
        if m:
            method["type_refs"].append(("instance-of", m.group(1)))
            continue
        m = CONST_CLASS_RE.match(line)
        if m:
            method["type_refs"].append(("const-class", m.group(1)))
            continue
        m = NEW_ARRAY_RE.match(line)
        if m:
            method["type_refs"].append(("new-array", m.group(1)))
            continue

        m = CONST_STRING_RE.match(line)
        if m:
            value = unescape(m.group(1))
            method["strings"].append((value, current_line))
            if re.fullmatch(r"[A-Za-z0-9_./+-]{3,64}", value) and \
                    value.lower().endswith((".so", ".dex", ".jar", ".apk")):
                method["native_loads"].append(value)
            # System.loadLibrary takes the bare name; keep any literal that the
            # caller passes to loadLibrary, resolved at index time below.
            continue

        m = CONST_INT_RE.match(line)
        if m:
            try:
                value = int(m.group(1), 16) if m.group(1).lower().startswith(("0x", "-0x")) \
                    else int(m.group(1))
            except ValueError:
                continue
            if RES_ID_MIN <= (value & 0xFFFFFFFF) <= RES_ID_MAX:
                method["resources"].append((value & 0xFFFFFFFF, current_line))
            continue

    # Flatten per-method rows into file level lists.
    for index, method in enumerate(rec["methods"]):
        for call in method["calls"]:
            rec["calls"].append((index,) + call)
        for fref in method["field_refs"]:
            rec["field_refs"].append((index,) + fref)
        for tref in method["type_refs"]:
            rec["type_refs"].append((index,) + tref)
        for s in method["strings"]:
            rec["strings"].append((index,) + s)
        for r in method["resources"]:
            rec["resources"].append((index,) + r)
        for lib in method["native_loads"]:
            rec["native_loads"].append((index, lib))
        for refl in method.get("reflection", []):
            owner, name, kind = refl
            rec["strings"].append((index, "%s->%s" % (owner, name), None))
        method.pop("calls", None)
        method.pop("field_refs", None)
        method.pop("type_refs", None)
        method.pop("strings", None)
        method.pop("resources", None)
        method.pop("native_loads", None)
        method.pop("reflection", None)

    rec["size"] = len("\n".join(lines))
    return rec


# ---------------------------------------------------------------------------
# public.xml (resource id -> name)
# ---------------------------------------------------------------------------
PUBLIC_RE = re.compile(
    r'<public\s+type="([^"]+)"\s+name="([^"]+)"\s+id="(0x[0-9a-fA-F]+)"')


def load_public_xml(tree: str) -> dict[int, tuple[str, str]]:
    """Read res/values/public.xml into {resource id: (type, name)}."""
    for relative in ("res/values/public.xml", "res/public.xml"):
        path = os.path.join(tree, relative)
        if os.path.isfile(path):
            with open(path, "r", encoding="utf-8", errors="replace") as handle:
                text = handle.read()
            mapping = {}
            for m in PUBLIC_RE.finditer(text):
                mapping[int(m.group(3), 16)] = (m.group(1), m.group(2))
            return mapping
    return {}


def load_manifest(tree: str) -> list[tuple[str, str, str]]:
    """Extract component declarations from the decoded manifest (best effort)."""
    path = os.path.join(tree, "AndroidManifest.xml")
    if not os.path.isfile(path):
        return []
    with open(path, "r", encoding="utf-8", errors="replace") as handle:
        text = handle.read()
    rows = []
    for m in re.finditer(r"<(?P<tag>activity|activity-alias|service|receiver|provider)\b"
                         r"(?P<body>.*?)(/>|</(?P=tag)>)", text, re.S):
        body = m.group("body")
        name = re.search(r'android:name="([^"]+)"', body)
        exported = re.search(r'android:exported="([^"]+)"', body)
        rows.append((m.group("tag"), name.group(1) if name else "",
                     "exported=%s" % (exported.group(1) if exported else "")))
    return rows


# ---------------------------------------------------------------------------
# build
# ---------------------------------------------------------------------------
def open_db(path: str, create: bool = False) -> sqlite3.Connection:
    """Open the index. Queries refuse a missing database instead of tracebacking."""
    if not create and not os.path.isfile(path):
        print("error: no index database at %s" % path, file=sys.stderr)
        print("       build it with: code-index.py build <smali-tree> -o %s" % path,
              file=sys.stderr)
        raise SystemExit(2)
    conn = sqlite3.connect(path)
    conn.row_factory = sqlite3.Row
    return conn


def cmd_build(args) -> int:
    tree = args.tree
    roots = resolve_roots(tree)
    out = args.out
    if os.path.exists(out):
        if not args.force:
            print(f"error: {out} exists; pass --force to rebuild", file=sys.stderr)
            return 2
        os.remove(out)
    parent = os.path.dirname(os.path.abspath(out))
    if parent and not os.path.isdir(parent):
        os.makedirs(parent, exist_ok=True)

    paths = [(root, path) for root, path in iter_smali(roots)]
    repo_root = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    jobs = []
    for root, path in paths:
        try:
            rel = os.path.relpath(path, repo_root).replace(os.sep, "/")
        except ValueError:
            rel = path.replace(os.sep, "/")
        jobs.append((root, path, rel))

    print(f"index: {len(jobs)} smali files under {len(roots)} roots", file=sys.stderr)

    conn = open_db(out, create=True)
    conn.executescript(SCHEMA)

    class_id = 0
    method_id = 0
    counts = {"classes": 0, "methods": 0, "fields": 0, "calls": 0,
              "field_refs": 0, "type_refs": 0, "strings": 0, "resources": 0,
              "annotations": 0}
    batch_classes, batch_methods, batch_fields = [], [], []
    batch_calls, batch_frefs, batch_trefs = [], [], []
    batch_strings, batch_res, batch_ann, batch_native = [], [], [], []
    batch_files = []

    workers = args.jobs or max(1, (os.cpu_count() or 4) - 1)
    pool = multiprocessing.Pool(workers) if workers > 1 else None

    def flush():
        if batch_classes:
            conn.executemany(
                "INSERT INTO classes(id,descriptor,smali_path,dex_root,access,super,"
                "source_file,pkg,is_interface,is_abstract,is_enum,is_annotation,"
                "is_synthetic,inner_name,outer,declaring_class,lines) "
                "VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)", batch_classes)
            conn.executemany(
                "INSERT INTO interfaces(class_id,ordinal,descriptor) VALUES(?,?,?)",
                batch_ifaces)
            batch_classes.clear()
            batch_ifaces.clear()
        if batch_methods:
            conn.executemany(
                "INSERT INTO methods(id,class_id,name,params,ret,access,is_static,"
                "is_abstract,is_native,is_synthetic,is_bridge,is_constructor,"
                "is_clinit,first_line,last_line,insns) "
                "VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)", batch_methods)
            batch_methods.clear()
        if batch_fields:
            conn.executemany(
                "INSERT INTO fields(id,class_id,name,type,access,is_static,is_final,"
                "initial) VALUES(?,?,?,?,?,?,?,?)", batch_fields)
            batch_fields.clear()
        for rows, sql in (
            (batch_calls, "INSERT INTO calls(method_id,owner,name,params,ret,kind,line) "
                          "VALUES(?,?,?,?,?,?,?)"),
            (batch_frefs, "INSERT INTO field_refs(method_id,op,owner,name,type,line) "
                          "VALUES(?,?,?,?,?,?)"),
            (batch_trefs, "INSERT INTO type_refs(method_id,kind,type) VALUES(?,?,?)"),
            (batch_strings, "INSERT INTO strings(class_id,method_id,value,line) "
                            "VALUES(?,?,?,?)"),
            (batch_res, "INSERT INTO resources(class_id,method_id,res_id,res_name,line) "
                        "VALUES(?,?,?,?,?)"),
            (batch_ann, "INSERT INTO annotations(owner_kind,owner_id,type,visibility,"
                        "name,value) VALUES(?,?,?,?,?,?)"),
            (batch_native, "INSERT INTO native_loads(class_id,method_id,library) "
                           "VALUES(?,?,?)"),
            (batch_files, "INSERT INTO files(dex_root,smali_path,bytes) VALUES(?,?,?)"),
        ):
            if rows:
                conn.executemany(sql, rows)
                rows.clear()
        conn.commit()

    batch_ifaces: list[tuple[int, int, str]] = []

    def handle(rec):
        nonlocal class_id, method_id
        if rec is None:
            return
        class_id += 1
        cid = class_id
        access = rec["access"]
        is_iface = "interface" in access
        outer = rec["outer"] or rec["declaring_class"]
        if not outer and "$" in rec["descriptor"]:
            base = rec["descriptor"][:-1]
            guess = "L" + base.rsplit("$", 1)[0] + ";"
            outer = guess
        pkg = rec["descriptor"][1:].rstrip(";")
        pkg = pkg.rsplit("/", 1)[0] if "/" in pkg else ""
        batch_classes.append((
            cid, rec["descriptor"], rec["smali_path"], rec["dex_root"], access,
            rec["super"], rec["source_file"], pkg,
            1 if is_iface else 0,
            1 if "abstract" in access else 0,
            1 if "enum" in access else 0,
            1 if "annotation" in access else 0,
            1 if "synthetic" in access else 0,
            rec["inner_name"], outer, rec["declaring_class"], rec["lines"]))
        for ordinal, desc in enumerate(rec["interfaces"]):
            batch_ifaces.append((cid, ordinal, desc))

        counts["classes"] += 1
        for fidx, (name, ftype, faccess, initial) in enumerate(rec["fields"]):
            batch_fields.append((cid * 100000 + fidx, cid, name, ftype, faccess,
                                 1 if "static" in faccess else 0,
                                 1 if "final" in faccess else 0,
                                 None if initial is None else initial[:200]))
            counts["fields"] += 1

        method_ids = []
        for midx, method in enumerate(rec["methods"]):
            method_id += 1
            mid = method_id
            method_ids.append(mid)
            macc = method["access"]
            batch_methods.append((
                mid, cid, method["name"], method["params"], method["ret"], macc,
                1 if "static" in macc else 0,
                1 if "abstract" in macc else 0,
                1 if "native" in macc else 0,
                1 if "synthetic" in macc else 0,
                1 if "bridge" in macc else 0,
                1 if "constructor" in macc or method["name"] == "<init>" else 0,
                1 if method["name"] == "<clinit>" else 0,
                method["first_line"], method["last_line"], method["insns"]))
            counts["methods"] += 1

        for (midx, owner, name, params, ret, kind, line) in rec["calls"]:
            batch_calls.append((method_ids[midx], owner, name, params, ret, kind, line))
            counts["calls"] += 1
        for (midx, op, owner, name, ftype, line) in rec["field_refs"]:
            batch_frefs.append((method_ids[midx], op, owner, name, ftype, line))
            counts["field_refs"] += 1
        for (midx, kind, ttype) in rec["type_refs"]:
            batch_trefs.append((method_ids[midx], kind, ttype))
            counts["type_refs"] += 1
        for (midx, value, line) in rec["strings"]:
            batch_strings.append((cid, method_ids[midx], value, line))
            counts["strings"] += 1
        for (midx, res_id, line) in rec["resources"]:
            batch_res.append((cid, method_ids[midx], res_id,
                              res_names.get(res_id, (None, None))[1] and
                              "%s/%s" % res_names[res_id] or None, line))
            counts["resources"] += 1
        for (kind, owner, atype, visibility, name, value) in rec["annotations"]:
            owner_id = cid
            if kind == "method" and owner is not None and owner < len(method_ids):
                owner_id = method_ids[owner]
            elif kind == "field":
                owner_id = cid * 100000 + (owner or 0)
            batch_ann.append((kind, owner_id, atype, visibility, name,
                              None if value is None else value[:400]))
            counts["annotations"] += 1
        for (midx, library) in rec["native_loads"]:
            batch_native.append((cid, method_ids[midx], library))
        batch_files.append((rec["dex_root"], rec["smali_path"], rec["size"]))

        if len(batch_classes) >= args.batch:
            flush()

    res_names = load_public_xml(tree) if not args.no_resources else {}

    if pool is not None:
        for rec in pool.imap_unordered(parse_file, jobs, chunksize=32):
            handle(rec)
        pool.close()
        pool.join()
    else:
        for job in jobs:
            handle(parse_file(job))
    flush()

    conn.executemany("INSERT INTO res_names(res_id,res_type,res_name) VALUES(?,?,?)",
                     [(rid, t, n) for rid, (t, n) in res_names.items()])
    conn.executemany(
        "INSERT INTO manifest_components(kind,name,detail) VALUES(?,?,?)",
        load_manifest(tree))
    conn.executescript(INDEXES)
    meta = {
        "schema_version": SCHEMA_VERSION,
        "source_tree": tree.replace(os.sep, "/"),
        "roots": ",".join(os.path.basename(r) for r in roots),
        "files_indexed": len(jobs),
        "res_names": len(res_names),
    }
    for key, value in meta.items():
        conn.execute("INSERT INTO meta(key,value) VALUES(?,?)", (key, str(value)))
    conn.commit()
    conn.close()

    print(json.dumps({"database": out, "schema_version": SCHEMA_VERSION,
                      "files": len(jobs), **counts}, indent=2, sort_keys=True))
    return 0


# ---------------------------------------------------------------------------
# query helpers
# ---------------------------------------------------------------------------
def find_classes(conn, token: str) -> list[sqlite3.Row]:
    """Resolve a user token to class rows: descriptor, bare name or suffix."""
    token = token.strip()
    if not token.endswith(";") and token.startswith("L"):
        token += ";"
    if token.startswith("L") and token.endswith(";"):
        rows = conn.execute("SELECT * FROM classes WHERE descriptor=?",
                            (token,)).fetchall()
        if rows:
            return rows
    like = token if token.startswith("L") else "%" + token
    rows = conn.execute(
        "SELECT * FROM classes WHERE descriptor=? OR descriptor LIKE ? "
        "ORDER BY descriptor", (token, like + (";" if not like.endswith(";") else ""))
    ).fetchall()
    if not rows:
        rows = conn.execute(
            "SELECT * FROM classes WHERE descriptor LIKE ? ORDER BY descriptor",
            ("%" + token.rstrip(";") + "%",)).fetchall()
    return rows


def split_member(token: str):
    """Split `Lowner;->name(params)ret` into its parts (any part optional)."""
    owner = name = params = ret = None
    if "->" in token:
        owner, rest = token.split("->", 1)
        m = re.match(r"([\w$<>]+)\((.*)\)(\S+)$", rest)
        if m:
            name, params, ret = m.group(1), m.group(2), m.group(3)
        else:
            name = rest
    else:
        owner = token
    return owner, name, params, ret


def find_methods(conn, token: str) -> list[sqlite3.Row]:
    """Resolve a token to method rows.

    Accepted forms: `Lowner;->name(params)ret` (any trailing part optional),
    `Lowner;` (every method of that class) and a bare method name.
    """
    token = token.strip()
    if "->" not in token and not token.startswith("L"):
        sql = ("SELECT m.*, c.descriptor AS owner, c.smali_path, c.source_file "
               "FROM methods m JOIN classes c ON c.id=m.class_id WHERE m.name=? "
               "ORDER BY c.descriptor, m.first_line")
        return conn.execute(sql, (token,)).fetchall()
    owner, name, params, ret = split_member(token)
    sql = ("SELECT m.*, c.descriptor AS owner, c.smali_path, c.source_file "
           "FROM methods m JOIN classes c ON c.id=m.class_id WHERE 1=1")
    args: list = []
    if owner:
        if not owner.endswith(";"):
            owner += ";"
        sql += " AND c.descriptor=?"
        args.append(owner)
    if name:
        sql += " AND m.name=?"
        args.append(name)
    if params is not None:
        sql += " AND m.params=?"
        args.append(params)
    if ret:
        sql += " AND m.ret=?"
        args.append(ret)
    return conn.execute(sql + " ORDER BY c.descriptor, m.first_line", args).fetchall()


def read_body(row, context=0) -> str:
    """Return the smali text of a method, with `context` lines of padding."""
    path = os.path.join(REPO_ROOT, row["smali_path"])
    if not os.path.isfile(path):
        return "(smali file not present in this workspace: %s)" % row["smali_path"]
    with open(path, "r", encoding="utf-8", errors="replace") as handle:
        lines = handle.read().splitlines()
    start = max(0, row["first_line"] - 1 - context)
    end = min(len(lines), row["last_line"] + context)
    return "\n".join("%6d  %s" % (i + 1, lines[i]) for i in range(start, end))


def fmt_class_header(row) -> str:
    """One-line class summary."""
    flags = []
    for key, label in (("is_interface", "interface"), ("is_abstract", "abstract"),
                       ("is_enum", "enum"), ("is_annotation", "annotation"),
                       ("is_synthetic", "synthetic")):
        if row[key]:
            flags.append(label)
    return "%-52s %s%s%s" % (
        row["descriptor"],
        "<" + " ".join(flags) + "> " if flags else "",
        ("extends " + row["super"] + " ") if row["super"] else "",
        ("source=" + row["source_file"]) if row["source_file"] else "")


REPO_ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


# ---------------------------------------------------------------------------
# query commands
# ---------------------------------------------------------------------------
def cmd_class(args) -> int:
    conn = open_db(args.db)
    rows = find_classes(conn, args.token)
    if not rows:
        print("error: no class matches %r" % args.token, file=sys.stderr)
        return 1
    for row in rows[: args.limit]:
        cid = row["id"]
        print(fmt_class_header(row))
        print("  smali=%s  dex_root=%s  lines=%d"
              % (row["smali_path"], row["dex_root"], row["lines"]))
        ifaces = conn.execute(
            "SELECT descriptor FROM interfaces WHERE class_id=? ORDER BY ordinal",
            (cid,)).fetchall()
        if ifaces:
            print("  implements: " + ", ".join(r[0] for r in ifaces))
        if row["outer"]:
            print("  outer: %s" % row["outer"])
        subclasses = conn.execute(
            "SELECT descriptor FROM classes WHERE super=? ORDER BY descriptor",
            (row["descriptor"],)).fetchall()
        if subclasses:
            print("  direct subclasses (%d): %s"
                  % (len(subclasses), ", ".join(r[0] for r in subclasses[:20])))
        impls = conn.execute(
            "SELECT c.descriptor FROM interfaces i JOIN classes c ON c.id=i.class_id "
            "WHERE i.descriptor=? ORDER BY c.descriptor",
            (row["descriptor"],)).fetchall()
        if impls:
            print("  implementors (%d): %s"
                  % (len(impls), ", ".join(r[0] for r in impls[:20])))
        fields = conn.execute(
            "SELECT * FROM fields WHERE class_id=? ORDER BY id", (cid,)).fetchall()
        if fields:
            print("  fields (%d):" % len(fields))
            for f in fields:
                print("    %-8s %-40s %s"
                      % (f["access"], f["name"] + ":" + f["type"],
                         ("= " + f["initial"]) if f["initial"] else ""))
        methods = conn.execute(
            "SELECT * FROM methods WHERE class_id=? ORDER BY first_line",
            (cid,)).fetchall()
        if methods:
            print("  methods (%d):" % len(methods))
            for m in methods:
                flag = ""
                if m["is_native"]:
                    flag = " [native]"
                elif m["is_abstract"]:
                    flag = " [abstract]"
                print("    %-4d %-8s %s%s" % (m["first_line"], m["access"],
                                              m["name"] + "(" + m["params"] + ")" + m["ret"],
                                              flag))
        cls_anns = conn.execute(
            "SELECT type, visibility FROM annotations WHERE owner_kind='class' "
            "AND owner_id=? AND type NOT LIKE 'Ldalvik/annotation/%'", (cid,)).fetchall()
        if cls_anns:
            print("  annotations: " + ", ".join(sorted({r[0] for r in cls_anns}))[:600])
        if len(rows) > 1:
            print("---")
    if len(rows) > args.limit:
        print("(%d more matches; raise --limit)" % (len(rows) - args.limit))
    conn.close()
    return 0


def cmd_method(args) -> int:
    conn = open_db(args.db)
    rows = find_methods(conn, args.token)
    if not rows:
        print("error: no method matches %r" % args.token, file=sys.stderr)
        return 1
    for row in rows[: args.limit]:
        print("%s->%s(%s)%s" % (row["owner"], row["name"], row["params"], row["ret"]))
        print("  access=%s  lines=%d-%d  insns=%d  smali=%s"
              % (row["access"], row["first_line"], row["last_line"],
                 row["insns"], row["smali_path"]))
        if not args.no_body:
            print(read_body(row, 0))
        print()
    if len(rows) > args.limit:
        print("(%d more matches; raise --limit or pass a full signature)"
              % (len(rows) - args.limit))
    conn.close()
    return 0


def cmd_callers(args) -> int:
    conn = open_db(args.db)
    owner, name, params, ret = split_member(args.token)
    if not owner or not name:
        print("error: --token must be Lowner;->name(params)ret", file=sys.stderr)
        return 2
    if not owner.endswith(";"):
        owner += ";"
    sql = ("SELECT k.kind, c.descriptor AS caller_class, m.name, m.params, m.ret, "
           "m.first_line, cl.smali_path FROM calls k JOIN methods m ON m.id=k.method_id "
           "JOIN classes c ON c.id=m.class_id JOIN classes cl ON cl.id=c.id "
           "WHERE k.owner=? AND k.name=?")
    extra: list = [owner, name]
    if params is not None:
        sql += " AND k.params=?"
        extra.append(params)
    if ret:
        sql += " AND k.ret=?"
        extra.append(ret)
    rows = conn.execute(sql + " ORDER BY c.descriptor, m.first_line", extra).fetchall()
    print("%d call site(s) for %s->%s" % (len(rows), owner, name))
    for row in rows[: args.limit]:
        print("  %-11s %s->%s(%s)%s  @%s:%s"
              % (row["kind"], row["caller_class"], row["name"], row["params"],
                 row["ret"], row["smali_path"], row["first_line"]))
    if len(rows) > args.limit:
        print("  (%d more)" % (len(rows) - args.limit))
    conn.close()
    return 0


def cmd_callees(args) -> int:
    conn = open_db(args.db)
    rows = find_methods(conn, args.token)
    if not rows:
        print("error: no method matches %r" % args.token, file=sys.stderr)
        return 1
    for row in rows[: args.limit]:
        print("%s->%s(%s)%s" % (row["owner"], row["name"], row["params"], row["ret"]))
        calls = conn.execute(
            "SELECT kind, owner, name, params, ret, line FROM calls "
            "WHERE method_id=? ORDER BY line", (row["id"],)).fetchall()
        for call in calls:
            print("  %-9s %s->%s(%s)%s" % (call["kind"], call["owner"], call["name"],
                                           call["params"], call["ret"]))
        if not calls:
            print("  (no outgoing calls)")
        print()
    conn.close()
    return 0


def cmd_refs(args) -> int:
    conn = open_db(args.db)
    owner, name, _params, _ret = split_member(args.token)
    if not owner or not name:
        print("error: --token must be Lowner;->fieldName", file=sys.stderr)
        return 2
    if not owner.endswith(";"):
        owner += ";"
    rows = conn.execute(
        "SELECT f.op, c.descriptor AS cls, m.name, m.params, m.ret, m.first_line, "
        "c.smali_path FROM field_refs f JOIN methods m ON m.id=f.method_id "
        "JOIN classes c ON c.id=m.class_id WHERE f.owner=? AND f.name=? "
        "ORDER BY f.op, c.descriptor", (owner, name)).fetchall()
    print("%d reference(s) to %s->%s" % (len(rows), owner, name))
    for row in rows[: args.limit]:
        print("  %-12s %s->%s(%s)%s  @%s:%s"
              % (row["op"], row["cls"], row["name"], row["params"], row["ret"],
                 row["smali_path"], row["first_line"]))
    if len(rows) > args.limit:
        print("  (%d more)" % (len(rows) - args.limit))
    conn.close()
    return 0


def cmd_strings(args) -> int:
    conn = open_db(args.db)
    sql = ("SELECT s.value, s.line, c.descriptor, m.name FROM strings s "
           "JOIN classes c ON c.id=s.class_id "
           "LEFT JOIN methods m ON m.id=s.method_id WHERE 1=1")
    params: list = []
    if args.class_filter:
        sql += " AND c.descriptor LIKE ?"
        params.append("%" + args.class_filter + "%")
    if args.pattern:
        sql += " AND s.value LIKE ?"
        params.append("%" + args.pattern + "%")
    rows = conn.execute(sql + " ORDER BY c.descriptor, s.line", params).fetchall()
    if args.regex:
        rx = re.compile(args.regex)
        rows = [r for r in rows if rx.search(r["value"])]
    print("%d string constant(s)" % len(rows))
    for row in rows[: args.limit]:
        print("  %-46s %-24s %s" % (row["descriptor"], row["name"] or "<field>",
                                    row["value"][:140]))
    if len(rows) > args.limit:
        print("  (%d more)" % (len(rows) - args.limit))
    conn.close()
    return 0


def cmd_resources(args) -> int:
    conn = open_db(args.db)
    if args.res_id:
        sql = ("SELECT r.res_id, r.res_name, c.descriptor, m.name, r.line, c.smali_path "
               "FROM resources r JOIN classes c ON c.id=r.class_id "
               "LEFT JOIN methods m ON m.id=r.method_id WHERE r.res_id=?")
        rows = conn.execute(sql, (args.res_id,)).fetchall()
        print("%d reference(s) to 0x%08x" % (len(rows), args.res_id))
        for row in rows[: args.limit]:
            print("  %s %s->%s @%s:%s" % (row["res_name"] or "(unmapped)",
                                          row["descriptor"], row["name"],
                                          row["smali_path"], row["line"]))
        conn.close()
        return 0
    if not args.method:
        print("error: pass --res-id or --method", file=sys.stderr)
        return 2
    rows = find_methods(conn, args.method)
    if not rows:
        print("error: no method matches %r" % args.method, file=sys.stderr)
        return 1
    for row in rows[: args.limit]:
        print("%s->%s(%s)%s" % (row["owner"], row["name"], row["params"], row["ret"]))
        refs = conn.execute(
            "SELECT res_id, res_name, line FROM resources WHERE method_id=? "
            "ORDER BY line", (row["id"],)).fetchall()
        for ref in refs:
            print("  0x%08x %s" % (ref["res_id"], ref["res_name"] or "(unmapped)"))
        if not refs:
            print("  (none)")
    conn.close()
    return 0


def cmd_search(args) -> int:
    conn = open_db(args.db)
    rx = re.compile(args.regex, re.I)
    hits = []
    for table, column, sql in (
        ("classes", "descriptor", "SELECT descriptor, smali_path FROM classes"),
        ("fields", "name", "SELECT c.descriptor || '->' || f.name || ':' || f.type, c.smali_path "
                             "FROM fields f JOIN classes c ON c.id=f.class_id"),
        ("methods", "name", "SELECT c.descriptor || '->' || m.name || '(' || m.params || ')' "
                             "|| m.ret, c.smali_path FROM methods m "
                             "JOIN classes c ON c.id=m.class_id"),
        ("strings", "value", "SELECT s.value, c.smali_path FROM strings s "
                             "JOIN classes c ON c.id=s.class_id"),
        ("sources", "source_file", "SELECT descriptor || ' = ' || source_file, smali_path "
                                   "FROM classes WHERE source_file IS NOT NULL"),
    ):
        if args.where and args.where != table:
            continue
        for row in conn.execute(sql):
            if rx.search(row[0] or ""):
                hits.append((table, row[0], row[1]))
                if len(hits) >= args.limit * 4:
                    break
    print("%d match(es) for /%s/" % (len(hits), args.regex))
    for table, text, path in hits[: args.limit]:
        print("  %-8s %-70s %s" % (table, text[:70], path))
    if len(hits) > args.limit:
        print("  (%d more)" % (len(hits) - args.limit))
    conn.close()
    return 0


def doc_hits(token: str, limit: int = 8) -> list[str]:
    """Grep the tracked documentation for a symbol name."""
    bare = token.strip()
    needles = {bare}
    if bare.startswith("L"):
        needles.add(bare.rstrip(";"))
    owner, name, _p, _r = split_member(bare)
    if owner:
        needles.add(owner.rstrip(";"))
    if name:
        needles.add(name + "(")
    hits = []
    for base, _dirs, files in os.walk(os.path.join(REPO_ROOT, "docs")):
        for fname in files:
            if not fname.endswith(".md"):
                continue
            path = os.path.join(base, fname)
            with open(path, "r", encoding="utf-8", errors="replace") as handle:
                for lineno, line in enumerate(handle, start=1):
                    if any(n and n in line for n in needles):
                        rel = os.path.relpath(path, REPO_ROOT).replace(os.sep, "/")
                        hits.append("%s:%d  %s" % (rel, lineno, line.strip()[:150]))
                        if len(hits) >= limit:
                            return hits
    return hits


def cmd_context(args) -> int:
    conn = open_db(args.db)
    token = args.token
    if "->" in token:
        rows = find_methods(conn, token)
        if not rows:
            print("error: no method matches %r" % token, file=sys.stderr)
            return 1
        row = rows[0]
        print("== 1. implementation ==")
        print(read_body(row, 0))
        print("\n== 2. owning class ==")
        cmd_class(argparse.Namespace(db=args.db, token=row["owner"],
                                     limit=1))
        print("\n== 3. call sites (who invokes it) ==")
        cmd_callers(argparse.Namespace(db=args.db, limit=25,
                                       token="%s->%s(%s)%s" % (row["owner"], row["name"],
                                                               row["params"], row["ret"])))
        print("\n== 4. outgoing calls ==")
        cmd_callees(argparse.Namespace(db=args.db, limit=1,
                                       token="%s->%s(%s)%s" % (row["owner"], row["name"],
                                                               row["params"], row["ret"])))
        print("\n== 5. fields read or written ==")
        for fref in conn.execute(
                "SELECT op, owner, name, type FROM field_refs WHERE method_id=? "
                "ORDER BY line", (row["id"],)).fetchall():
            print("  %-10s %s->%s:%s" % (fref["op"], fref["owner"], fref["name"],
                                         fref["type"]))
        print("\n== 6. string and resource constants ==")
        for s in conn.execute("SELECT value FROM strings WHERE method_id=? ORDER BY line",
                              (row["id"],)).fetchall():
            print("  str  %s" % s["value"][:140])
        for r in conn.execute("SELECT res_id, res_name FROM resources WHERE method_id=? "
                              "ORDER BY line", (row["id"],)).fetchall():
            print("  res  0x%08x %s" % (r["res_id"], r["res_name"] or "(unmapped)"))
        print("\n== 7. type hierarchy ==")
        cls = conn.execute("SELECT * FROM classes WHERE descriptor=?",
                           (row["owner"],)).fetchone()
        chain = []
        current = cls
        while current is not None and len(chain) < 12:
            chain.append(current["descriptor"])
            current = conn.execute("SELECT * FROM classes WHERE descriptor=?",
                                   (current["super"],)).fetchone() if current["super"] else None
        print("  " + " -> ".join(chain))
        ifaces = conn.execute("SELECT descriptor FROM interfaces WHERE class_id=?",
                              (cls["id"],)).fetchall()
        if ifaces:
            print("  implements: " + ", ".join(r[0] for r in ifaces))
        print("\n== 8. project documents that mention it ==")
        for hit in doc_hits(token) or ["  (no documentation hit)"]:
            print("  " + hit)
    else:
        rows = find_classes(conn, token)
        if not rows:
            print("error: no class matches %r" % token, file=sys.stderr)
            return 1
        row = rows[0]
        cmd_class(argparse.Namespace(db=args.db, token=row["descriptor"], limit=1))
        print("\n== documentation hits ==")
        for hit in doc_hits(token) or ["  (no documentation hit)"]:
            print("  " + hit)
    conn.close()
    return 0


def cmd_stats(args) -> int:
    conn = open_db(args.db)
    stats = {
        "meta": {r["key"]: r["value"] for r in conn.execute("SELECT * FROM meta")},
        "counts": {},
        "coverage": {},
    }
    for table in ("classes", "interfaces", "fields", "methods", "calls",
                  "field_refs", "type_refs", "strings", "resources",
                  "annotations", "native_loads", "res_names",
                  "manifest_components", "files"):
        stats["counts"][table] = conn.execute(
            "SELECT count(*) FROM %s" % table).fetchone()[0]
    total_classes = stats["counts"]["classes"] or 1
    stats["coverage"]["classes_with_source"] = conn.execute(
        "SELECT count(*) FROM classes WHERE source_file IS NOT NULL").fetchone()[0]
    stats["coverage"]["classes_with_source_pct"] = round(
        100.0 * stats["coverage"]["classes_with_source"] / total_classes, 2)
    stats["coverage"]["classes_decompilable_hint"] = conn.execute(
        "SELECT count(*) FROM classes WHERE lines > 3").fetchone()[0]
    stats["coverage"]["native_methods"] = conn.execute(
        "SELECT count(*) FROM methods WHERE is_native=1").fetchone()[0]
    stats["coverage"]["methods_with_body"] = conn.execute(
        "SELECT count(*) FROM methods WHERE is_abstract=0 AND is_native=0").fetchone()[0]
    stats["coverage"]["distinct_packages"] = conn.execute(
        "SELECT count(DISTINCT pkg) FROM classes").fetchone()[0]
    stats["top_packages"] = [
        {"pkg": r["pkg"], "classes": r["n"]} for r in conn.execute(
            "SELECT pkg, count(*) AS n FROM classes GROUP BY pkg "
            "ORDER BY n DESC LIMIT 30")]
    stats["roots"] = [
        {"dex_root": r["dex_root"], "classes": r["n"]} for r in conn.execute(
            "SELECT dex_root, count(*) AS n FROM classes GROUP BY dex_root "
            "ORDER BY n DESC")]
    if args.json:
        print(json.dumps(stats, indent=2, sort_keys=True))
    else:
        for key, value in stats["counts"].items():
            print("%-20s %8d" % (key, value))
        print()
        for key, value in stats["coverage"].items():
            print("%-28s %s" % (key, value))
        print()
        for entry in stats["top_packages"][:15]:
            print("%-40s %6d" % (entry["pkg"] or "(default)", entry["classes"]))
    conn.close()
    return 0


def cmd_sql(args) -> int:
    conn = open_db(args.db)
    lowered = args.query.lower().lstrip()
    if not (lowered.startswith("select") or lowered.startswith("with")):
        print("error: only SELECT / WITH statements are allowed", file=sys.stderr)
        return 2
    cur = conn.execute(args.query)
    rows = cur.fetchmany(args.limit)
    columns = [d[0] for d in cur.description or []]
    if not columns:
        print("(no columns)")
        return 0
    print(" | ".join(columns))
    for row in rows:
        print(" | ".join("" if v is None else str(v)[:120] for v in row))
    total = conn.execute("SELECT count(*) FROM (%s)" % args.query).fetchone()[0]
    if total > len(rows):
        print("(%d row(s) total, %d shown)" % (total, len(rows)))
    conn.close()
    return 0


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------
def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="code-index.py",
        description="Build and query the SQLite index of the archived smali tree.",
        epilog="The index is a derived artefact; regenerate it instead of "
               "committing it. See tools/README.md for the inventory row.")
    sub = parser.add_subparsers(dest="command", required=True)

    p = sub.add_parser("build", help="parse a smali tree into the index database")
    p.add_argument("tree", help="apktool project root (contains smali/, smali_classes2/, ...)")
    p.add_argument("-o", "--out", required=True, help="output SQLite path (outside Git)")
    p.add_argument("--force", action="store_true", help="overwrite an existing database")
    p.add_argument("--jobs", type=int, default=0, help="worker processes (default: cpu-1)")
    p.add_argument("--batch", type=int, default=4000, help="rows per commit batch")
    p.add_argument("--no-resources", action="store_true",
                   help="skip res/values/public.xml id-to-name resolution")
    p.set_defaults(func=cmd_build)

    def add_db(name, help_text, func):
        sp = sub.add_parser(name, help=help_text)
        sp.add_argument("db", help="index database built by `build`")
        sp.set_defaults(func=func)
        return sp

    sp = add_db("class", "one class: header, fields, methods, annotations", cmd_class)
    sp.add_argument("token", help="class descriptor, bare name or name fragment")
    sp.add_argument("--limit", type=int, default=5)

    sp = add_db("method", "one method plus its smali implementation", cmd_method)
    sp.add_argument("token", help="Lowner;->name(params)ret, or a bare method name")
    sp.add_argument("--limit", type=int, default=1)
    sp.add_argument("--no-body", action="store_true", help="omit the smali body")

    sp = add_db("callers", "reverse call graph", cmd_callers)
    sp.add_argument("token", help="Lowner;->name(params)ret of the callee")
    sp.add_argument("--limit", type=int, default=40)

    sp = add_db("callees", "forward call graph", cmd_callees)
    sp.add_argument("token", help="method token")
    sp.add_argument("--limit", type=int, default=1)

    sp = add_db("refs", "field read/write reverse index", cmd_refs)
    sp.add_argument("token", help="Lowner;->fieldName")
    sp.add_argument("--limit", type=int, default=40)

    sp = add_db("strings", "string constants", cmd_strings)
    sp.add_argument("--class-filter", default=None)
    sp.add_argument("--pattern", default=None, help="SQL LIKE pattern")
    sp.add_argument("--regex", default=None, help="regex over the decoded value")
    sp.add_argument("--limit", type=int, default=40)

    sp = add_db("resources", "resource id references", cmd_resources)
    sp.add_argument("--res-id", type=lambda v: int(v, 0), default=None)
    sp.add_argument("--method", default=None)
    sp.add_argument("--limit", type=int, default=40)

    sp = add_db("search", "regex search over the symbol tables", cmd_search)
    sp.add_argument("regex")
    sp.add_argument("--where", default=None,
                    choices=[None, "classes", "fields", "methods", "strings", "sources"])
    sp.add_argument("--limit", type=int, default=40)

    sp = add_db("context", "eight-part report for one symbol", cmd_context)
    sp.add_argument("token")

    sp = add_db("stats", "counts and coverage", cmd_stats)
    sp.add_argument("--json", action="store_true")

    sp = add_db("sql", "read-only SQL escape hatch", cmd_sql)
    sp.add_argument("query")
    sp.add_argument("--limit", type=int, default=60)
    return parser


def main(argv=None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())
