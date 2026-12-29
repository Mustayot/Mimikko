"""Exercise the real Workspace viewport and Home frame lifecycle with host UI doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from test_classic_foreground_input import method

ROOT = Path(__file__).resolve().parents[2]
COMPANION = ROOT / "app/src/main/java/org/mimikko/launcher/companion"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicHomeSwipeFrameTest(unittest.TestCase):
    def test_only_exact_visible_role_keeps_its_paused_frame_through_a_partial_swipe(self):
        owner = (COMPANION / "HomeCompanion.java").read_text(encoding="utf-8")
        playback = (COMPANION / "ClassicHomePlayback.java").read_text(encoding="utf-8")
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        workspace = "\n".join(line[1:] for line in patch.splitlines() if line.startswith("+"))
        src = (ROOT / "tests/analysis/ClassicHomeSwipeFrameProbe.java.in").read_text(encoding="utf-8")
        outfit_field = next(line for line in playback.splitlines() if "Consumer<BooleanSupplier> homeOutfitReturn;" in line)
        outfit_methods = "\n".join(method(playback, name) for name in
                                   ("void awaitHomeOutfitFrame(", "void cancelHomeOutfitReturn(", "void homeOutfitFrame("))
        src = src.replace("// OUTFIT RETURN", outfit_field + "\n" + outfit_methods)
        src = src.replace("// CELL", method(workspace, "boolean ownsUnderlay("))
        src = src.replace("// WORKSPACE", "\n".join(method(workspace, name) for name in (
            "public boolean isCompanionPageInHorizontalTravel(", "public boolean isCompanionPageSettled(")))
        src = src.replace("// HOME", "\n".join(method(owner, name) for name in (
            "private final class ClassicAttachment", "private void updateInput(",
            "private boolean acceptsInput(", "private void revokeInput(",
            "boolean canDispatchClassic(", "private boolean canPresentCharacter(",
            "private boolean canPresent(", "private boolean ownsHomePresentation(",
            "private boolean retainAcceptedSwipeFrame(", "private void stop(",
            # Match the outer Home callback, not VoiceHandoff's nested observer.
            "\n    public void onWindowFocusChanged(", "public boolean onPreDraw(")))
        with tempfile.TemporaryDirectory(prefix="p1-swipe-frame-") as tmp:
            source = Path(tmp) / "ClassicHomeSwipeFrameProbe.java"
            source.write_text(src, encoding="utf-8")
            result = subprocess.run(["java", source], text=True, capture_output=True, timeout=35)
        self.assertEqual(result.returncode, 0, result.stderr)
        print(result.stdout.strip())
