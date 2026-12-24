"""Host controls for the actual Welcome lift wiring, not device or pixel evidence."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class WelcomeAnchorTest(unittest.TestCase):
    def test_first_layout_and_resize_keep_the_same_absolute_anchor(self):
        source = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        method = source.index("    private void welcome(LinearLayout body, long now)")
        start = source.index("        long lift = intro.untilLift(now);", method)
        end = source.index("        long reveal = intro.untilNext(now);", start)
        fixture = (ROOT / "tests/analysis/WelcomeAnchorProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as work:
            probe = Path(work) / "WelcomeAnchorProbe.java"
            probe.write_text(fixture.replace("        // PRODUCTION_LIFT", source[start:end]),
                             encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                                                "-d", work, str(probe),
                                                str(JAVA / "GuideWelcome.java"),
                                                str(JAVA / "GuidePresenter.java"),
                                                str(JAVA / "Preparation.java")],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run(["java", "-cp", work, "org.mimikko.launcher.WelcomeAnchorProbe"],
                                 capture_output=True, text=True, timeout=15)
            self.assertEqual(run.returncode, 0, run.stderr)
