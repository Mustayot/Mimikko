"""M115 disconnected actual Android confirmation/controller paths with synthetic platform peers."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT=Path(__file__).resolve().parents[2]
SRC=ROOT / "app/src/main/java/com/android/launcher3"


class WidgetPinAndroidTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_native_consent_and_allocated_id_ownership(self):
        probe=(ROOT / "tests/analysis/WidgetPinAndroidProbe.java.in").read_text(encoding="utf-8")
        for mark,path in (("DESTINATION","WidgetPinDestination.java"),("CORE","WidgetPinOwnership.java"),("STORE","WidgetPinReceiptStore.java"),
                          ("DROP","WidgetDrop.java"),("CONTROLLER","WidgetPinRequestController.java"),
                          ("ACTIVITY","dragndrop/ClassicWidgetPinActivity.java")):
            source=(SRC / path).read_text(encoding="utf-8")
            start=re.search(r"(?m)^(?:public )?final class ",source).start()
            probe=probe.replace("$"+mark,"static "+source[start:])
        with tempfile.TemporaryDirectory() as folder:
            f=Path(folder) / "WidgetPinAndroidProbe.java"
            f.write_text(probe,encoding="utf-8")
            subprocess.run(["java",str(f)],check=True,timeout=45)
