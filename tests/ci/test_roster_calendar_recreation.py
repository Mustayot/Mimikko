"""Exercise extracted Activity, Roster and Calendar callbacks with synthetic windows."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


def source(name):
    return (PLANNER / (name + ".java")).read_text(encoding="utf-8")


def methods(source_text, *signatures):
    result = []
    for signature in signatures:
        start = source_text.index("    " + signature)
        result.append(source_text[start:source_text.index("\n    }", start) + len("\n    }")])
    return "\n\n".join(result)


@unittest.skipUnless(shutil.which("java"), "JDK required")
class RosterCalendarRecreationTest(unittest.TestCase):
    def test_active_calendar_belongs_to_same_roster_instance(self):
        owner = source("PlannerActivity")
        on_create = methods(owner, "@Override protected void onCreate(")
        roster_start = on_create.index("        } else if (roster) {")
        load = next(line for line in on_create.splitlines() if "rosterView.restoreCalendarWhenReady(" in line)
        load_position = on_create.index(load)
        self.assertLess(roster_start, load_position)
        self.assertLess(load_position, on_create.index("            return;", roster_start))
        self.assertNotIn("getLongArray", on_create[:roster_start])
        self.assertIn("if (rosterView != null) rosterView.resume();",
                      methods(owner, "@Override protected void onResume("))
        self.assertIn("if (rosterView != null) rosterView.pause();",
                      methods(owner, "@Override protected void onPause("))
        activity = methods(owner, "@Override protected void onSaveInstanceState(",
                           "@Override public void onWindowFocusChanged(")
        roster = methods(source("RosterView"), "void bind(", "private boolean canOpen(", "void render(",
                         "void resume(", "void pause(", "private void suspendRows(",
                         "private void newTask(", "long[] saveCalendar(",
                         "void restoreCalendarWhenReady(", "void resumeCalendar(",
                         "private void calendar(", "void dismiss(")
        calendar = methods(source("ScheduleCalendar"), "void show(", "long[] save(", "void close(",
                           "private boolean ownsWindow(", "private void bindWeekStrip(")
        template = (ROOT / "tests/analysis/RosterCalendarRecreationProbe.java.in").read_text(
            encoding="utf-8")
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            probe = root / "RosterCalendarRecreationProbe.java"
            probe.write_text(template.replace("$ACTIVITY", activity).replace("$ROSTER", roster)
                             .replace("$CALENDAR", calendar).replace("$LOAD", load), encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                                   "-d", root, probe, *(PLANNER / (name + ".java") for name in (
                                       "SchedulePages", "Roster", "Reminder", "Recurrence", "AlarmTone"))],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            result = subprocess.run(["java", "-cp", root,
                                     "org.mimikko.launcher.planner.RosterCalendarRecreationProbe"],
                                    capture_output=True, text=True, timeout=30)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("M219 recreation: 43 host controls passed", result.stdout)
