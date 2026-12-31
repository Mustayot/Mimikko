"""Exercise the exact M234 checked-state listener with Switch and window doubles."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"


class WallpaperCheckedSwitchTest(unittest.TestCase):
    def test_checked_only_drag_persists_and_preserves_confirmed_state(self):
        source = (SRC / "WallpaperSlotsActivity.java").read_text(encoding="utf-8")

        def method(marker):
            start = source.index(marker)
            return source[start:source.index("\n    }", start) + len("\n    }")]

        if "private void bindOwnedSwitch(" not in source:
            self.fail("native thumb drag has no checked-state listener owner")
        deck = method("    private void deck(")
        self.assertIn("bindDeckHeader(snapshot, mode, name);", deck)
        header = method("    private void bindDeckHeader(")
        self.assertIn("bindOwnedSwitch(select, snapshot", header)
        self.assertNotIn("select.setOnClickListener", header)
        activity = "\n".join(method(mark) for mark in (
            "    private void automation(", "    private void bindOwnedSwitch("))
        body = (ROOT / "tests/analysis/WallpaperSwitchProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory(prefix="wallpaper-switch-") as tmp:
            probe = Path(tmp) / "WallpaperSwitchProbe.java"
            probe.write_text(body.replace("$ACTIVITY", activity), encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-d", tmp, str(SRC / "WallpaperSlots.java"),
                            str(SRC / "WallpaperImageFormat.java"), str(SRC / "WallpaperSlotStore.java"), str(probe)], check=True, timeout=30)
            ran = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperSwitchProbe", tmp],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(0, ran.returncode, ran.stderr)
            self.assertIn("later rotation denial passed", ran.stdout)
