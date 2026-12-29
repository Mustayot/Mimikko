"""Execute the exact native reveal adapter with synchronous Android-signature peers."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicBoardRevealTest(unittest.TestCase):
    def test_current_and_retired_animations(self):
        source = ROOT / "app/src/main/java/org/mimikko/launcher/companion/ClassicBoardRevealText.java"
        probe = ROOT / "tests/analysis/ClassicBoardRevealProbe.java.in"
        implementation = re.sub(r"^(package|import) .*;\n", "", source.read_text(encoding="utf-8"),
                                flags=re.M).replace("public final class", "final class", 1)
        with tempfile.TemporaryDirectory(prefix="classic-board-reveal-") as scratch:
            path = Path(scratch) / "ClassicBoardRevealProbe.java"
            path.write_text(probe.read_text(encoding="utf-8") + "\n" + implementation, encoding="utf-8")
            for case in ("clear", "detach", "late", "reveal"):
                with self.subTest(case=case):
                    run = subprocess.run(["java", str(path), case], capture_output=True, text=True, timeout=30)
                    self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
                    self.assertEqual(run.stdout.strip(), f"Board reveal {case} PASS")
