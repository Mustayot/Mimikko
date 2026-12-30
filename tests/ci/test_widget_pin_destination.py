"""Manual widget rectangle evidence; no Android drag or provider acceptance."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT=Path(__file__).resolve().parents[2]
SOURCE=ROOT / "app/src/main/java/com/android/launcher3/WidgetPinDestination.java"
PROBE=ROOT / "tests/analysis/WidgetPinDestinationProbe.java.in"


class WidgetPinDestinationTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_physical_grid_bounds_and_rtl_span(self):
        with tempfile.TemporaryDirectory() as folder:
            test=Path(folder) / "WidgetPinDestinationProbe.java"
            test.write_bytes(PROBE.read_bytes())
            compiler=["java","-m","jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(compiler+["-source","8","-target","8","-d",folder,SOURCE],check=True,timeout=30)
            subprocess.run(compiler+["-cp",folder,"-d",folder,test],check=True,timeout=30)
            subprocess.run(["java","-cp",folder,"com.android.launcher3.WidgetPinDestinationProbe"],
                           check=True,timeout=30)
