"""Drive the real scheduling editor's view binding and native route callbacks on host."""

from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
HARNESS = ROOT / "tests/analysis/ScheduleEditorPageProbe.java.in"


@unittest.skipUnless(shutil.which("java"), "Java development runtime required")
class ScheduleEditorPageTest(unittest.TestCase):
    def test_templated_editor_opens_native_form_and_owns_actions(self):
        source = (JAVA / "ScheduleEditor.java").read_text(encoding="utf-8")
        body = source[source.index("final class ScheduleEditor"):]
        body = body.replace("final class ScheduleEditor", "static final class ScheduleEditor", 1)
        body = body.replace("Executors.newSingleThreadExecutor()", "WORKER::add")
        template = HARNESS.read_text(encoding="utf-8")
        names = sorted(set(re.findall(r"(?<!android\.)\bR\.string\.(\w+)", body + template)))
        constants = " ".join(f"static final int {name}={i};" for i, name in enumerate(names, 1))
        code = template.replace("$NATIVE", body).replace("$STRINGS", constants)
        with tempfile.TemporaryDirectory() as d:
            probe = Path(d) / "ScheduleEditorPageProbe.java"
            probe.write_text(code, encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            actual = [JAVA / f"{name}.java" for name in (
                "ScheduleDraft", "Roster", "Recurrence", "Reminder", "AlarmTone")]
            compiled = subprocess.run(compiler + ["-source", "8", "-target", "8",
                "-Xlint:-options", "-d", d, probe, *actual], capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            documents = []
            for locale, expected in (("values", "Custom"), ("values-zh-rCN", "自定义")):
                xml = ET.parse(ROOT / "app/src/main/res" / locale / "roster.xml")
                doc = xml.findall("./string-array[@name='roster_template_documents']/item")[10].text
                self.assertEqual(doc, expected)
                documents.append(doc)
            exercised = subprocess.run(["java", "-cp", d, "org.mimikko.launcher.planner.ScheduleEditorPageProbe", *documents],
                                       capture_output=True, text=True)
            self.assertEqual(exercised.returncode, 0, exercised.stderr)
            print(exercised.stdout.strip())
