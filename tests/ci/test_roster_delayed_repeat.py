"""M217 switch with an existing delayed repeat, exercising actual dispatch and journal plans."""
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
class DelayedRepeatTest(unittest.TestCase):
    def test_ordinary_switch_can_cancel_only_or_disable_the_same_delayed_repeat(self):
        route = methods("PlannerActivity", "    private void toggle(", "    private void openDelayedRepeat(",
                        "    private void dismissDelayedRepeat(", "    private boolean ownsDelayedRepeat(")
        transactions = methods("Planner", "    synchronized void toggle(", "    synchronized ActionResult act(")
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
