"""Run the M258 editor callbacks with host controls, not a device or a legacy WebView."""
import hashlib
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


class ChecklistEntryTest(unittest.TestCase):
    def test_classic_boundary(self):
        source = (ROOT / "archived/decoded/assets/note_todo_edit/app.js").read_bytes()
        script = (ROOT / "app/local-classic.gradle").read_text(encoding="utf-8")
        self.assertIn(hashlib.sha256(source).hexdigest(), script)
        script_text = source.decode("utf-8")
        self.assertIn('wo=function(n){return w(Et(n.ab),i($o,mo,n))}', script_text)
        self.assertIn('i(ie,wo,n)', script_text)
        table = script_text.split(",Pe=d([")[1].split("]),Be=")[0]
        self.assertEqual(re.findall(r"w\((ye|ge|Kr)\(", table), ["ye", "ye", "ge", "Kr", "ge", "Kr"])
        base = ET.parse(ROOT / "app/src/main/res/values/todo_editor.xml")
        self.assertEqual(len(base.find("string-array[@name='todo_enter_rules']")), 0)
        self.assertIn("todoTable.group(2).eachMatch", script)

    def test_native_row_glyphs_match_the_original_vector_geometry(self):
        donor = (ROOT / "archived/decoded/assets/note_todo_edit/app.js").read_text()
        folder = ROOT / "app/src/main/res/drawable"
        android = "{http://schemas.android.com/apk/res/android}"
        selector = ET.parse(folder / "todo_row_check.xml").getroot()
        self.assertEqual(selector.tag, "selector")
        self.assertEqual(selector[0].get(android + "state_checked"), "true")
        self.assertIsNone(selector[1].get(android + "state_checked"))
        sources = (donor.split('Vu=i(Hu,', 1)[1].split('Xu=i(Hu,', 1)[0],
                   donor.split('ro=i(Hu,', 1)[1].split('to=Un(', 1)[0])
        for item, source, path_count in zip(selector, sources, (3, 1)):
            vector = item.find("vector")
            self.assertEqual((vector.get(android + "width"), vector.get(android + "height")), ("48dp", "16dp"))
            self.assertEqual(vector.find("group").get(android + "translateX"),
                             vector.get(android + "viewportHeight"))
            actual = [path.get(android + "pathData") for path in vector.find("group")]
            expected = re.findall(r'Zu\("([^"]+)"\)', source)
            self.assertEqual(len(actual), path_count)
            self.assertEqual(actual, expected)
        remove = ET.parse(folder / "todo_row_remove.xml").getroot()
        self.assertEqual((remove.get(android + "width"), remove.get(android + "height")), ("16dp", "16dp"))
        path = remove.find("path").get(android + "pathData")
        self.assertIn(f'Zu("{path}")', donor.split('Xu=i(Hu,', 1)[1].split('no=Vn(', 1)[0])

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_entry_callbacks(self):
        code = (ROOT / "tests/analysis/ChecklistEntryProbe.java.in").read_text(encoding="utf-8")
        for name in ("TodoEditor", "TodoDocument", "NotebookEditorDialog", "NotebookLockIndex"):
            source = (PLANNER / (name + ".java")).read_text(encoding="utf-8")
            code = code.replace("$" + name, "static " + source[source.index("final class " + name):])
        actions = (PLANNER / "NotebookActions.java").read_text(encoding="utf-8")
        owns_start = actions.index("    private boolean ownsConfirmation()")
        owns_end = actions.index("\n    }", owns_start) + 6
        code = code.replace("$ACTIONS", actions[owns_start:owns_end] + "\n" +
                            actions[actions.index("    void edit("):actions.index("    void dismiss()")])
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp) / "ChecklistEntryProbe.java"
            probe.write_text(code, encoding="utf-8")
            subprocess.run(["java", str(probe)], check=True, timeout=30)
