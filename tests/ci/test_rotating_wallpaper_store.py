"""Run exact local M234 rotation storage/effect code against a synthetic system edge."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"


class RotatingWallpaperStoreTest(unittest.TestCase):
    def test_real_state_private_store_and_acknowledgement(self):
        javac = shutil.which("javac")
        java = shutil.which("java")
        compiler = [javac] if javac else [java, "-m", "jdk.compiler/com.sun.tools.javac.Main"]
        with tempfile.TemporaryDirectory(prefix="m234-rotation-") as tmp:
            probe = Path(tmp) / "WallpaperRotatingStoreProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/WallpaperRotatingStoreProbe.java.in").read_bytes())
            subprocess.run([*compiler, "-d", tmp, str(SRC / "WallpaperSlots.java"),
                            str(SRC / "WallpaperImageFormat.java"), str(SRC / "WallpaperSlotStore.java"), str(probe)], check=True)
            subprocess.run([java, "-cp", tmp, "com.android.launcher3.WallpaperRotatingStoreProbe",
                            tmp], check=True)
