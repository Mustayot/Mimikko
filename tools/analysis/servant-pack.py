#!/usr/bin/env python3
"""Work with the app's encrypted servant asset pack (zip inside assets/servants/).

The pack is an ordinary zip container whose individual entries are encrypted with
AES-128-CBC, a zero IV and PKCS#7 padding. Two different keys appear in the old
notes; the key is therefore never hardcoded here. Supply it at runtime with
`--key` or through an environment variable (see `--key-env`).

This tool replaces the ~30 one-shot scripts that each decrypted one specific
entry of the pack (`decrypt_model.py`, `extract_models.py`, `t6_crypto.py`,
`tex_all.py`, `garment.py`, `uniq.py`, `check_skin_files*.py`, ...).

Requires:
    Python 3.9+
    cryptography   (pip install cryptography) -- only for decrypting entries

Usage:
    python servant-pack.py list   pack.zip
    python servant-pack.py list   pack.zip --inner skins
    python servant-pack.py skins  pack.zip
    python servant-pack.py verify pack.zip --key-env MIMIKKO_MODEL_KEY
    python servant-pack.py extract pack.zip --key-env MIMIKKO_MODEL_KEY --out ./out
    python servant-pack.py voice-map voice-meta.mko --out voice-map.json

Security: never pass a key literal on a shared shell history, never commit it.
Use `--key-env` with a variable set for the session.

Exit codes: 0 success, 1 verification failure or runtime error, 2 bad input.
"""

from __future__ import annotations

import argparse
import collections
import io
import json
import os
import re
import sys
import zipfile

MAGIC = {
    ".png": b"\x89PNG\r\n\x1a\n",
    ".moc": b"moc",        # Cubism 2 header, observed as both "moc\n" and "moc\0"
    ".moc3": b"MOC3",
    ".ogg": b"OggS",
}
TEXT_EXT = {".json", ".txt"}
DEFAULT_KEY_ENV = "MIMIKKO_MODEL_KEY"


def open_zip(path: str) -> zipfile.ZipFile:
    try:
        return zipfile.ZipFile(path)
    except FileNotFoundError:
        raise SystemExit(f"error: no such file: {path}")
    except (zipfile.BadZipFile, OSError) as exc:
        raise SystemExit(f"error: cannot open {path} as a zip container: {exc}")


def select_view(path: str, member: str | None) -> zipfile.ZipFile:
    """Return the outer zip, or the zip stored under `member` of the outer one."""
    outer = open_zip(path)
    if not member:
        return outer
    with outer:
        try:
            data = outer.read(member)
        except KeyError:
            raise SystemExit(f"error: no entry {member!r} in {path}")
    return zipfile.ZipFile(io.BytesIO(data))


def resolve_key(args) -> bytes:
    raw = args.key
    if not raw:
        env_name = args.key_env or DEFAULT_KEY_ENV
        raw = os.environ.get(env_name, "")
        if not raw:
            raise SystemExit(
                f"error: no key supplied. Pass --key, or set the {env_name} "
                "environment variable (or use --key-env NAME)."
            )
    key = raw.encode("utf-8")
    if len(key) not in (16, 24, 32):
        raise SystemExit(
            f"error: AES key must be 16, 24 or 32 bytes, got {len(key)}")
    return key


class DecryptError(Exception):
    """Raised when a payload cannot be decrypted with the supplied key."""


def decrypt(data: bytes, key: bytes) -> bytes:
    from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
    if len(data) % 16:
        raise DecryptError(f"payload length {len(data)} is not a multiple of the AES block")
    decryptor = Cipher(algorithms.AES(key), modes.CBC(b"\x00" * 16)).decryptor()
    try:
        raw = decryptor.update(data) + decryptor.finalize()
    except ValueError as exc:
        raise DecryptError(str(exc)) from exc
    if not raw:
        return raw
    pad = raw[-1]
    if 0 < pad <= 16 and raw[-pad:] == bytes([pad]) * pad:
        return raw[:-pad]
    return raw


def ext_of(name: str) -> str:
    base = name.rsplit("/", 1)[-1]
    return ("." + base.rsplit(".", 1)[1].lower()) if "." in base else ""


# ---------------------------------------------------------------------------
# list
# ---------------------------------------------------------------------------
def cmd_list(args) -> int:
    with select_view(args.pack, args.member) as zf:
        entries = zf.infolist()
        pattern = re.compile(args.filter) if args.filter else None
        by_ext: collections.Counter = collections.Counter()
        ext_bytes: collections.Counter = collections.Counter()
        for info in entries:
            ext = ext_of(info.filename)
            by_ext[ext] += 1
            ext_bytes[ext] += info.file_size
        print(f"# {args.pack}"
              + (f" :: {args.member}" if args.member else ""))
        print(f"entries={len(entries)} raw={sum(i.file_size for i in entries)} bytes")
        print("\n## by extension")
        for ext, count in by_ext.most_common(20):
            print(f"  {ext or '(none)':<10} {count:>6}  {ext_bytes[ext] / 1024.0:>10.0f} KiB")
        rows = [(i.filename, i.file_size) for i in entries
                if not pattern or pattern.search(i.filename)]
        rows.sort()
        print(f"\n## entries (showing {min(args.limit, len(rows))}/{len(rows)})")
        for name, size in rows[: args.limit]:
            print(f"  {size:>10}  {name}")
    return 0


