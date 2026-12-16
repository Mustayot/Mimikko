from pathlib import Path
from xml.etree import ElementTree as ET
import unittest

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
A = "{http://schemas.android.com/apk/res/android}"


class NotebookOperationsTest(unittest.TestCase):
    def test_persistent_move_surface_in_both_hosts(self):
        source = (PLANNER / "NotebookView.java").read_text()
        self.assertIn("scroll.addView(rows)", source)
        self.assertIn("page.addView(scroll,", source)
        self.assertIn("page.addView(bar)", source)
        self.assertNotIn("scroll.addView(bar)", source)
        self.assertNotIn("scroll.addView(list)", (PLANNER / "NotebookPane.java").read_text())
        self.assertIn("setContentView(notebookPage)", (PLANNER / "PlannerActivity.java").read_text())

    def test_original_p5_move_order_extent_and_strings(self):
        res = ROOT / "app/src/main/res"
        source = ROOT / "archived/decoded/res"
        old = ET.parse(source / "layout/f1.xml").getroot()[1]
        new = ET.parse(res / "layout/notebook_move.xml").getroot()
        zh = ET.parse(res / "values-zh-rCN/notebook_folders.xml").getroot()
        original = ET.parse(source / "values/strings.xml").getroot()
        self.assertEqual(len(new), 3)
        for a, b in zip(old, new):
            for key in ("layout_weight", "paddingTop", "paddingBottom", "layout_marginTop",
                        "layout_marginBottom", "gravity", "layout_width"):
                expected = a.get(A + key, "").replace(".0dip", "dp").removesuffix(".0")
                self.assertEqual(b.get(A + key, ""), expected)
            if a.get(A + "text"):
                key = a.get(A + "text").split("/")[1]
                name = b.get(A + "text").split("/")[1]
                self.assertEqual(zh.findtext(f"string[@name='{name}']"),
                                 original.findtext(f"string[@name='{key}']"))
        for key, name in (("v5", "book_folder_move"), ("v6", "book_folder_rename")):
            self.assertEqual(zh.findtext(f"string[@name='{name}']"),
                             original.findtext(f"string[@name='{key}']"))
