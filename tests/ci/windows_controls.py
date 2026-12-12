"""Exercise real comparator and provisioning exits on synthetic inputs only."""

import sys
import unittest
import warnings
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/verification"))
import ci


class LegacyControls(unittest.TestCase):
    def setUp(self):
        ci.CACHE.mkdir(parents=True, exist_ok=True)
        temp = TemporaryDirectory(dir=ci.CACHE)
        self.addCleanup(temp.cleanup)
        self.directory = Path(temp.name)

    def archive(self, name, entries):
        path = self.directory / name
        with ZipFile(path, "w") as apk, warnings.catch_warnings():
            warnings.filterwarnings("ignore", "Duplicate name:")
            for key, value in entries:
                apk.writestr(key, value)
        return str(path)

    def test_payload_identity(self):
        original = [("asset", b"a"), ("META-INF/services/api", b"one")]
        reference = self.archive("ref.zip", original)
        cases = [
            (original + [("META-INF/TEST.SF", b"sig")], "Expected", 0),
            (original + [("META-INF/TEST.SF", b"sig")], "Strict", 2),
            (original + [("ASSET", b"a")], "Expected", 2),
            (original + [original[0]], "Expected", 1),
            ([original[0], ("META-INF/services/api", b"two")], "Ignore", 2),
        ]
        for entries, policy, expected in cases:
            with self.subTest(policy=policy, expected=expected):
                candidate = self.archive("candidate.zip", entries)
                ci.powershell("tools/build/verify-build.ps1", "-ReferenceApk", reference,
                              "-CandidateApk", candidate, "-SignaturePolicy", policy, expected=expected)

    def test_corrupt_cached_jar_is_rejected_offline(self):
        (self.directory / "apktool-2.9.3.jar").write_bytes(b"not a jar")
        result = ci.powershell("tools/build/provision-toolchain.ps1", "-CacheDir",
                               str(self.directory), "-BuildOnly", "-Check", expected=1)
        self.assertIn("apktool.status=PRESENT-BAD-HASH", result)
        self.assertNotIn("uber-apk-signer", result)


if __name__ == "__main__":
    unittest.main()
