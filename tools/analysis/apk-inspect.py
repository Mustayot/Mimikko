#!/usr/bin/env python3
"""Inspect an APK container, its binary AndroidManifest.xml and its DEX string pools.

Standard library only, so it runs on a bare Python install with no Android SDK,
no JDK and no androguard. It answers the questions that came up repeatedly while
this project was reverse engineered:

  * what is inside the container (entries, sizes, extension census, lib ABI layout)
  * what the binary manifest actually declares (package, version, SDK levels,
    permissions, components and which activity is the launcher)
  * which string literals exist in the DEX files (domains, endpoints, keys)

For structural DEX queries (classes, methods, annotations, bytecode) use
`tools/analysis/dex-query.py`, which needs androguard.

Requires: Python 3.9+ (standard library only).

Usage:
    python apk-inspect.py entries  app.apk
    python apk-inspect.py entries  app.apk --sort size --limit 30
    python apk-inspect.py manifest app.apk
    python apk-inspect.py permissions app.apk
    python apk-inspect.py strings  app.apk --pattern "mimikko\\.cn"
    python apk-inspect.py all      app.apk

Exit codes: 0 success, 1 usage/parse failure, 2 input file not usable.
"""

from __future__ import annotations

import argparse
import collections
import re
import struct
import sys
import zipfile

# ---------------------------------------------------------------------------
# Binary XML (AXML) constants
# ---------------------------------------------------------------------------
RES_XML_TYPE = 0x0003
CHUNK_STRING_POOL = 0x0001
CHUNK_RESOURCE_MAP = 0x0180
CHUNK_START_ELEMENT = 0x0102
CHUNK_END_ELEMENT = 0x0103

TYPE_REFERENCE = 0x01
TYPE_STRING = 0x03
TYPE_INT_DEC = 0x10
TYPE_INT_HEX = 0x11
TYPE_INT_BOOLEAN = 0x12

ANDROID_NS = "http://schemas.android.com/apk/res/android"


class AxmlError(Exception):
    """Raised when a chunk structure cannot be decoded."""


class DexError(Exception):
    """Raised when a DEX header or string pool cannot be decoded."""


# ---------------------------------------------------------------------------
# AXML decoding
# ---------------------------------------------------------------------------
def _read_utf8_length(data: bytes, pos: int) -> tuple[int, int]:
    """Read a variable length AUTF-8 length prefix, return (length, new_pos)."""
    if pos >= len(data):
        raise AxmlError("truncated length prefix")
    first = data[pos]
    pos += 1
    if first & 0x80:
        if pos >= len(data):
            raise AxmlError("truncated length prefix")
        return (((first & 0x7F) << 8) | data[pos]), pos + 1
    return first, pos


def read_string_pool(data: bytes, off: int) -> list[str]:
    """Decode a ResStringPool chunk at `off` into a list of strings."""
    chunk_type, header_size, _chunk_size = struct.unpack_from("<HHI", data, off)
    if chunk_type != CHUNK_STRING_POOL:
        raise AxmlError(f"expected string pool chunk, got 0x{chunk_type:04x}")
    count, _style_count, flags, strings_start, _styles_start = struct.unpack_from(
        "<IIIII", data, off + 8
    )
    utf8 = bool(flags & (1 << 8))
    offsets_base = off + header_size
    data_base = off + strings_start

    out: list[str] = []
    for i in range(count):
        rel = struct.unpack_from("<I", data, offsets_base + 4 * i)[0]
        pos = data_base + rel
        if utf8:
            _utf16_len, pos = _read_utf8_length(data, pos)
            byte_len, pos = _read_utf8_length(data, pos)
            out.append(data[pos:pos + byte_len].decode("utf-8", "replace"))
        else:
            n = struct.unpack_from("<H", data, pos)[0]
            pos += 2
            if n & 0x8000:
                n2 = struct.unpack_from("<H", data, pos)[0]
                pos += 2
                n = ((n & 0x7FFF) << 16) | n2
            out.append(data[pos:pos + 2 * n].decode("utf-16-le", "replace"))
    return out


