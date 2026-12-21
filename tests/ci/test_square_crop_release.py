"""Run M304's production touch and release callbacks with a recorded animation clock."""
import re
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"


class SquareCropReleaseTest(unittest.TestCase):
    def test_square_gesture_and_safe_done(self):
        view = (JAVA / "SquareCropView.java").read_text(encoding="utf-8")
        self.assertIn("confirm.use(view.coveredCrop())", view)
        self.assertIn("selection = selection.covered();", view)
        methods = re.findall(
            r"^    ((?:@Override )?(?:public|private) (?:boolean|void|SquareCrop) "
            r"(?:onTouchEvent|cancelInput|stopCorrection|settle|coveredCrop)[(].*?\n    })",
            view, re.S | re.M,
        )
        self.assertTrue(any("onTouchEvent(" in method for method in methods))
        probe = (ROOT / "tests/analysis/SquareCropReleaseProbe.java.in").read_text(encoding="utf-8")
        probe = probe.replace("$ROUTES", "\n".join(methods).replace("@Override public boolean onTouchEvent",
                                                                    "public boolean onTouchEvent"))
        with tempfile.TemporaryDirectory() as tmp:
            file = Path(tmp) / "SquareCropReleaseProbe.java"
            file.write_text(probe, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            JAVA / "SquareCrop.java", file], check=True)
            for case in ((), ("center",), ("translate",)):
                with self.subTest(case=case):
                    subprocess.run(["java", "-cp", tmp, "com.android.launcher3.SquareCropReleaseProbe",
                                    *case], check=True)
