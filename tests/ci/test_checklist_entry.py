"""Run the M258 editor callbacks with host controls, not a device or a legacy WebView."""
import hashlib
import json
import sys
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
        index = (PLANNER / "FolderIndex.java").read_text(encoding="utf-8")
        unique_start = index.index("    static String unique(")
        unique_end = index.index("\n    }", unique_start) + 6
        code = code.replace("$UNIQUE", index[unique_start:unique_end])
        actions = (PLANNER / "NotebookActions.java").read_text(encoding="utf-8")
        owns_start = actions.index("    private boolean ownsConfirmation()")
        owns_end = actions.index("\n    }", owns_start) + 6
        code = code.replace("$ACTIONS", actions[owns_start:owns_end] + "\n" +
                            actions[actions.index("    void edit("):actions.index("    void dismiss()")])
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp) / "ChecklistEntryProbe.java"
            probe.write_text(code, encoding="utf-8")
            # Use the real journal schema; the host double's admitted write callback
            # mirrors synthetic title/row data into one disposable SQLite file per visit.
            # This is NOT a device SQLiteDatabase or the production TodoCodec.
            planner_source = (PLANNER / "Planner.java").read_text(encoding="utf-8")
            declaration = re.search(r'db.execSQL\(("CREATE TABLE entries .*?)\);',
                                    planner_source, re.S).group(1)
            schema = "".join(json.loads(value) for value in re.findall(r'"(?:[^"\\]|\\.)*"', declaration))
            helper = Path(tmp) / "checklist_sqlite.py"
            helper.write_text("""
import sqlite3
import sys
from pathlib import Path

name, operation, version, title, document = sys.argv[1:]
version = int(version)
with sqlite3.connect(Path(__file__).parent / (name + ".sqlite")) as db:
    if operation == "init":
        db.execute(SCHEMA)
    elif operation == "write":
        if version == 0:
            db.execute("INSERT INTO entries (id, version, kind, body, due, state, todo_document, note_parent) "
                       "VALUES (1, 1, 'TODO', ?, 0, 'LOCAL', ?, 17)", (title, document))
        else:
            assert db.execute("UPDATE entries SET version=?, body=?, todo_document=? WHERE id=? AND version=?",
                              (version + 1, title, document, 1, version)).rowcount == 1
    elif operation == "check":
        expected = [] if version == 0 else [(1, version, 'TODO', title, document, 17)]
        assert db.execute("SELECT id,version,kind,body,todo_document,note_parent FROM entries").fetchall() == expected
    else:
        raise AssertionError(operation)
""".replace("SCHEMA", repr(schema)), encoding="utf-8")
            subprocess.run(["java", "-Dchecklist.sqlite.python=" + sys.executable,
                            "-Dchecklist.sqlite.helper=" + str(helper), str(probe)], check=True, timeout=30)
