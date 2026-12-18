"""M127 donor toolbar and exact local draft/owner behavior with Android-signature peers."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/org/mimikko/launcher/companion"


class ClassicOutfitChooserTest(unittest.TestCase):
    def test_toolbar_and_grid_keep_the_donor_actions(self):
        ns = "{http://schemas.android.com/apk/res/android}"
        panel = ET.parse(ROOT / "app/src/main/res/layout/classic_outfit_chooser.xml").getroot()
        toolbar, body = panel
        original = ET.parse(ROOT / "archived/decoded/res/layout/db.xml").getroot()
        self.assertEqual(toolbar.get(ns + "minHeight"),
                         original.get(ns + "minHeight").replace("?f", "?android:attr/actionBarSize"))
        back, save, title = toolbar
        self.assertEqual(back.get(ns + "layout_alignParentStart"), "true")
        self.assertEqual(save.get(ns + "layout_alignParentEnd"), "true")
        self.assertEqual(save.get(ns + "text"), "@string/classic_wardrobe_save")
        self.assertEqual(title.get(ns + "layout_toEndOf"), "@id/classic_outfit_back")
        self.assertEqual(title.get(ns + "layout_toStartOf"), "@id/classic_outfit_save")
        self.assertEqual(body.get(ns + "layout_weight"), "1")
        labels = ET.parse(ROOT / "app/src/main/res/values-zh-rCN/classic_outfit_chooser.xml")
        self.assertEqual(labels.findtext("string[@name='classic_outfit_chooser_title']"), "更换服装")
        candidate = (SRC / "ClassicOutfitGrid.java").read_text(encoding="utf-8")
        donor = (ROOT / "reference/source/com/mimikko/servant/function/appearance/AppearanceListActivity.java"
                 ).read_text(encoding="utf-8")
        self.assertIn("new GridLayoutManager(this, 3)", donor)
        self.assertIn("b(b.n.save, new View.OnClickListener()", donor)
        self.assertIn("grid.setNumColumns(3)", candidate)
        self.assertIn("id) -> pick.checkRow(position)", candidate)

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_back_rejection_and_exact_original_trial_owner(self):
        home = (SRC / "HomeCompanion.java").read_text(encoding="utf-8")
        wardrobe = (SRC / "ClassicWardrobe.java").read_text(encoding="utf-8")
        chooser = (SRC / "ClassicOutfitChooser.java").read_text(encoding="utf-8")
        fixture = (ROOT / "tests/analysis/ClassicOutfitChooserProbe.java.in").read_text(encoding="utf-8")

        def method(marker: str) -> str:
            start = home.index(marker)
            return home[start:home.index("\n    }", start) + len("\n    }")]

        fixture = fixture.replace("$HOME", "\n".join(method(signature) for signature in (
            "    private void openOutfits(", "    private boolean ownsWardrobeDialog(",
            "    private void showWardrobeDialog(")))
        fixture = fixture.replace("$PICK", wardrobe[wardrobe.index("    static final class OutfitPick"):
                                                   wardrobe.index("    private String record(")])
        fixture = fixture.replace("$CHOOSER", "static " + chooser[chooser.index("final class "):])
        with tempfile.TemporaryDirectory() as work:
            java = Path(work) / "ClassicOutfitChooserProbe.java"
            java.write_text(fixture, encoding="utf-8")
            subprocess.run(["java", str(java)], check=True, timeout=30)
