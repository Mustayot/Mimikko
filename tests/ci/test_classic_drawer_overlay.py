"""P4 j6 overlay: exercise the ordinary, qualified Classic and structural fallback hosts."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]

class DrawerOverlayTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_ordinary_classic_and_fallback_hosts(self):
        source = (ROOT / "app/src/main/java/com/android/launcher3/allapps/DrawerSectionRail.java").read_text()
        template = (ROOT / "tests/analysis/DrawerRailOverlayProbe.java.in").read_text()
        sections = (ROOT / "app/src/main/java/com/android/launcher3/allapps/DrawerSections.java").read_text()
        sections = sections[sections.index("final class DrawerSections"):].replace(
            "final class DrawerSections", "static final class DrawerSections", 1)
        methods = []
        for signature in ("@Override protected void onMeasure(", "void bind(", "void setBottomInset(",
                          "@Override public boolean onTouchEvent(", "@Override public boolean performClick(",
                          "private void setScrubbing(", "private void endScrub(",
                          "private int bandAt(", "private void scrub("):
            start = source.index("    " + signature)
            methods.append(source[start:source.index("\n    }", start) + len("\n    }")])
        for signature in ("@Override public void onWindowFocusChanged(",
                          "@Override protected void onVisibilityChanged(",
                          "@Override protected void onWindowVisibilityChanged("):
            # The untouched parent inherits only View's lifecycle methods.
            if "    " + signature in source:
                start = source.index("    " + signature)
                methods.append(source[start:source.index("\n    }", start) + len("\n    }")])
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "DrawerRailOverlayProbe.java"
            path.write_text(template.replace("$METHODS", "\n".join(methods)).replace(
                "$SECTIONS", sections), encoding="utf-8")
            result = subprocess.run(["java", str(path)], capture_output=True, text=True, timeout=45)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("insets and fallback PASS", result.stdout)
