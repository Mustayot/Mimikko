"""Source/asset checks for the shared P5/M252/M258 stationery contract."""
import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
RES = ROOT / "app/src/main/res"


class NotebookStationeryTest(unittest.TestCase):
    def text(self, name):
        return (PLANNER / (name + ".java")).read_text(encoding="utf-8")

    def test_color_catalog_and_default_use_frozen_reference(self):
        classic = ET.parse(ROOT / "archived/decoded/res/xml/u.xml").getroot()
        source = self.text("NotebookPaper")
        colors = re.findall(r'^\s+[A-Z]+\("(\d+)", 0xff([a-f0-9]{6}),', source, re.M)
        rows = [(row.get("id"), row.get("bgUri").split("#")[-1].lower())
                for row in classic if row.get("type") == "0" and row.get("bgUri").startswith("color://")]
        self.assertEqual(colors, rows)
        self.assertEqual(colors[0], ("10000", "ffffff"))
        self.assertIn('KEY = "letter_id"', source)
        self.assertIn('PREFERENCES = "mimikko_sp_note"', source)
        en, zh = [ET.parse(RES / kind / "notebook.xml")
                  for kind in ("values", "values-zh-rCN")]
        self.assertEqual([x.get("name") for x in en.findall("string")],
                         [x.get("name") for x in zh.findall("string")])
        for id_name, item in zip(("default", "pink", "blue"), list(classic)[:3]):
            self.assertEqual(zh.findtext(f"string[@name='book_paper_{id_name}']"), item.get("desc"))

    def test_local_grid_matches_all_and_only_type_zero_resource_pairs(self):
        reference = ROOT / "archived/decoded/res"
        rows = [r for r in ET.parse(reference / "xml/u.xml").getroot() if r.get("type") == "0"]
        self.assertEqual(len(rows), 13)
        source = self.text("NotebookPaper")
        choices = re.findall(r'^    [A-Z_]+\("(\d+)", .*?R.string.(book_paper_\w+)\)', source, re.M)
        self.assertEqual([i for i, key in choices], [r.get("id") for r in rows])
        zh = ET.parse(RES / "values-zh-rCN/notebook.xml")
        self.assertEqual([zh.findtext(f"string[@name='{key}']") for i, key in choices],
                         [r.get("desc") for r in rows])
        expected = []
        for row in rows:
            thumb = row.get("thumbUri").rsplit("/", 1)[1]
            bg = row.get("bgUri")
            if bg.startswith("color:"):
                expected.append(f"drawable/{thumb}.xml")
            else:
                expected.append(f"drawable-xxhdpi/{thumb}.png")
                expected.append(f'drawable-xxhdpi/{bg.rsplit("/", 1)[1]}.9.png')
        script = (ROOT / "app/local-classic.gradle").read_text(encoding="utf-8")
        pins = re.findall(r"'(drawable[^']*/note_[^']+)': '([a-f0-9]{64})'", script)
        self.assertEqual([p for p, digest in pins], expected)
        self.assertEqual(len(set(digest for p, digest in pins)), 23)
        self.assertIn("read('res/' + path, digest)", script)
        ordinary = ET.parse(RES / "values/notebook_art.xml")
        self.assertEqual(ordinary.findtext("array[@name='book_paper_art']/item"), "@null")

    def test_actual_mounts_and_lifetime_share_paper_without_touching_edit_storage(self):
        self.assertIn("new NotebookView(actions, notebookPage)", self.text("PlannerActivity"))
        self.assertIn("new NotebookView(actions, list, surface, shell, this::valid)", self.text("NotebookPane"))
        view = self.text("NotebookView")
        self.assertRegex(view, r"else if \(!book.searching\(\) && move == null\) \{[\s\S]*?stationery::open")
        self.assertIn("return !released && move == null && !book.searching() && page.isAttachedToWindow();", view)
        self.assertIn("page.setBackground(originalBackground);", view)
        self.assertIn("NotebookPaper.paint(settings, page);", view)
        self.assertIn("NotebookPaper.paint(NotebookPaper.preferences(activity), surface);",
                      self.text("NoteEditor"))
        self.assertIn("NotebookPaper.paint(NotebookPaper.preferences(activity), panel);",
                      self.text("TodoEditor"))
        picker = self.text("NotebookPaperPicker")
        self.assertIn("actions.privateDialog(dialog);", picker)
        self.assertIn("choice.setOnClickListener(v -> draft.choose(paper));", picker)
        self.assertRegex(picker, r"(?s)BUTTON_POSITIVE.*?actions.guard.*?!owns.getAsBoolean\(\).*?draft.confirm")
        self.assertIn("setNegativeButton(android.R.string.cancel, null)", picker)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_real_picker_blocks_stale_and_canceled_callbacks(self):
        probe = (ROOT / "tests/analysis/NotebookPaperProbe.java.in").read_text(encoding="utf-8")
        paper = self.text("NotebookPaper")
        picker = self.text("NotebookPaperPicker")
        inputs = paper[paper.index("enum NotebookPaper"):] + picker[picker.index("final class NotebookPaperPicker"):]
        names = sorted(set(re.findall(r"(?<!android\.)R\.string\.(\w+)", inputs)))
        fields = " ".join(f"static final int {name} = {i};" for i, name in enumerate(names, 1))
        probe = probe.replace("$RESOURCES", "static class R { static class array { static final int book_paper_art = 0; } static class string {" + fields + "} }")
        probe = probe.replace("$PAPER", paper[paper.index("enum NotebookPaper"):])
        probe = probe.replace("$PICKER", picker[picker.index("final class NotebookPaperPicker"):])
        probe = probe.replace("android.R.string.cancel", "30").replace("android.R.string.ok", "31")
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "NotebookPaperProbe.java"
            path.write_text(probe, encoding="utf-8")
            subprocess.run(["java", str(path)], check=True, timeout=30)
