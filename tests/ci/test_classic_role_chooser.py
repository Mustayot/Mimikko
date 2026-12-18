"""M124 donor presentation and installed-only chooser against native-signature host peers."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher/companion"


class ClassicRoleChooserTest(unittest.TestCase):
    def test_donor_toolbar_and_installed_row_shape(self):
        native = ROOT / "app/src/main/res/layout"
        donor = ROOT / "archived/decoded/res/layout"
        ns = "{http://schemas.android.com/apk/res/android}"
        panel = ET.parse(native / "classic_role_chooser.xml").getroot()
        toolbar, scroller = panel
        self.assertEqual([v.tag for v in panel], ["FrameLayout", "ScrollView"])
        original_toolbar = ET.parse(donor / "db.xml").getroot()
        original_list = ET.parse(donor / "bi.xml").getroot()
        self.assertEqual(toolbar.get(ns + "minHeight"),
                         original_toolbar.get(ns + "minHeight").replace("?f", "?android:attr/actionBarSize"))
        self.assertEqual(toolbar[0].get(ns + "layout_gravity"), "start|center_vertical")
        self.assertEqual(toolbar[1].get(ns + "text"), "@string/classic_role_chooser_title")
        self.assertEqual(toolbar[1].get(ns + "textSize"), "16sp")
        self.assertEqual(scroller.get(ns + "overScrollMode"), original_list.get(ns + "overScrollMode"))
        row = ET.parse(native / "classic_role_candidate.xml").getroot()
        original_row = ET.parse(donor / "gv.xml").getroot()
        self.assertEqual(row.get(ns + "minHeight"), original_row.get(ns + "layout_height").replace(".0dip", "dp"))
        self.assertEqual([v.tag for v in row], ["TextView", "Button"])
        self.assertEqual(row[0].get(ns + "textSize"), original_row[1][0][0].get(ns + "textSize").replace(".0sp", "sp"))
        self.assertEqual(row[1].get(ns + "minWidth"), original_row[2].get(ns + "layout_width").replace(".0dip", "dp"))
        self.assertEqual(row[1].get(ns + "minHeight"), "48dp")
        labels = ET.parse(ROOT / "app/src/main/res/values-zh-rCN/classic_wardrobe.xml")
        self.assertEqual(labels.findtext("string[@name='classic_role_chooser_title']"), "助手切换")

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_installed_owner_and_private_selection(self):
        probe = (ROOT / "tests/analysis/ClassicRoleChooserProbe.java.in").read_text(encoding="utf-8")

        def nested(name):
            text = (SOURCE / (name + ".java")).read_text(encoding="utf-8")
            if name == "ClassicWardrobeEntry":
                return text[text.index("public interface ClassicWardrobeEntry"):]
            text = text[text.index("final class "):]
            if name == "ClassicWardrobe":
                text = re.sub(r"\bRow\b", "ClassicWardrobeEntry.Row", text)
            return "static " + text

        actors = ["ClassicRoleChooser", "ClassicWardrobe", "ClassicWardrobeEntry",
                  "ClassicAppearance", "ClassicVoiceProfile"]
        with tempfile.TemporaryDirectory() as tmp:
            source = Path(tmp) / "ClassicRoleChooserProbe.java"
            source.write_text(probe.replace("$OWNERS", "\n".join(map(nested, actors))), encoding="utf-8")
            subprocess.run(["java", str(source)], check=True, timeout=30)
