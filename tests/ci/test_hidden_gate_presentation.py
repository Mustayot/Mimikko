"""Check M84 donor presentation anchors using synthetic geometry, without app data."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"
DONOR = ROOT / "archived/decoded/res"
ANDROID = "{http://schemas.android.com/apk/res/android}"
APP = "{http://schemas.android.com/apk/res-auto}"


class HiddenGatePresentationTest(unittest.TestCase):
    def test_reviewed_donor_geometry_and_existing_window_binding(self):
        original = ET.parse(DONOR / "layout/a5.xml").getroot()
        view = next(child for child in original if child.tag.endswith("UltimatePatternView"))
        self.assertEqual([view.get(APP + key) for key in ("x_", "xa", "xc", "xe", "ll")],
                         ["3", "4", "40.0dip", "27.0sp", "3:4"])
        dots = next(child for child in original if child.tag.endswith("DotsContainer"))
        self.assertEqual(dots.get(ANDROID + "layout_height"), "14.0dip")
        for name in ("ad", "ae"):
            shape = ET.parse(DONOR / "drawable" / (name + ".xml")).getroot()
            self.assertEqual(shape.get(ANDROID + "shape"), "oval")
            self.assertEqual(shape.find("size").get(ANDROID + "width"), "12.0dip")
        add = ET.parse(ROOT / "app/src/main/res/drawable/hidden_gate_add.xml").getroot()
        self.assertEqual(add.get(ANDROID + "width"), "20dp")
        self.assertEqual(add.get(ANDROID + "height"), "20dp")
        ui = (SRC / "HiddenAppsUi.java").read_text(encoding="utf-8")
        show = ui[ui.index("    void show()"):ui.index("    void dismiss()")]
        self.assertLess(show.index("FLAG_SECURE"), show.index("opened.show()"))
        self.assertIn("new HiddenGateChrome.Dots(home)", ui)
        self.assertIn("if (dots != null) dots.count(used)", ui)
        self.assertIn("if (shown == surface && dialog != null) action.run()", ui)
        self.assertIn("originalArt ? actionIcon : R.drawable.hidden_gate_add", ui)
        chrome = (SRC / "HiddenGateChrome.java").read_text(encoding="utf-8")
        self.assertIn("HiddenGateGeometry.dotCount(value)", chrome)
        self.assertNotIn("WallpaperManager", chrome)
        self.assertNotRegex(chrome, re.compile(r"HiddenApp(?:Session|Credential|Picker)"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_measured_slots_counts_and_magnification_are_bounded(self):
        source = ROOT / "tests/analysis/HiddenGateGeometryProbe.java.in"
        with tempfile.TemporaryDirectory(prefix="m84-presentation-") as tmp:
            probe = Path(tmp) / "HiddenGateGeometryProbe.java"
            probe.write_bytes(source.read_bytes())
            java = shutil.which("java")
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            str(SRC / "HiddenGateGeometry.java"), str(probe)], check=True, timeout=30)
            check = subprocess.run([java, "-cp", tmp, "com.android.launcher3.HiddenGateGeometryProbe"],
                                   capture_output=True, text=True, check=True, timeout=30)
            self.assertIn("M84 presentation controls passed", check.stdout)