# ---------------------------------------------------------------------------
# skins
# ---------------------------------------------------------------------------
def cmd_skins(args) -> int:
    """Check every appearance directory against the layout the app verifies."""
    with open_zip(args.pack) as zf:
        names = set(zf.namelist())
    skins = sorted({n.split("/")[1] for n in names
                    if n.startswith("skins/") and n.count("/") >= 2 and n.split("/")[1]})
    print(f"# {args.pack}")
    print(f"skins={len(skins)}")
    problems = 0
    for skin in skins:
        base = f"skins/{skin}"
        required = [f"{skin}.hitarea.json", f"{skin}.moc", f"{skin}.physics.json", "index.json"]
        missing = [r for r in required if f"{base}/{r}" not in names]
        # Colour variants live one directory deeper: skins/<skin>/<colour>/...
        # Such entries have exactly four path segments (directory markers or files).
        colors = sorted({
            parts[2] for parts in (n.split("/") for n in names)
            if len(parts) == 4 and parts[0] == "skins" and parts[1] == skin and parts[2]
        })
        color_issues = []
        for colour in colors:
            cbase = f"{base}/{colour}"
            if f"{cbase}/{colour}.model.json" not in names:
                color_issues.append(f"{colour}: missing {colour}.model.json")
            if f"{cbase}/index.json" not in names:
                color_issues.append(f"{colour}: missing index.json")
            if not any(n.startswith(f"{cbase}/textures/") for n in names):
                color_issues.append(f"{colour}: textures/ empty")
        moc = sorted(n for n in names if n.startswith(base + "/") and n.endswith(".moc"))
        status = "ok" if not missing and not color_issues else "INCOMPLETE"
        if status != "ok":
            problems += 1
        print(f"  {skin}  moc={len(moc)} colors={len(colors)}  {status}")
        for item in missing:
            print(f"      missing {item}")
        for item in color_issues[:10]:
            print(f"      {item}")
    if problems:
        print(f"\n# {problems} incomplete appearance directories")
        return 1
    print("\n# every appearance directory satisfies the layout rules")
    return 0


# ---------------------------------------------------------------------------
# verify / extract
# ---------------------------------------------------------------------------
def classify(name: str, payload: bytes) -> bool | None:
    """True if the decrypted payload looks valid, None if not checkable."""
    ext = ext_of(name)
    if ext in MAGIC:
        return payload.startswith(MAGIC[ext])
    if ext in TEXT_EXT:
        head = payload[:200].lstrip()
        return head[:1] in (b"{", b"[") or ext == ".txt"
    return None


def payload_for(name: str, data: bytes, key: bytes, plain: list[str]) -> tuple[bytes, str]:
    """Return (payload, how) where how is one of declared-plain/plaintext/decrypted/unaligned."""
    if name in plain:
        return data, "declared-plain"
    if classify(name, data) is True:
        # The pack mixes encrypted entries with a few already-readable ones.
        return data, "plaintext"
    try:
        return decrypt(data, key), "decrypted"
    except DecryptError:
        return data, "unaligned"


def cmd_verify(args) -> int:
    key = resolve_key(args)
    with open_zip(args.pack) as zf:
        entries = [i.filename for i in zf.infolist() if not i.filename.endswith("/")]
        pattern = re.compile(args.filter) if args.filter else None
        kinds: collections.Counter = collections.Counter()
        ok = bad = unchecked = 0
        failures: list[str] = []
        for name in entries:
            if pattern and not pattern.search(name):
                continue
            payload, how = payload_for(name, zf.read(name), key, args.plain)
            kinds[how] += 1
            verdict = classify(name, payload)
            if verdict is None:
                unchecked += 1
            elif verdict:
                ok += 1
            else:
                bad += 1
                if len(failures) < args.limit:
                    failures.append(f"{name}  how={how}  head={payload[:8].hex()}")
        print(f"# {args.pack}")
        print("   obtained: " + ", ".join(f"{k}={v}" for k, v in sorted(kinds.items())))
        print(f"   payload:  ok={ok} bad={bad} not_checkable={unchecked}")
        for line in failures:
            print(f"  BAD  {line}")
    if bad:
        print("\n# decryption produced invalid payloads", file=sys.stderr)
        return 1
    return 0


