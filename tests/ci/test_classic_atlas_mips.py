"""Run the real ClassicGles texture uploader against recorded synthetic bitmap and GL calls."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
ADAPTER = ROOT / "experiments/classic-runtime/android/org/mimikko/launcher/companion/ClassicGles.java"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicAtlasMipsTest(unittest.TestCase):
    def test_actual_uploader_preserves_explicit_levels_and_owned_cleanup(self):
        adapter = ADAPTER.read_text(encoding="utf-8")
        start = adapter.index("    private static boolean dimension(")
        stop = adapter.index("    private void addHair(", start)
        template = (ROOT / "tests/analysis/ClassicAtlasMipsProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp, "ClassicAtlasMipsProbe.java")
            path.write_text(template.replace("$UPLOADER", adapter[start:stop]), encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            built = subprocess.run(compiler + ["-d", temp, path], capture_output=True, text=True, timeout=30)
            self.assertEqual(built.returncode, 0, built.stderr)
            run = subprocess.run(["java", "-cp", temp, "ClassicAtlasMipsProbe"],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("Classic atlas mip upload controls passed", run.stdout)
