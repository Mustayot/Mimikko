"""The live M143.3 Drum: fling, touch interruption, draft and native editor."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher"


def body(name, marker):
    text = (SOURCE / (name + ".java")).read_text(encoding="utf-8")
    return text[text.index(marker):]


@unittest.skipUnless(shutil.which("java"), "JDK required")
class BirthdayWheelInterruptionTest(unittest.TestCase):
    def test_stop_during_native_wheel_fling(self):
        probe = (ROOT / "tests/analysis/BirthdayWheelInterruptionProbe.java.in").read_text(encoding="utf-8")
        probe = probe.replace("$GUIDE", "static " + body("GuidePresenter", "final class GuidePresenter"))
        probe = probe.replace("$WHEEL", "static " + body("BirthdayWheel", "final class BirthdayWheel"))
        drum = body("BirthdayPicker", "    private final class Drum")
        # Keep the exact inner class, not the enclosing picker's closing brace.
        probe = probe.replace("$DRUM", drum[:drum.rstrip().rindex("}")])
        with tempfile.TemporaryDirectory(prefix="birthday-interrupt-") as tmp:
            command = Path(tmp) / "BirthdayWheelInterruptionProbe.java"
            command.write_text(probe, encoding="utf-8")
            result = subprocess.run(["java", str(command)], capture_output=True, text=True, timeout=35)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn("Birthday interruption: live Drum routes and Guide draft PASS", result.stdout)
