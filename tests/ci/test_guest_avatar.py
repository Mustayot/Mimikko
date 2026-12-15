"""Actual app-private guest avatar record, using only synthetic test stills."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
STORAGE = ROOT / "app/src/main/java/org/mimikko/launcher/GuestAvatarStore.java"


class GuestAvatarTest(unittest.TestCase):
    def test_owned_snapshot_and_square_png_boundaries(self):
        self.assertTrue(STORAGE.is_file(), "M213 has no isolated local guest avatar record")
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp, "GuestAvatarStoreProbe.java")
            probe.write_bytes((ROOT / "tests/analysis/GuestAvatarStoreProbe.java.in").read_bytes())
            compile_result = subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                                            "-d", tmp, STORAGE, probe], capture_output=True, text=True)
            self.assertEqual(compile_result.returncode, 0, compile_result.stderr)
            result = subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.GuestAvatarStoreProbe", tmp],
                                    text=True, capture_output=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("20 host controls passed", result.stdout)
