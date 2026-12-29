"""Exercise the exact FirstRun viewport binding with synthetic attach/layout and content sizes."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher"
PROBE = ROOT / "tests/analysis/GuideViewportProbe.java.in"
COMPILER = [shutil.which("javac")] if shutil.which("javac") else [
    "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]


@unittest.skipUnless(shutil.which("java"), "Java compiler and runtime required")
class GuideViewportTest(unittest.TestCase):
    def test_native_binding_synthetic_layout_and_navigation(self):
        source = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        start = source.index("    private void enterViewport()")
        stop = source.index("    private void swap(", start)
        with tempfile.TemporaryDirectory() as build:
            probe = Path(build) / "GuideViewportProbe.java"
            probe.write_text(PROBE.read_text(encoding="utf-8").replace("$NATIVE", source[start:stop]),
                             encoding="utf-8")
            files = ["GuideViewport.java", "GuidePresenter.java", "Preparation.java"]
            subprocess.run(COMPILER + ["-d", build, *(str(JAVA / name) for name in files),
                                       str(probe)], check=True)
            subprocess.run(["java", "-cp", build, "org.mimikko.launcher.GuideViewportProbe"],
                           check=True)

    def test_ordinary_routes_own_binding_and_lifecycle(self):
        source = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        self.assertIn("private void showPage(int direction) {\n        enterViewport();", source)
        self.assertIn("agreementScroll = reader;", source)
        self.assertIn("case SHOW:\n                showPage(1);", source)
        self.assertIn("showPage(-1);", source)
        dispose_begin = source.index("    public void dispose() {")
        dispose_end = source.index("\n    }", dispose_begin)
        self.assertIn("        navigationTiming.clear();\n        clearViewport();",
                      source[dispose_begin:dispose_end])
        self.assertIn("private void prepare() {\n        navigationTiming.clear();\n        clearViewport();",
                      source)


if __name__ == "__main__":
    unittest.main()
