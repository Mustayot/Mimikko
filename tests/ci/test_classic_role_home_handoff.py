"""Exercise the actual Home status action without Android, private assets, or a renderer."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

from test_classic_foreground_input import COM, ROOT, method


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicRoleHomeHandoffTest(unittest.TestCase):
    def test_real_status_and_owned_home_action(self):
        home = (COM / "HomeCompanion.java").read_text(encoding="utf-8")
        status = (COM / "ClassicWardrobeStatus.java").read_text(encoding="utf-8")
        text = (ROOT / "tests/analysis/ClassicRoleHomeHandoffProbe.java.in").read_text(encoding="utf-8")
        code = "\n".join(method(home, marker) for marker in (
            "private boolean awaitingRoleHome(", "private void returnToClassicHome(",
            "private boolean ownsWardrobeStatusAction(",
            "private ClassicWardrobeStatus.Status currentWardrobeStatus(",
            "private void refreshWardrobeStatus(", "private void wardrobeStatusAction("))
        self.assertIn("button -> wardrobeStatusAction(dialog, row, button)", home)
        code += ("\n" + status[status.index("final class ClassicWardrobeStatus"):])
        with tempfile.TemporaryDirectory() as out:
            probe = Path(out) / "ClassicRoleHomeHandoffProbe.java"
            probe.write_text(text.replace("// ACTUAL_HOME_AND_STATUS", code), encoding="utf-8")
            subprocess.run(["java", str(probe)], check=True, timeout=30)

    def test_distinct_safe_labels_in_both_locales(self):
        base = ROOT / "app/src/main/res"
        names = ["classic_wardrobe_" + key for key in (
            "unconfigured", "unchecked", "missing", "error", "home_required", "ready",
            "check", "retry", "return_home")]
        for values in ("values", "values-zh-rCN"):
            resources = ET.parse(base / values / "classic_wardrobe.xml")
            labels = [resources.findtext("string[@name='" + name + "']") for name in names]
            self.assertTrue(all(labels))
            self.assertEqual(len(labels), len(set(labels)))
            for label in labels:
                self.assertNotIn("/", label)
                self.assertNotIn(".properties", label)