def _typed_value(data: bytes, pos: int, strings: list[str]):
    """Decode one Res_value structure at `pos`."""
    _size, _res0, data_type, value = struct.unpack_from("<HBBI", data, pos)
    if data_type == TYPE_STRING:
        return strings[value] if value < len(strings) else None
    if data_type in (TYPE_INT_DEC, TYPE_INT_HEX):
        return value
    if data_type == TYPE_INT_BOOLEAN:
        return bool(value)
    if data_type == TYPE_REFERENCE:
        return f"@0x{value:08x}"
    return value


def parse_axml(data: bytes) -> list[dict]:
    """Return every element of a binary XML document as {name, attrs, depth}."""
    if len(data) < 8:
        raise AxmlError("file shorter than chunk header")
    magic, _header_size, _total = struct.unpack_from("<HHI", data, 0)
    if magic != RES_XML_TYPE:
        raise AxmlError(f"not binary XML, magic=0x{magic:04x}")

    strings: list[str] = []
    elements: list[dict] = []
    depth = 0
    off = 8
    while off + 8 <= len(data):
        chunk_type, header_size, chunk_size = struct.unpack_from("<HHI", data, off)
        if chunk_size < 8 or off + chunk_size > len(data):
            break
        if chunk_type == CHUNK_STRING_POOL and not strings:
            strings = read_string_pool(data, off)
        elif chunk_type == CHUNK_START_ELEMENT:
            if not strings:
                raise AxmlError("start element before string pool")
            name_idx = struct.unpack_from("<I", data, off + 20)[0]
            attr_start = struct.unpack_from("<H", data, off + 24)[0]
            attr_size = struct.unpack_from("<H", data, off + 26)[0]
            attr_count = struct.unpack_from("<H", data, off + 28)[0]
            attrs: dict[str, object] = {}
            # attributeStart is relative to the attrExt structure, which begins
            # right after the 16-byte ResXMLTree_node header.
            attr_off = off + 16 + attr_start
            for _ in range(attr_count):
                _ns, a_name, _raw = struct.unpack_from("<III", data, attr_off)
                key = strings[a_name] if a_name < len(strings) else f"#attr{a_name}"
                attrs[key] = _typed_value(data, attr_off + 12, strings)
                attr_off += attr_size
            elements.append(
                {"name": strings[name_idx] if name_idx < len(strings) else "?", "attrs": attrs}
            )
            depth += 1
        elif chunk_type == CHUNK_END_ELEMENT:
            depth = max(0, depth - 1)
        off += chunk_size
    return elements


def manifest_facts(elements: list[dict]) -> dict:
    """Reduce a parsed element list to manifest facts used by the CLI."""
    facts: dict = {
        "package": None,
        "version_name": None,
        "version_code": None,
        "min_sdk": None,
        "target_sdk": None,
        "permissions": [],
        "features": [],
        "components": {"activity": [], "activity-alias": [], "service": [],
                       "receiver": [], "provider": []},
        "launcher_activities": [],
    }
    stack: list[dict] = []
    component_kinds = set(facts["components"])
    for el in elements:
        name = el["name"]
        attrs = el["attrs"]
        if name == "manifest":
            facts["package"] = attrs.get("package")
            facts["version_name"] = attrs.get("versionName")
            facts["version_code"] = attrs.get("versionCode")
        elif name == "uses-sdk":
            facts["min_sdk"] = attrs.get("minSdkVersion")
            facts["target_sdk"] = attrs.get("targetSdkVersion")
        elif name == "uses-permission" or name == "uses-permission-sdk-23":
            perm = attrs.get("name")
            if perm:
                facts["permissions"].append(str(perm))
        elif name == "uses-feature":
            feat = attrs.get("name")
            if feat:
                facts["features"].append(str(feat))
        elif name in component_kinds:
            entry = {"name": attrs.get("name") or "?", "exported": attrs.get("exported"),
                     "main": False, "launcher": False}
            facts["components"][name].append(entry)
            stack.append(entry)
        elif name == "action" and stack:
            if str(attrs.get("name") or "") == "android.intent.action.MAIN":
                stack[-1]["main"] = True
        elif name == "category" and stack:
            if str(attrs.get("name") or "") == "android.intent.category.LAUNCHER":
                stack[-1]["launcher"] = True
    for kind in ("activity", "activity-alias"):
        for entry in facts["components"][kind]:
            if entry["main"] and entry["launcher"]:
                facts["launcher_activities"].append(entry["name"])
    facts["permissions"] = sorted(set(facts["permissions"]))
    facts["features"] = sorted(set(facts["features"]))
    return facts


