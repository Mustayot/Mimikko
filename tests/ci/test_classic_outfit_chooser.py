"""M127 donor toolbar and exact local draft/owner behavior with Android-signature peers."""
from pathlib import Path
import re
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
        smali = (ROOT / "archived/decoded/smali_classes2/com/mimikko/servant/function/appearance"
                 / "AppearanceListActivity.smali").read_text(encoding="utf-8")
        self.assertIn("GridLayoutManager;-><init>", smali)
        self.assertIn("RecyclerView;->setAdapter", smali)
        self.assertIn("AppearanceListAdapter;->notifyDataSetChanged", smali)
        self.assertNotRegex(donor, r"\b(scrollToPosition|smoothScrollToPosition|setSelection)\(")
        self.assertNotRegex(smali, r"->(scrollToPosition|smoothScrollToPosition|setSelection)\(")
        self.assertIn("grid.setNumColumns(3)", candidate)
        self.assertIn("id) -> pick.checkRow(position)", candidate)

    def test_forced_white_outfit_panel_overrides_dark_launcher_ink_and_states(self):
        res = ROOT / "app/src/main/res"
        ns = "{http://schemas.android.com/apk/res/android}"
        panel = ET.parse(res / "layout/classic_outfit_chooser.xml").getroot()
        self.assertEqual(panel.get(ns + "background"), "@android:color/white")
        back, save, title = panel[0]
        for item in (back, save):
            self.assertEqual(item.get(ns + "background"), "@drawable/classic_outfit_action_feedback")
            self.assertEqual(item.get(ns + "backgroundTint"), "@null")
        source = (SRC / "ClassicOutfitGrid.java").read_text(encoding="utf-8")
        self.assertIn("grid.setSelector(R.drawable.classic_outfit_action_feedback)", source)
        self.assertIn("grid.setDrawSelectorOnTop(true)", source)
        self.assertIn("mark.setImageResource(R.drawable.classic_outfit_choice_indicator)", source)
        self.assertNotIn("new RadioButton(context)", source)
        label = "#" + re.search(r"label\.setTextColor\(0xff([0-9a-f]{6})\);", source).group(1)
        feedback = ET.parse(res / "drawable/classic_outfit_action_feedback.xml").getroot()
        self.assertEqual(feedback[0].get(ns + "state_enabled"), "false")
        self.assertEqual(feedback[1].get(ns + "state_pressed"), "true")
        self.assertEqual(feedback[2].get(ns + "state_focused"), "true")
        self.assertEqual(feedback[-1].get(ns + "drawable"), "@android:color/transparent")
        markers = ET.parse(res / "drawable/classic_outfit_choice_indicator.xml").getroot()
        self.assertEqual(markers[0].get(ns + "state_checked"), "true")
        self.assertEqual([len(list(item.iter("path"))) for item in markers], [3, 2])
        self.assertEqual([item[0][0].get(ns + "fillColor") for item in markers], ["#ffffff", "#ffffff"])

        def rgb(value):
            return tuple(int(value[i:i + 2], 16) / 255 for i in (1, 3, 5))

        def blend(value, surface):
            alpha = int(value[1:3], 16) / 255
            return tuple(alpha * fg + (1 - alpha) * bg for fg, bg in zip(rgb("#" + value[3:]), surface))

        def luminance(srgb):
            linear = [v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4 for v in srgb]
            return sum(x * w for x, w in zip(linear, (0.2126, 0.7152, 0.0722)))

        def contrast(a, b):
            light, dark = sorted((luminance(a), luminance(b)), reverse=True)
            return (light + 0.05) / (dark + 0.05)

        white = rgb("#ffffff")
        paints = [item[0][1].get(ns + "strokeColor") for item in markers]
        self.assertEqual(markers[0][0][2].get(ns + "fillColor"), paints[0])
        self.assertNotEqual(paints[0], paints[1])
        state_overlays = ["#00333333", *[n.get(ns + "color") for n in feedback.iter("solid")]]
        # The explicit white panel and marker plate resolve without either raw Launcher theme.
        for launcher_text in ("#333333", "#ffffff"):
            for overlay in state_overlays:
                for color in (back.get(ns + "tint"), save.get(ns + "textColor"), title.get(ns + "textColor"), label):
                    with self.subTest(launcher_text=launcher_text, overlay=overlay, ink=color):
                        self.assertGreaterEqual(contrast(blend(overlay, rgb(color)), blend(overlay, white)), 4.5)
                for color in paints:
                    self.assertGreaterEqual(contrast(blend(overlay, rgb(color)), blend(overlay, white)), 3)

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_absent_cover_keeps_original_square_and_selection_marker(self):
        ns = "{http://schemas.android.com/apk/res/android}"
        donor = ET.parse(ROOT / "archived/decoded/res/layout/gu.xml").getroot()
        self.assertEqual(donor[0].get("{http://schemas.android.com/apk/res-auto}rb"), "1.0")
        self.assertEqual(donor[1].get(ns + "layout_width"), "13.0dip")
        self.assertEqual(donor[1].get(ns + "layout_height"), "13.0dip")
        self.assertEqual(donor[1].get(ns + "layout_marginBottom"), "7.0dip")
        self.assertEqual(donor[1].get(ns + "layout_marginEnd"), "7.0dip")
        ratio = (ROOT / "reference/source/com/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView.java"
                 ).read_text(encoding="utf-8")
        self.assertIn("setMeasuredDimension(size, (int) (size * this.chI))", ratio)
        grid = (SRC / "ClassicOutfitGrid.java").read_text(encoding="utf-8")
        probe = (ROOT / "tests/analysis/ClassicOutfitCardGeometryProbe.java.in").read_text(encoding="utf-8")
        dp = grid[grid.index("    private static int dp("):grid.index("    @Override public int getCount()")]
        card = grid[grid.index("    private static final class Card"):grid.rindex("\n}")]
        with tempfile.TemporaryDirectory() as work:
            java = Path(work) / "ClassicOutfitCardGeometryProbe.java"
            java.write_text(probe.replace("$DP", dp).replace("$CARD", card), encoding="utf-8")
            subprocess.run(["java", str(java)], check=True, timeout=30)

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_back_rejection_and_exact_original_trial_owner(self):
        home = (SRC / "HomeCompanion.java").read_text(encoding="utf-8")
        wardrobe = (SRC / "ClassicWardrobe.java").read_text(encoding="utf-8")
        chooser = (SRC / "ClassicOutfitChooser.java").read_text(encoding="utf-8")
        grid = (SRC / "ClassicOutfitGrid.java").read_text(encoding="utf-8")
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
        fixture = fixture.replace("$GRID", "    static " + grid[grid.index("final class "):
                                                               grid.index("    /** gu:")].rstrip())
        fixture = fixture.replace("$CARD_STATE", grid[grid.index("        @Override public void setChecked("):
                                                     grid.rindex("    }")].rstrip())
        with tempfile.TemporaryDirectory() as work:
            java = Path(work) / "ClassicOutfitChooserProbe.java"
            java.write_text(fixture, encoding="utf-8")
            subprocess.run(["java", str(java)], check=True, timeout=30)
