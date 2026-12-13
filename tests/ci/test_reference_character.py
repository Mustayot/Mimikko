"""L1/L3 launcher input records only. Never open an APK member or nested container."""

from collections import Counter
import hashlib
from pathlib import Path
import sys
import unittest
from unittest.mock import patch
from zipfile import ZipFile, ZipInfo

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/verification"))
import ci


L1 = "upstream/official-2.7.6.apk"
PREFIX = "assets/servants/"
# L3 ServantInitUtils and bkw; sizes from the tracked directory records.
PACKAGE = PREFIX + "acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip"
EXPECTED = {
    PACKAGE: 49705224,
    PREFIX + "servant_model.hitarea.json": 976,
    PREFIX + "servant_model.physics.json": 5136,
}
NATIVE = {"armeabi-v7a": 5, "x86": 5}


def bounded_records(infos):
    records = {}
    libraries = set()
    for info in infos:
        path = info.filename
        if info.is_dir():
            continue
        if path.startswith(PREFIX):
            ci.require(path == info.orig_filename and path in EXPECTED and path not in records,
                       "Unexpected or ambiguous character record")
            ci.require(info.file_size == EXPECTED[path], "Character record size differs")
            records[path] = (info.CRC, info.compress_type, info.compress_size)
        if path.startswith("lib/") and path.endswith(".so"):
            ci.require(path == info.orig_filename and len(path.split("/")) == 3
                       and path not in libraries, "Ambiguous native library record")
            libraries.add(path)
    ci.require(records.keys() == EXPECTED.keys(), "Missing character record")
    ci.require(Counter(path.split("/")[1] for path in libraries) == NATIVE,
               "Native ABI or library count differs")
    return records, libraries


def pinned(track):
    apk = ci.ROOT / track
    with apk.open("rb") as source:
        digest = hashlib.sha256()
        for chunk in iter(lambda: source.read(1024 * 1024), b""):
            digest.update(chunk)
        ci.require(digest.hexdigest() == ci.APK_HASHES[track], "Unpinned APK; inspection stopped")
        source.seek(0)
        with ZipFile(source) as package:
            return bounded_records(package.infolist())


def compare(left, right):
    official, libs = left
    patched, other = right
    ci.require(libs == other, "Native library paths differ")
    ci.require(all(official[name][0] == patched[name][0] for name in EXPECTED),
               "Outer character CRC fields differ")
    return tuple((official[name][1] == patched[name][1], official[name][2] == patched[name][2])
                 for name in EXPECTED)


class CharacterRecords(unittest.TestCase):
    def test_outer_records(self):
        with patch.object(ZipFile, "open", side_effect=AssertionError("Member access forbidden")):
            flags = compare(pinned(L1), pinned(ci.BASELINE))
        for label, (method, size) in zip(("initializer", "hit fallback", "physics fallback"), flags):
            print(f"L1/L3 {label}: same compression method={method}, same packed size={size}")
        print("L1/L3: three character paths, sizes and CRC fields agree;"
              f" {flags.count((True, True))}/3 matching compression method and packed size;"
              " same five library paths per ABI (armeabi-v7a, x86)")

    def test_reject_ambiguous_or_changed_records(self):
        def record(path, size):
            info = ZipInfo(path)
            info.file_size = info.compress_size = size
            info.CRC = 1
            return info

        entries = [record(path, size) for path, size in EXPECTED.items()]
        entries.extend(record(f"lib/{abi}/{i}.so", 1)
                       for abi, count in NATIVE.items() for i in range(count))
        positive = bounded_records(entries)
        self.assertEqual(compare(positive, bounded_records(reversed(entries))), ((True, True),) * 3)
        for bad in (entries[1:], entries[:-1], entries + entries[:1], entries + entries[-1:],
                    entries + [record(PREFIX + "unknown", 1)],
                    entries + [record("lib/arm64-v8a/extra.so", 1)],
                    [record(entries[0].filename, 1)] + entries[1:]):
            with self.assertRaises(SystemExit):
                bounded_records(bad)
        entries[1].compress_size -= 1
        self.assertEqual(compare(positive, bounded_records(entries))[1], (True, False))
        entries[1].CRC ^= 1
        with self.assertRaises(SystemExit):
            compare(positive, bounded_records(entries))
