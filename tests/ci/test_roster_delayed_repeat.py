"""M217 regular and snoozed repeat choices using actual dispatch and journal plans."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


def methods(name, *signatures):
    code = (SRC / (name + ".java")).read_text(encoding="utf-8")
    return "\n".join(code[start:code.index("\n    }", start) + 6]
                     for sig in signatures if (start := code.find(sig)) >= 0)


@unittest.skipUnless(shutil.which("java"), "JDK required")
class RosterRepeatChoiceTest(unittest.TestCase):
    def test_original_adapter_dismisses_its_repeat_prompt_on_resume(self):
        donor = ROOT / "reference/source/com/mimikko/schedule"
        activity = (donor / "activity/ScheduleAllTasksActivity.java").read_text(encoding="utf-8")
        adapter = (donor / "adapters/ScheduleListAdapter.java").read_text(encoding="utf-8")
        resumes = activity.split("protected void onResume()", 1)[1].split("\n    }", 1)[0]
        retires = adapter.split("public void axe()", 1)[1].split("\n    }", 1)[0]
        self.assertIn("this.dcw.axe();", resumes)
        self.assertIn("this.ddl.dismiss();", retires)
        self.assertIn("ScheduleUtils.setupAlarmByScheduleSkip(", adapter)
        for life in ("onPause", "onDestroy"):
            self.assertIn("dismissRosterRepeatChoice();", methods("PlannerActivity", "    @Override protected void " + life + "("))

    def test_ordinary_and_snoozed_repeats_each_keep_the_live_choice_owner(self):
        route = methods("PlannerActivity", "    private void toggle(", "    private void openRosterRepeatChoice(",
                        "    private void dismissRosterRepeatChoice(", "    private boolean ownsRosterRepeatChoice(")
        transactions = methods("Planner", "    synchronized void toggle(", "    synchronized void skip(",
                               "    synchronized ActionResult act(")
        template = (ROOT / "tests/analysis/RosterDelayedRepeatProbe.java.in").read_text(encoding="utf-8")
        compiler = [shutil.which("javac")] if shutil.which("javac") else [
            "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
        with tempfile.TemporaryDirectory() as tmp:
            harness = Path(tmp, "RosterDelayedRepeatProbe.java")
            harness.write_text(template.replace("$ROUTE", route).replace("$TRANSACTIONS", transactions),
                               encoding="utf-8")
            code = [SRC / (c + ".java") for c in ("Reminder", "Roster", "Recurrence", "AlarmAction")]
            build = subprocess.run(compiler + ["-d", tmp, harness, *code], capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.planner.RosterDelayedRepeatProbe"],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("M217 delayed repeat switch passed", run.stdout)
            self.assertIn("M217 ordinary repeat ownership passed", run.stdout)
