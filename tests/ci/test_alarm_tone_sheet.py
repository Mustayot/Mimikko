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

    def test_native_motion_cancel_and_accessibility(self):
        source = (JAVA / "AlarmToneWheel.java").read_text(encoding="utf-8")
        body = source[source.index("final class AlarmToneWheel"):]
        body = ("static " + body).replace("android.widget.NumberPicker.class", "NumberPicker.class")
        body = body.replace("com.android.launcher3.R.string.", "R.string.")
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "AlarmToneWheelMotionProbe.java"
            fixture = PROBE.with_name("AlarmToneWheelMotionProbe.java.in").read_text(encoding="utf-8")
            path.write_text(fixture.replace("$NATIVE", body), encoding="utf-8")
            subprocess.run(COMPILER + ["-d", temp, str(JAVA / "AlarmToneWheelState.java"), str(path)],
                           check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.planner.AlarmToneWheelMotionProbe"],
                           check=True)

    def test_bottom_sheet_single_action_precedes_the_wheel(self):
        sheet = (JAVA / "AlarmToneSheet.java").read_text(encoding="utf-8")
        self.assertIn("window.setGravity(Gravity.BOTTOM);", sheet)
        self.assertLess(sheet.index("body.addView(row,"), sheet.index("body.addView(wheel,"))
        self.assertEqual(sheet.count("new Button("), 1)
        self.assertIn("wheel.isAttachedToWindow() && wheel.settled()", sheet)

    def test_real_owner_keeps_secure_picker_and_one_form(self):
        source = (JAVA / "ScheduleEditor.java").read_text(encoding="utf-8")
        self.assertIn("toneEditor.open(this::showPicker)", source)
        self.assertIn("getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE)", source)
        self.assertRegex(source,
                         r"dialog\.setOnDismissListener\(closed -> \{\s*"
                         r"if \(picker == closed\) \{\s*picker = null;\s*pickerTicket = null;\s*\}\s*\}\);")
        self.assertIn("return pickerTicket == ticket && picker != null && picker.isShowing() && liveForm();",
                      source)
        self.assertIn("toneEditor.retire();", source)
