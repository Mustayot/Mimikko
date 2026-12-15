"""M220's exact 2233 result contract on a synthetic in-process editor receipt."""
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class RosterTaskReturnTest(unittest.TestCase):
    def test_result_is_exact_owned_and_one_shot(self):
        source = PLANNER / "RosterTaskReturn.java"
        self.assertTrue(source.is_file(), "Roster new-task picker has no retained result owner")
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            probe = root / "RosterTaskReturnProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/RosterTaskReturnProbe.java.in").read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                                   "-d", root, source, probe], capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run(["java", "-cp", root, "org.mimikko.launcher.planner.RosterTaskReturnProbe"],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("12 host controls passed", run.stdout)
