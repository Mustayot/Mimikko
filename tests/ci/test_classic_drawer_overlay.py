"""Classic j6 overlay only; isolate the Android owner and measurement contracts."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]

class DrawerOverlayTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_classic_and_fallback_hosts(self):
        source = (ROOT / "app/src/main/java/com/android/launcher3/allapps/DrawerSectionRail.java").read_text()
        template = (ROOT / "tests/analysis/DrawerRailOverlayProbe.java.in").read_text()
        methods = []
        for signature in ("@Override protected void onMeasure(", "void bind(", "void setBottomInset("):
            start = source.index("    " + signature)
            methods.append(source[start:source.index("\n    }", start) + len("\n    }")])
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "DrawerRailOverlayProbe.java"
            path.write_text(template.replace("$METHODS", "\n".join(methods)))
            result = subprocess.run(["java", str(path)], capture_output=True, text=True, timeout=45)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("insets and fallback PASS", result.stdout)