# ---------------------------------------------------------------------------
# DEX string pools
# ---------------------------------------------------------------------------
def _uleb128(data: bytes, pos: int) -> tuple[int, int]:
    result = 0
    shift = 0
    while True:
        if pos >= len(data):
            raise DexError("truncated uleb128")
        byte = data[pos]
        pos += 1
        result |= (byte & 0x7F) << shift
        if not byte & 0x80:
            return result, pos
        shift += 7
        if shift > 35:
            raise DexError("uleb128 too long")


def dex_strings(data: bytes) -> list[str]:
    """Extract the string pool of one DEX image (independent of androguard)."""
    if len(data) < 0x70 or data[:4] != b"dex\n":
        raise DexError("not a DEX file")
    string_ids_size, string_ids_off = struct.unpack_from("<II", data, 0x38)
    out: list[str] = []
    for i in range(string_ids_size):
        pos = struct.unpack_from("<I", data, string_ids_off + 4 * i)[0]
        _utf16_len, pos = _uleb128(data, pos)
        end = data.find(b"\x00", pos)
        if end < 0:
            end = len(data)
        raw = data[pos:end]
        out.append(raw.decode("utf-8", "replace"))
    return out


# ---------------------------------------------------------------------------
# Container helpers
# ---------------------------------------------------------------------------
def open_apk(path: str) -> zipfile.ZipFile:
    try:
        return zipfile.ZipFile(path)
    except FileNotFoundError:
        raise SystemExit(f"error: no such file: {path}")
    except (zipfile.BadZipFile, OSError) as exc:
        raise SystemExit(f"error: cannot open {path} as a zip container: {exc}")


def entry_census(zf: zipfile.ZipFile) -> dict:
    entries = zf.infolist()
    by_top: collections.Counter = collections.Counter()
    by_ext: collections.Counter = collections.Counter()
    ext_bytes: collections.Counter = collections.Counter()
    for info in entries:
        parts = info.filename.split("/")
        by_top[parts[0] if len(parts) > 1 else "(root)"] += 1
        ext = ("." + parts[-1].rsplit(".", 1)[1].lower()) if "." in parts[-1] else "(none)"
        by_ext[ext] += 1
        ext_bytes[ext] += info.file_size
    abis = sorted({p[1] for i in entries
                   for p in [i.filename.split("/")] if p[0] == "lib" and len(p) > 2})
    return {
        "count": len(entries),
        "uncompressed": sum(i.file_size for i in entries),
        "compressed": sum(i.compress_size for i in entries),
        "by_top": by_top,
        "by_ext": by_ext,
        "ext_bytes": ext_bytes,
        "abis": abis,
        "dex": sorted(i.filename for i in entries if i.filename.endswith(".dex")),
    }


