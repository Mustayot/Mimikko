"""Synthetic native drawing/control probe; does not sample either Android installation."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class WelcomeNextCueTest(unittest.TestCase):
    def test_existing_native_arrow_only_changes_ordinary_welcome_display(self):
        route = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        start = route.index("    private Button navigation(")
        end = route.index("\n    }", start) + len("\n    }")
        route = route[start:end].replace("android.R.attr.state_enabled", "AndroidR.attr.state_enabled")
        native = (JAVA / "GuideNavButton.java").read_text(encoding="utf-8")
        native = native[native.index("final class GuideNavButton"):]
        template = (ROOT / "tests/analysis/WelcomeNextCueProbe.java.in").read_text(encoding="utf-8")
        fixture = template.replace("    // PRODUCTION_NAVIGATION", route + "\n    static " + native)
        with tempfile.TemporaryDirectory() as work:
            probe = Path(work) / "WelcomeNextCueProbe.java"
            probe.write_text(fixture, encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                                    "-d", work, str(probe)] + [str(JAVA / name) for name in (
                                    "GuideNavArtwork.java", "GuidePresenter.java", "GuideClickGate.java",
                                    "Preparation.java")], capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            result = subprocess.run(["java", "-cp", work, "org.mimikko.launcher.WelcomeNextCueProbe"],
                                    capture_output=True, text=True, timeout=15)
            self.assertEqual(result.returncode, 0, result.stderr)
