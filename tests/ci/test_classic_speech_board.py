"""Compare the original board input with the maintained role action join on synthetic text."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

from test_classic_foreground_input import method

ROOT = Path(__file__).resolve().parents[2]
COMP = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
REF = ROOT / "reference/source"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicSpeechBoardTest(unittest.TestCase):
    def test_original_muted_order_carries_the_exact_board_line(self):
        donor = (REF / "def/ServantTeaseReceiverManager.java").read_text(encoding="utf-8")
        order_source = (REF / "com/mimikko/servant/utils/g.java").read_text(encoding="utf-8")
        fixture = (ROOT / "tests/analysis/ClassicSpeechBoardProbe.java.in").read_text(encoding="utf-8")
        words = method(order_source, "public static ServantOrder a(ServantAction servantAction,")
        fixture = fixture.replace("// DONOR_ORDER", words)
        fixture = fixture.replace("// DONOR_BOARD", method(donor, "public void d(ServantOrder servantOrder)"))
        extracts = ("ClassicActions", "ClassicAppearance", "ClassicGeometry",
                    "ClassicPlaybackProof", "ClassicSession", "ClassicVariant", "ClassicGaze",
                    "ClassicVerifiedFiles", "ClassicVoiceProfile", "ClassicActionTiming",
                    "ClassicPerformer", "ClassicConnectivity", "ClassicPower", "ClassicFrame",
                    "ClassicGesture", "ClassicHitAreas")
        with tempfile.TemporaryDirectory(prefix="classic-board-") as tmp:
            path = Path(tmp) / "ClassicSpeechBoardProbe.java"
            sources = [(COMP / (name + ".java")).read_text(encoding="utf-8") for name in extracts]
            imports = sorted({line for source in sources for line in source.splitlines()
                              if line.startswith("import ")})
            fixture = fixture.replace("import java.util.ArrayList;",
                                      "\n".join(imports + ["import java.util.ArrayList;"]), 1)
            together = fixture + "\n" + "\n".join(
                re.sub(r"^(package|import) .*;\n", "", source, flags=re.M) for source in sources)
            path.write_text(together, encoding="utf-8")
            run = subprocess.run(["java", str(path)], capture_output=True, text=True, timeout=30)
            self.assertIn("L3 muted eligible line reaches the board and role history", run.stdout, run.stderr)
            self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