def cmd_entries(args) -> int:
    zf = open_apk(args.apk)
    with zf:
        census = entry_census(zf)
        pattern = re.compile(args.filter) if args.filter else None
        rows = [(i.filename, i.file_size, i.compress_size) for i in zf.infolist()
                if not pattern or pattern.search(i.filename)]
        if args.sort == "size":
            rows.sort(key=lambda r: r[1], reverse=True)
        else:
            rows.sort(key=lambda r: r[0])
        limit = args.limit if args.limit else len(rows)
        print(f"# {args.apk}")
        print(f"entries={census['count']} raw={human(census['uncompressed'])} "
              f"packed={human(census['compressed'])} dex={len(census['dex'])} "
              f"abis={','.join(census['abis']) or '-'}")
        print("\n## top-level")
        for name, count in sorted(census["by_top"].items()):
            print(f"  {name:<16} {count:>6}")
        print("\n## by extension")
        for ext, count in census["by_ext"].most_common(20):
            print(f"  {ext:<12} {count:>6}  {human(census['ext_bytes'][ext]):>10}")
        print(f"\n## entries (showing {min(limit, len(rows))}/{len(rows)})")
        for name, size, packed in rows[:limit]:
            print(f"  {size:>10} {packed:>10}  {name}")
    return 0


def human(n: int) -> str:
    for unit in ("B", "KiB", "MiB", "GiB"):
        if n < 1024 or unit == "GiB":
            return f"{n:.0f}{unit}" if unit == "B" else f"{n:.1f}{unit}"
        n /= 1024.0
    return f"{n:.1f}GiB"


def load_manifest(zf: zipfile.ZipFile) -> dict:
    try:
        raw = zf.read("AndroidManifest.xml")
    except KeyError:
        raise SystemExit("error: AndroidManifest.xml not present in container")
    if raw[:4] == b"\x03\x00\x08\x00":
        return manifest_facts(parse_axml(raw))
    # Already decoded to text (e.g. an apktool project packed by hand).
    text = raw.decode("utf-8", "replace")
    facts = {"package": None, "version_name": None, "version_code": None,
             "min_sdk": None, "target_sdk": None, "permissions": [],
             "features": [], "components": {"activity": [], "activity-alias": [],
                                            "service": [], "receiver": [], "provider": []},
             "launcher_activities": [], "text_manifest": True}
    m = re.search(r'package\s*=\s*"([^"]+)"', text)
    facts["package"] = m.group(1) if m else None
    m = re.search(r'android:versionName\s*=\s*"([^"]+)"', text)
    facts["version_name"] = m.group(1) if m else None
    m = re.search(r'android:versionCode\s*=\s*"([^"]+)"', text)
    facts["version_code"] = m.group(1) if m else None
    facts["permissions"] = sorted(set(re.findall(
        r'<uses-permission[^>]*android:name\s*=\s*"([^"]+)"', text)))
    return facts


def print_manifest(facts: dict, path: str) -> None:
    print(f"# {path}")
    if facts.get("text_manifest"):
        print("# note: manifest is a decoded text file, not binary AXML")
    print(f"package       {facts['package']}")
    print(f"versionName   {facts['version_name']}")
    print(f"versionCode   {facts['version_code']}")
    print(f"minSdk        {facts['min_sdk']}")
    print(f"targetSdk     {facts['target_sdk']}")
    print(f"launcher      {', '.join(facts['launcher_activities']) or '(not identified)'}")
    print(f"\n## permissions ({len(facts['permissions'])})")
    for perm in facts["permissions"]:
        print(f"  {perm}")
    if facts["features"]:
        print(f"\n## uses-feature ({len(facts['features'])})")
        for feat in facts["features"]:
            print(f"  {feat}")
    print("\n## components")
    for kind, entries in facts["components"].items():
        if not entries:
            continue
        print(f"  {kind} ({len(entries)})")
        for entry in entries:
            flags = []
            if entry.get("main"):
                flags.append("MAIN")
            if entry.get("launcher"):
                flags.append("LAUNCHER")
            if entry.get("exported") is True:
                flags.append("exported")
            suffix = ("  [" + ",".join(flags) + "]") if flags else ""
            print(f"    {entry['name']}{suffix}")


