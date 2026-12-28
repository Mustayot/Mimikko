"""Run the P9 date/greeting owner probe in ordinary repository integrity CI."""
from pathlib import Path
import shutil
import subprocess
import sys
import unittest
from xml.etree import ElementTree

ROOT = Path(__file__).resolve().parents[2]
PROBE = ROOT / "tests/analysis/run-service-greeting-probe.py"


class ServiceHeadingTest(unittest.TestCase):
    def test_native_nested_two_face_pager_is_mounted(self):
        surface = ROOT / "app/src/main/res/layout/service_user.xml"
        heading = ElementTree.parse(surface).getroot()[0]
        self.assertEqual(heading.tag, "org.mimikko.launcher.assistant.ServiceHeadingPager")
        android = "{http://schemas.android.com/apk/res/android}"
        self.assertEqual([face.get(android + "id") for face in heading],
                         ["@+id/service_date_panel", "@+id/service_welcome_panel"])

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_retained_card_and_current_fold_geometry(self):
        subprocess.run([sys.executable, "-B", str(PROBE)], cwd=ROOT, check=True)
