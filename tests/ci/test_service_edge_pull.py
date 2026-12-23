"""Run the focused P9 edge ownership probe in the existing Python CI job."""
from pathlib import Path
import shutil
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[2]
PROBE = ROOT / "tests/analysis/run-service-edge-pull-probe.py"


class ServiceEdgePullTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_dispatch_at_edges_and_during_interrupted_settle(self):
        subprocess.run([sys.executable, "-B", str(PROBE)], check=True)