def cmd_manifest(args) -> int:
    with open_apk(args.apk) as zf:
        facts = load_manifest(zf)
        print_manifest(facts, args.apk)
        if args.json:
            import json
            print(json.dumps(facts, indent=2, ensure_ascii=False))
    return 0


def cmd_permissions(args) -> int:
    with open_apk(args.apk) as zf:
        facts = load_manifest(zf)
    for perm in facts["permissions"]:
        print(perm)
    print(f"# {len(facts['permissions'])} permissions", file=sys.stderr)
    return 0


def cmd_strings(args) -> int:
    pattern = re.compile(args.pattern)
    with open_apk(args.apk) as zf:
        sources: list[tuple[str, list[str]]] = []
        if args.section in ("manifest", "all"):
            try:
                raw = zf.read("AndroidManifest.xml")
                if raw[:4] == b"\x03\x00\x08\x00":
                    sources.append(("AndroidManifest.xml", read_string_pool(raw, 8)))
            except KeyError:
                pass
        if args.section in ("dex", "all"):
            for info in sorted(zf.infolist(), key=lambda i: i.filename):
                if not info.filename.endswith(".dex"):
                    continue
                try:
                    sources.append((info.filename, dex_strings(zf.read(info.filename))))
                except DexError as exc:
                    print(f"warning: {info.filename}: {exc}", file=sys.stderr)
    seen: set[str] = set()
    hits = 0
    for label, strings in sources:
        for value in strings:
            if pattern.search(value) and value not in seen:
                seen.add(value)
                hits += 1
                print(f"{label}\t{value}")
                if args.limit and hits >= args.limit:
                    print(f"# stopped at --limit {args.limit}", file=sys.stderr)
                    return 0
    print(f"# {hits} distinct matches", file=sys.stderr)
    return 0


def cmd_all(args) -> int:
    rc = cmd_entries(args)
    print()
    rc |= cmd_manifest(args)
    return rc


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="apk-inspect.py",
        description="Inspect an APK container, its binary manifest and DEX string pools "
                    "(standard library only).",
        epilog="Requires: Python 3.9+ standard library. No Android SDK, JDK or androguard.",
    )
    sub = parser.add_subparsers(dest="command", required=True)

    p = sub.add_parser("entries", help="list container entries with a size/ext census")
    p.add_argument("apk", help="path to the .apk file")
    p.add_argument("--filter", help="only entries whose name matches this regex")
    p.add_argument("--sort", choices=("name", "size"), default="name")
    p.add_argument("--limit", type=int, default=40, help="rows to print (0 = all)")
    p.set_defaults(func=cmd_entries)

    p = sub.add_parser("manifest", help="decode AndroidManifest.xml facts")
    p.add_argument("apk")
    p.add_argument("--json", action="store_true", help="also dump the raw fact dict")
    p.set_defaults(func=cmd_manifest)

    p = sub.add_parser("permissions", help="print declared permissions, one per line")
    p.add_argument("apk")
    p.set_defaults(func=cmd_permissions)

    p = sub.add_parser("strings", help="search string literals in manifest/DEX pools")
    p.add_argument("apk")
    p.add_argument("--pattern", required=True, help="python regex matched with re.search")
    p.add_argument("--section", choices=("manifest", "dex", "all"), default="all")
    p.add_argument("--limit", type=int, default=0, help="stop after N matches (0 = all)")
    p.set_defaults(func=cmd_strings)

    p = sub.add_parser("all", help="entries census followed by manifest facts")
    p.add_argument("apk")
    p.add_argument("--filter", default=None)
    p.add_argument("--sort", choices=("name", "size"), default="size")
    p.add_argument("--limit", type=int, default=20)
    p.add_argument("--json", action="store_true")
    p.set_defaults(func=cmd_all)
    return parser


def main(argv: list[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    try:
        return args.func(args)
    except (AxmlError, DexError, OSError) as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
