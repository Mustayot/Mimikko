"""Exact local ClassicGeometry → ClassicGles load and first pose. No media or GPU required."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
GLES = ROOT / "experiments/classic-runtime/android/org/mimikko/launcher/companion/ClassicGles.java"


def methods(text, *signatures):
    return "\n".join(text[start:text.index("\n    }", start) + 6]
                     for sig in signatures for start in [text.index(sig)])


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicDescriptorInitialTest(unittest.TestCase):
    def test_pinned_descriptor_reaches_adapter_without_changing_motion_restore(self):
        actual = methods(GLES.read_text(encoding="utf-8"), "    private void loadVisual(",
                         "    private ClassicPose.Model poseParts(", "public ClassicFrame draw(",
                         "public ClassicFrame drawAt(", "public void release(")
        probe = (ROOT / "tests/analysis/ClassicDescriptorInitialProbe.java.in").read_text(encoding="utf-8")
        compiler = [shutil.which("javac")] if shutil.which("javac") else [
            "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp, "ClassicDescriptorInitialProbe.java")
            path.write_text(probe.replace("$ADAPTER", actual), encoding="utf-8")
            built = subprocess.run(compiler + ["-d", temp, path, APP / "ClassicGeometry.java",
                                                APP / "ClassicVisualPack.java", APP / "ClassicPose.java"],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(built.returncode, 0, built.stderr)
            run = subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.companion.ClassicDescriptorInitialProbe"],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("Classic descriptor initialization controls passed", run.stdout)
            self.assertIn("Classic selected pose controls passed", run.stdout)
