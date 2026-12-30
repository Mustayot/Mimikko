"""M115 accepted widget-pin allocation/receipt ownership WIP, no Android consent test."""
from pathlib import Path
import subprocess
import tempfile
import unittest
import shutil

ROOT = Path(__file__).resolve().parents[2]
CORE = ROOT / "app/src/main/java/com/android/launcher3/WidgetPinOwnership.java"
PROBE = ROOT / "tests/analysis/WidgetPinOwnershipProbe.java.in"


class WidgetPinOwnershipTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_allocation_handoff_and_worker_disposition(self):
        with tempfile.TemporaryDirectory() as folder:
            test = Path(folder) / "WidgetPinOwnershipProbe.java"
            test.write_bytes(PROBE.read_bytes())
            compiler = ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(compiler + ["-source", "8", "-target", "8", "-d", folder, CORE, CORE.with_name("WidgetPinDestination.java")],
                           check=True, timeout=30)
            subprocess.run(compiler + ["-cp", folder, "-d", folder, test], check=True, timeout=30)
            subprocess.run(["java", "-cp", folder, "com.android.launcher3.WidgetPinOwnershipProbe"],
                           check=True, timeout=30)
