"""Host guards for the source-backed, local M217 row management."""
import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


class RosterRowJourneyTest(unittest.TestCase):
    def test_dedicated_roster_owns_the_editor_and_delete(self):
        activity = (APP / "PlannerActivity.java").read_text(encoding="utf-8")
        constructor = re.search(r"rosterView = new RosterView\(.*?;\n", activity, re.S)
        self.assertIsNotNone(constructor)
        self.assertIn("this::editRosterTask", constructor.group())
        self.assertIn("actions::confirmRosterDelete", constructor.group())
        self.assertNotIn("this::options", constructor.group())

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_real_axis_and_cancel_reducer(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            probe = root / "RosterRowProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/RosterRowProbe.java.in").read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options", "-d",
                                   root, probe, APP / "RosterRowGesture.java"],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run(["java", "-cp", root, "org.mimikko.launcher.planner.RosterRowProbe"],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("Roster row gesture: 10 controls passed", run.stdout)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_row_touch_keyboard_and_teardown_routes(self):
        row = (APP / "RosterTaskRow.java").read_text(encoding="utf-8")
        without_android_names = re.sub(r"(?m)^import (?:android\.[^;]+|com\.android\.launcher3\.R);\n", "", row)
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            actual = root / "RosterTaskRow.java"
            actual.write_text(without_android_names, encoding="utf-8")
            probe = root / "RosterTaskRowProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/RosterTaskRowProbe.java.in").read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options", "-d",
                                   root, probe, actual, APP / "RosterRowGesture.java"],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run(["java", "-cp", root, "org.mimikko.launcher.planner.RosterTaskRowProbe"],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("Roster row dispatch: 16 controls passed", run.stdout)
