"""M221 commit boundary with real draft and extracted production editor callbacks."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
HARNESS = ROOT / "tests/analysis/ScheduleFormProbe.java.in"


@unittest.skipUnless(shutil.which("java"), "Java development runtime required")
class ScheduleFormTest(unittest.TestCase):
    def test_picker_actions_never_commit_and_explicit_save_is_single(self):
        source = (JAVA / "ScheduleEditor.java").read_text(encoding="utf-8")

        self.assertIn("title.addTextChangedListener", source)
        self.assertRegex(source, r"(?s)afterTextChanged\(Editable text\)\s*\{[^}]*?renderTitle\(\)")
        self.assertIn("if (draft.flexible())", source)
        self.assertIn("v -> clearReminderTitle()", source)

        binder = source.index("placeReopenedTitleCaret(reopening);")
        self.assertLess(source.index("title.setFilters("), binder)
        self.assertLess(binder, source.index("renderTitle();", binder))
        owner = (JAVA / "PlannerActivity.java").read_text(encoding="utf-8")
        self.assertRegex(owner, r"new ScheduleEditor\(this, TYPES\[kind\.ordinal\(\)\], "
                         r"draft, initialTone,\s*item != null,")

        def method(name):
            match = re.search(rf"^    private (?:void|boolean|Button|String) {name}\(", source, re.M)
            self.assertIsNotNone(match, name)
            end = source.index("\n    }", match.end()) + len("\n    }")
            return source[match.start():end]

        methods = "\n\n".join(method(name) for name in
            ("placeReopenedTitleCaret", "document", "renderTitle", "clearReminderTitle", "ownsPicker", "showOwnedPicker", "refresh", "canToggleVibration", "datePicker", "timePicker", "showPicker", "save", "saveControl", "backControl", "setControls", "completed", "fail"))
        live = source[source.index("    private boolean liveForm()"):].split("\n    }", 1)[0] + "\n    }"
        methods += "\n\n" + live
        template = HARNESS.read_text(encoding="utf-8")
        names = sorted(set(re.findall(r"R\.string\.(\w+)", methods + template)))
        values = " ".join(f"static final int {name}={i};" for i, name in enumerate(names, 1))
        code = template.replace("$HANDLERS", methods)
        code = code.replace("$RESOURCES", "static class R { static class string { " + values + " } }")
        with tempfile.TemporaryDirectory() as d:
            probe = Path(d) / "ScheduleFormProbe.java"
            probe.write_text(code, encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            actual = [JAVA / f"{name}.java" for name in ("ScheduleDraft", "Roster", "Recurrence", "Reminder", "AlarmTone")]
            compiled = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                                      "-d", d, probe] + actual, capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            imported = []
            for locale in ("values", "values-zh-rCN"):
                xml = ET.parse(ROOT / "app/src/main/res" / locale / "roster.xml")
                items = xml.findall("./string-array[@name='roster_template_documents']/item")
                self.assertEqual(len(items), 12)
                self.assertTrue(items[2].text)
                imported.append(items[2].text)
            exercised = subprocess.run(["java", "-cp", d, "org.mimikko.launcher.planner.ScheduleFormProbe", *imported],
                                       capture_output=True, text=True)
            self.assertEqual(exercised.returncode, 0, exercised.stderr)
            self.assertIn("Schedule editor:", exercised.stdout)
