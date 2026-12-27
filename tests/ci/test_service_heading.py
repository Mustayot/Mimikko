"""Run the P9 date/greeting owner probe in ordinary repository integrity CI."""
from pathlib import Path
import shutil
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[2]
PROBE = ROOT / "tests/analysis/run-service-greeting-probe.py"


class ServiceHeadingTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_retained_card_and_current_fold_geometry(self):
        subprocess.run([sys.executable, "-B", str(PROBE)], cwd=ROOT, check=True)
