"""Test the real offline M234 day, rotation and bounded state record without Android."""
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class WallpaperSlotsTest(unittest.TestCase):
    def test_source_backed_decks_roundtrip_without_side_effect(self):
        model = APP / "WallpaperSlots.java"
        self.assertTrue(model.is_file(), "M234 does not yet have a local weekly/rotating slot model")
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp, "WallpaperSlotsProbe.java")
            probe.write_bytes((ROOT / "tests/analysis/WallpaperSlotsProbe.java.in").read_bytes())
            javac = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(javac + ["-source", "8", "-target", "8", "-Xlint:-options",
                                    "-d", tmp, model, probe], check=True, timeout=30)
            result = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperSlotsProbe"],
                                    check=True, text=True, capture_output=True, timeout=30)
            self.assertIn("22 controls passed", result.stdout)

    def test_transactional_app_private_store_and_apply_receipt(self):
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp, "WallpaperSlotStoreProbe.java")
            probe.write_bytes((ROOT / "tests/analysis/WallpaperSlotStoreProbe.java.in").read_bytes())
            javac = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(javac + ["-source", "8", "-target", "8", "-Xlint:-options",
                                    "-d", tmp, APP / "WallpaperSlots.java",
                                    APP / "WallpaperSlotStore.java", probe], check=True, timeout=30)
            result = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperSlotStoreProbe", tmp],
                                    check=True, text=True, capture_output=True, timeout=30)
            self.assertIn("23 controls passed", result.stdout)
