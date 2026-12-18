"""M143 controls: exact L3 frame witnesses and native ordinary action scope."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
GUIDE = ROOT / "app/src/main/java/org/mimikko/launcher"
DONOR = ROOT / "archived/decoded/res/drawable"
ATTR = "{http://schemas.android.com/apk/res/android}"


class GuideFormSurfaceTest(unittest.TestCase):
    def test_shapes_and_state_order_are_grounded_in_l3(self):
        field, checked, summary = [ET.parse(DONOR / (name + ".xml")).getroot()
                                   for name in ("kd", "k_", "f1")]
        self.assertEqual([(int(float(v.get(ATTR + "viewportWidth"))),
                           int(float(v.get(ATTR + "viewportHeight")))) for v in (field, checked, summary)],
                         [(392, 88), (392, 88), (534, 364)])
        self.assertEqual([len(v.findall(".//path")) for v in (field, checked, summary)], [1, 3, 3])
        for v in (field, checked, summary):
            self.assertEqual(v.findall(".//path")[-1].get(ATTR + "fillAlpha"), "0.24")
        self.assertEqual([(e.get(ATTR + "state_checked"), e.get(ATTR + "drawable"))
                          for e in ET.parse(DONOR / "cx.xml").getroot()],
                         [("true", "@drawable/k_"), (None, "@drawable/kd")])
        self.assertEqual(ET.parse(DONOR / "ke.xml").getroot()[0].get(ATTR + "drawable"), "@drawable/kd")
        self.assertEqual(ET.parse(DONOR / "f2.xml").getroot()[0].get(ATTR + "drawable"), "@drawable/f1")

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_native_paths_clip_and_composite_the_recorded_geometry(self):
        surface = (GUIDE / "GuideSurface.java").read_text()
        actual = surface[surface.index("final class GuideSurface"):]
        fixture = (ROOT / "tests/analysis/GuideFrameProbe.java.in").read_text()
        with tempfile.TemporaryDirectory() as folder:
            p = Path(folder) / "GuideFrameProbe.java"
            p.write_text(fixture + "\n" + actual)
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                            p, GUIDE / "GuideSurfaceGeometry.java"], check=True, timeout=25)
            subprocess.run(["java", "-cp", folder, "org.mimikko.launcher.GuideFrameProbe"],
                           check=True, timeout=20)

    def test_ordinary_navigation_keeps_native_label_and_existing_action_owner(self):
        route = (GUIDE / "FirstRun.java").read_text()
        nav = (GUIDE / "GuideNavButton.java").read_text()
        self.assertIn("art != null && guide.page() != GuidePresenter.Page.WELCOME", route)
        self.assertIn("new GuideNavButton(context, historical ? art : null, back)", route)
        self.assertIn("binding.accept(back, SystemClock.uptimeMillis())", route)
        self.assertIn("super.onDraw(canvas);", nav)
        self.assertIn("drawOrdinaryArrow(canvas);", nav)
        self.assertIn("getLayoutDirection() == LAYOUT_DIRECTION_RTL", nav)
