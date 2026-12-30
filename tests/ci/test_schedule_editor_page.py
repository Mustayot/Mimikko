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
    def test_original_manual_template_signal_defaults(self):
        src = ROOT / "reference/source/com/mimikko"
        picker = (src / "schedule/activity/ScheduleNewTaskActivity.java").read_text()
        self.assertIn("Arrays.copyOf(ScheduleType.values(), 12)", picker)
        self.assertIn('ScheduleUtils.produceSchedule(this, (ScheduleType) baseQuickAdapter.getData().get(i))).g("initSchedule", true)', picker)
        injection = (src / "schedule/activity/ScheduleEditActivity$$ARouter$$Autowired.java").read_text()
        self.assertIn('getParcelableExtra("schedule")', injection)
        self.assertIn('getBooleanExtra("initSchedule"', injection)
        util = (src / "mimikkoui/schedule_library/utils/ScheduleUtils.java").read_text()
        produce = util[util.index("public static ScheduleEntity produceSchedule"):util.index("public static boolean getStatus")]
        for fact in ("setVibrate(true)", "setRingType(RingType.SERVANT)", 'setCustomAudio("")'):
            self.assertIn(fact, produce)
        editor = (src / "schedule/activity/ScheduleEditActivity.java").read_text()
        self.assertIn("this.dcB.setVibrate(this.dcB.isVibrate())", editor)
        self.assertIn("if (this.dcB.isVibrate())", editor)
        self.assertIn("this.dcU.setChecked(true)", editor)
        layout = (ROOT / "archived/decoded/res/layout/be.xml").read_text()
        self.assertIn('app:ew="@string/zl"', layout)
        strings = ET.parse(ROOT / "archived/decoded/res/values/strings.xml").getroot()
        self.assertEqual(strings.find("./string[@name='zl']").text, "助手语音")

    def test_templated_editor_opens_native_form_and_owns_actions(self):
        source = (JAVA / "ScheduleEditor.java").read_text(encoding="utf-8")
        body = source[source.index("final class ScheduleEditor"):]
        body = body.replace("final class ScheduleEditor", "static final class ScheduleEditor", 1)
        body = body.replace("Executors.newSingleThreadExecutor()", "WORKER::add")
        tone = (JAVA / "AlarmToneEditor.java").read_text(encoding="utf-8")
        tone = tone[tone.index("final class AlarmToneEditor"):].replace("final class AlarmToneEditor", "static final class AlarmToneEditor", 1)
        template = HARNESS.read_text(encoding="utf-8")
        names = sorted(set(re.findall(r"(?<!android\.)\bR\.string\.(\w+)", body + tone + template)))
        constants = " ".join(f"static final int {name}={i};" for i, name in enumerate(names, 1))
        code = template.replace("$NATIVE", body).replace("$TONE_EDITOR", tone).replace("$STRINGS", constants)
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
            self.assertEqual(exercised.returncode, 0, exercised.stdout + exercised.stderr)
            self.assertEqual(exercised.stdout.count("M221_FRESH_DEFAULT "), 12)
            self.assertIn("M221 fresh staged default ownership:", exercised.stdout)
            print(exercised.stdout.strip())
