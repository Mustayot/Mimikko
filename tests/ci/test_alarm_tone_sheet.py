"""Ordinary schedule-editor sound chooser, without Android or opening a document."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
PROBE = ROOT / "tests/analysis/AlarmToneSheetProbe.java.in"
COMPILER = [shutil.which("javac")] if shutil.which("javac") else [
    "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]


@unittest.skipUnless(shutil.which("java"), "Java compiler and runtime required")
class AlarmToneSheetTest(unittest.TestCase):
    def test_schedule_editor_opens_owned_cyclic_sheet(self):
        source = (JAVA / "AlarmToneEditor.java").read_text(encoding="utf-8")
        self.assertIn("AlarmToneSheet sheet", source, "the ordinary sound row still uses a flat list")
        start = source.index("    void open(")
        end = source.index("    private void pick(", start)
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "AlarmToneSheetProbe.java"
            path.write_text(PROBE.read_text(encoding="utf-8").replace("$NATIVE", source[start:end]),
                            encoding="utf-8")
            subprocess.run(COMPILER + ["-d", temp, str(JAVA / "AlarmTone.java"),
                                       str(JAVA / "AlarmToneWheelState.java"), str(path)], check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.planner.AlarmToneSheetProbe"],
                           check=True)

    def test_real_owner_keeps_secure_picker_and_one_form(self):
        source = (JAVA / "ScheduleEditor.java").read_text(encoding="utf-8")
        self.assertIn("toneEditor.open(this::showPicker)", source)
        self.assertIn("getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE)", source)
        self.assertIn("if (picker == closed) picker = null;", source)
        self.assertIn("toneEditor.retire();", source)
