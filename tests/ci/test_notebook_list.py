"""Check the scoped P5 list restoration; no Android or paired-reference claims."""
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
RES = ROOT / "app/src/main/res"


class NotebookListTest(unittest.TestCase):
    def test_original_bindings_and_ordinary_boundary(self):
        archived = ROOT / "archived/decoded/res"
        script = (ROOT / "app/local-classic.gradle").read_text(encoding="utf-8")
        section = script.split("def listArt = [", 1)[1].split("]", 1)[0]
        pins = re.findall(r"'(\w+)': '([0-9a-f]{64})'", section)
        self.assertEqual([key for key, _ in pins], ["iq", "ir", "io", "ip", "in", "iz", "j0", "hf"])
        for key, digest in pins:
            self.assertEqual(hashlib.sha256((archived / "drawable" / (key + ".xml")).read_bytes()).hexdigest(),
                             digest)
        raw = (archived / "raw/g.json").read_bytes()
        self.assertIn(hashlib.sha256(raw).hexdigest(), script)
        presets = json.loads(raw.decode("utf-8"))
        self.assertEqual([r["id"] for r in presets], [-100, -101, -102, -11])
        note = presets[-1]
        self.assertEqual((note["flag"], note["type"], note["parentId"]), (27, 0, -200))
        self.assertEqual(note["updateTime"], 1538308843192)
        ordinary = ET.parse(RES / "values/notebook_list.xml").getroot()
        self.assertEqual(len(ordinary.find("string-array[@name='book_introduction']")), 0)
        self.assertEqual(ordinary.findtext("array[@name='book_list_art']/item"), "@null")
        self.assertIn("classic_note_thumb_letter_0", script)
        self.assertNotIn(note["title"], script)
        android = "{http://schemas.android.com/apk/res/android}"
        gh = ET.parse(archived / "layout/gh.xml").getroot()
        row = ET.parse(RES / "layout/notebook_row.xml").getroot()
        for original, restored, fields in (
                (gh[0], row[0], ["layout_width", "layout_height", "layout_margin", "scaleType"]),
                (gh[1][0], row[1][0], ["textSize", "textColor", "maxLines", "ellipsize"]),
                (gh[1][1], row[1][1], ["textSize", "textColor", "layout_marginTop"]),
                (gh[-1], row[-1], ["paddingStart", "paddingEnd", "tint"])):
            for key in fields:
                expected = original.attrib[android + key].replace(".0dip", "dp").replace(".0sp", "sp")
                self.assertEqual(expected, restored.attrib[android + key])

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_live_rows_navigation_and_intro_owner(self):
        template = (ROOT / "tests/analysis/NotebookListProbe.java.in").read_text(encoding="utf-8")
        view = (PLANNER / "NotebookView.java").read_text(encoding="utf-8")
        intro = (PLANNER / "NotebookIntroduction.java").read_text(encoding="utf-8")
        methods = []
        for signature in ("private void refreshRows()", "private void folderRow(",
                          "private String count(", "private void category(", "private boolean current(",
                          "private boolean ownsPage()", "private boolean activeControl(", "private void moveBar(",
                          "private boolean ownsMove(", "private void commitMove()", "private void bind(",
                          "void back()", "private int title(", "private void startMove(",
                          "private void finishMove()"):
            start = view.index("    " + signature)
            methods.append(view[start:view.index("\n    }", start) + 6])
        code = template.replace("$METHODS", "\n".join(methods))
        dialogs = (PLANNER / "FolderDialogs.java").read_text(encoding="utf-8")
        code = code.replace("$OPTIONS", dialogs[dialogs.index("    void fileOptions("):
                                                dialogs.index("    private void confirmDelete(")])
        code = code.replace("$INTRO", "static " + intro[intro.index("final class NotebookIntroduction"):])
        code = code.replace("android.R.string.cancel", "77").replace("android.R.string.ok", "78")
        others = [PLANNER / (name + ".java") for name in
                  ("Notebook", "NotebookViewport", "NotebookLockIndex", "Reminder", "Roster", "Recurrence", "FolderIndex", "FolderMove", "NoteDocument", "TodoDocument")]
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp) / "NotebookListProbe.java"
            probe.write_text(code, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-d", tmp, probe, *others], check=True, timeout=30)
            subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.planner.NotebookListProbe"],
                           check=True, timeout=30)
