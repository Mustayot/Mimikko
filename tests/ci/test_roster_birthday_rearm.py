"""M217 exact Birthday switch and its existing generation-owned write contract."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


def members(name, *signatures):
    text = (SRC / (name + ".java")).read_text()
    return "\n".join(text[start:text.index("\n    }", start) + 6]
                     for member in signatures if (start := text.find(member)) != -1)


@unittest.skipUnless(shutil.which("java"), "JDK required")
class RosterBirthdayRearmTest(unittest.TestCase):
    def test_confirm_on_the_same_live_birthday_row(self):
        form = members("PlannerActivity", "    private void toggle(",
                       "    private boolean offerBirthdayRearm(", "    private void cancelBirthdayRearm(")
        write = members("Planner", "    synchronized void rearmBirthday(")
        probe = (ROOT / "tests/analysis/RosterBirthdayRearmProbe.java.in").read_text()
        compiler = [shutil.which("javac")] if shutil.which("javac") else [
            "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory, "BirthdayProbe.java")
            path.write_text(probe.replace("$FORM", form).replace("$WRITE", write))
            result = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options", "-d",
                                                directory, path, *(SRC / (name + ".java") for name in
                                                ("Roster", "Reminder", "Recurrence"))],
                                    capture_output=True, text=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stderr)
            result = subprocess.run(["java", "-cp", directory, "org.mimikko.launcher.planner.BirthdayProbe"],
                                    capture_output=True, text=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("Birthday switch controls passed", result.stdout)