def cmd_extract(args) -> int:
    key = resolve_key(args)
    pattern = re.compile(args.filter) if args.filter else None
    written = skipped = 0
    kinds: collections.Counter = collections.Counter()
    with open_zip(args.pack) as zf:
        for info in zf.infolist():
            name = info.filename
            if name.endswith("/") or (pattern and not pattern.search(name)):
                continue
            payload, how = payload_for(name, zf.read(name), key, args.plain)
            kinds[how] += 1
            target = os.path.join(args.out, *name.split("/"))
            os.makedirs(os.path.dirname(target), exist_ok=True)
            if os.path.exists(target):
                with open(target, "rb") as handle:
                    if handle.read() == payload:
                        skipped += 1
                        continue
            with open(target, "wb") as handle:
                handle.write(payload)
            written += 1
    print(f"# out={args.out} written={written} unchanged={skipped}")
    print("   obtained: " + ", ".join(f"{k}={v}" for k, v in sorted(kinds.items())))
    return 0


# ---------------------------------------------------------------------------
# voice-map
# ---------------------------------------------------------------------------
AUDIO_RE = re.compile(r"audios/([A-Za-z0-9_]+)\.ogg")
LIPSYNC_RE = re.compile(r"lipSyncs/([A-Za-z0-9_]+)\.txt")
MOTION_RE = re.compile(r"motions/([A-Za-z0-9_]+)\.motion3\.json")


def cmd_voice_map(args) -> int:
    """Pair each audio id with its lip sync and motion file from a meta.mko dump."""
    try:
        with open(args.meta, "rb") as handle:
            text = handle.read().decode("utf-8", "replace")
    except OSError as exc:
        print(f"error: cannot read {args.meta}: {exc}", file=sys.stderr)
        return 1

    entries: list[dict] = []
    current: dict = {}
    for raw_line in text.split("\n"):
        line = raw_line.strip().rstrip("*")
        audio = AUDIO_RE.search(line)
        if audio:
            if current:
                entries.append(current)
            current = {"id": audio.group(1)}
            continue
        if not current:
            continue
        lip = LIPSYNC_RE.search(line)
        if lip:
            current["lipsync"] = f"lipSyncs/{lip.group(1)}.txt"
            continue
        motion = MOTION_RE.search(line)
        if motion:
            current["motion"] = f"motions/{motion.group(1)}.motion3.json"
    if current:
        entries.append(current)

    paired = sum(1 for e in entries if "lipsync" in e and "motion" in e)
    print(f"# {args.meta}")
    print(f"audio_ids={len(entries)} fully_paired={paired}")
    for entry in entries[: args.limit]:
        print(f"  {entry['id']:<8} lip={entry.get('lipsync', '-'):<28} "
              f"motion={entry.get('motion', '-')}")
    if args.out:
        payload = {"audio_ids": len(entries), "fully_paired": paired, "entries": entries}
        os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
        with open(args.out, "w", encoding="utf-8") as handle:
            json.dump(payload, handle, ensure_ascii=False, indent=2, sort_keys=True)
            handle.write("\n")
        print(f"# wrote {args.out}")
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="servant-pack.py",
        description="List, verify and decrypt the app's encrypted servant asset pack.",
        epilog="Requires: Python 3.9+, cryptography (decryption only). "
               "The AES key is supplied at runtime and never stored in the repository.",
    )
    sub = parser.add_subparsers(dest="command", required=True)

    p = sub.add_parser("list", help="entry census of the pack (readable without a key)")
    p.add_argument("pack")
    p.add_argument("--inner", dest="member", help="operate on a zip stored inside the pack")
    p.add_argument("--filter", help="regex on entry names")
    p.add_argument("--limit", type=int, default=40)
    p.set_defaults(func=cmd_list)

    p = sub.add_parser("skins", help="check appearance directories against the app's layout rules")
    p.add_argument("pack")
    p.set_defaults(func=cmd_skins)

    p = sub.add_parser("verify", help="decrypt every entry and validate payload magic")
    p.add_argument("pack")
    p.add_argument("--key")
    p.add_argument("--key-env", default=DEFAULT_KEY_ENV)
    p.add_argument("--plain", action="append", default=["meta.mko"],
                   help="entries stored unencrypted (repeatable, default: meta.mko)")
    p.add_argument("--filter")
    p.add_argument("--limit", type=int, default=20, help="bad entries to print")
    p.set_defaults(func=cmd_verify)

    p = sub.add_parser("extract", help="decrypt entries into a directory (idempotent)")
    p.add_argument("pack")
    p.add_argument("--out", required=True)
    p.add_argument("--key")
    p.add_argument("--key-env", default=DEFAULT_KEY_ENV)
    p.add_argument("--plain", action="append", default=["meta.mko"])
    p.add_argument("--filter")
    p.set_defaults(func=cmd_extract)

    p = sub.add_parser("voice-map", help="pair audio ids with lip sync and motion files")
    p.add_argument("meta", help="path to a meta.mko voice manifest")
    p.add_argument("--out", help="write the pairing table as JSON here")
    p.add_argument("--limit", type=int, default=10)
    p.set_defaults(func=cmd_voice_map)
    return parser


def main(argv: list[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    try:
        return args.func(args)
    except SystemExit:
        raise
    except ImportError as exc:
        print(f"error: missing dependency ({exc}). Install it with "
              "`python -m pip install cryptography`.", file=sys.stderr)
        return 1
    except (OSError, zipfile.BadZipFile) as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
