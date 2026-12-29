"""Run the actual M128 touch sampling, playback policy and gesture against host seams."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
COM = ROOT / "app/src/main/java/org/mimikko/launcher/companion"


def method(source, marker):
    start = source.index(marker)
    pos = source.index("{", start)
    nesting = 1
    for end in range(pos + 1, len(source)):
        nesting += (source[end] == "{") - (source[end] == "}")
        if not nesting:
            return source[start:end + 1]
    raise ValueError(marker)


class ClassicForegroundInputTest(unittest.TestCase):
    def test_original_position_lock_applies_to_the_paired_move_not_the_solo_move(self):
        donor = ROOT / "reference/source/com/mimikko/live2d/view/Live2dView.java"
        source = donor.read_text(encoding="utf-8")
        touch = method(source, "public boolean onTouchEvent(")
        self.assertRegex(touch, r"if \(pointerCount2 == 1\) \{\s+A\(motionEvent.getX\(\), motionEvent.getY\(\)\);")
        self.assertIn("pointerCount2 == 2 && !this.bQB.isLocked()", touch)
        self.assertIn("this.bQB.Zq();", touch)
        smali = (ROOT / "archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali").read_text()
        native = smali.split(".method public onTouchEvent(Landroid/view/MotionEvent;)Z", 1)[1].split(
            ".end method", 1)[0]
        self.assertIn("if-ne v0, v3, :cond_5", native)
        self.assertIn("->h(FFFF)V", native)
        self.assertIn("->Zq()V", native)
        self.assertNotIn("getToolType(", touch)
        self.assertNotIn("->getToolType(", native)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_sampled_direct_page_and_deferred_workspace(self):
        surface = (COM / "ClassicSurface.java").read_text(encoding="utf-8")
        playback = (COM / "ClassicHomePlayback.java").read_text(encoding="utf-8")
        gesture = (COM / "ClassicGesture.java").read_text(encoding="utf-8")
        probe = (ROOT / "tests/analysis/ClassicForegroundInputProbe.java.in").read_text(encoding="utf-8")
        probe = probe.replace("// SURFACE_METHODS", "\n".join(method(surface, start) for start in (
            "public void bind(", "public boolean onTouchEvent(", "private boolean sampleTouch(",
            "private void cancelGesture(", "private void clearLook(", "private void trackStroke(",
            "private boolean sampleResizedLook(",
            "private boolean dispatch(", "void bindRehearsalInput(", "private boolean rehearsalCanTrack(",
            "private boolean canSampleInput(", "private boolean acceptsInputReaction(", "private void offerDirectTap(", "private boolean confirmTap(",
            "public boolean permitsWorkspacePlacement(", "public boolean beginWorkspacePlacement(",
            "public void observeWorkspaceTouch(",
            "public void setWorkspaceTouchObserved(")).replace("LookPoint", "ClassicPositionInput.LookPoint"))
        probe = probe.replace("// RESIZED_LOOK", method(surface, "private static final class ResizedLook")
                              .replace("private static", "static", 1).replace("LookPoint", "ClassicPositionInput.LookPoint"))
        probe = probe.replace("// ACCESSIBILITY_METHODS", "\n".join(method(surface, start)
                              for start in ("public void onInitializeAccessibilityNodeInfo(",
                                            "public boolean performAccessibilityAction(",
                                            "private ClassicGesture.Hit currentForegroundFace(")
                              if start in surface))
        probe = probe.replace("// PLAYBACK_METHODS", "\n".join(method(playback, start) for start in (
            "boolean isForegroundPage(", "boolean canTrackPose(", "boolean touchable(")))
        probe += "\n" + gesture[gesture.index("final class ClassicGesture"):]
        for actor in ("ClassicFrame", "ClassicHitAreas", "ClassicGaze", "ClassicPosition", "ClassicPositionInput"):
            source = (COM / (actor + ".java")).read_text(encoding="utf-8")
            probe += "\n" + source[source.index("final class "):]
        # Keep the donor's routing and motion state executable, not a second candidate formula.
        original_view = ROOT / "reference/source/com/mimikko/live2d/view/Live2dView.java"
        source = original_view.read_text(encoding="utf-8")
        probe = probe.replace("// EXACT_DONOR_VIEW_TOUCH", method(source, "public boolean onTouchEvent("))
        probe = probe.replace("// EXACT_DONOR_VIEW_END", method(source, "public void Zw("))
        # Replay the actual donor's state, not a second hand-coded distance check.
        donor = (ROOT / "reference/source/def/TouchManager.java").read_text(encoding="utf-8")
        probe += "\n" + donor[donor.index("public class TouchManager"):].replace(
            "public class TouchManager", "class TouchManager", 1)
        with tempfile.TemporaryDirectory(prefix="m128-input-") as folder:
            path = Path(folder) / "ClassicForegroundInputProbe.java"
            path.write_text(probe, encoding="utf-8")
            result = subprocess.run(["java", str(path)], capture_output=True, text=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertIn("foreground/Home gesture controls passed", result.stdout)
            self.assertIn("M128 locked placement follow-through passed", result.stdout)
            self.assertIn("M128 carried gaze has no action authority", result.stdout)
            self.assertIn("M128_RESIZE_TOOL before=true stylus=true reactions=0", result.stdout)
            self.assertIn("M128_RESIZE_FRAMEWORK_CANCEL proven=false retired=true face=true invalidations=0",
                          result.stdout)
            self.assertIn("M128_RESIZE_FRAMEWORK_CANCEL proven=true retired=true face=true invalidations=1",
                          result.stdout)
            self.assertIn("M128 original pair survives extra contacts", result.stdout)
            self.assertRegex(result.stdout, r"M128 spare stylus scale=[0-9.]+ donor=[0-9.]+ pair saves=1")
            self.assertIn("M128 spare stylus never inherits placement authority", result.stdout)
            for first in (1, 2):
                for lifted in (0, 1):
                    self.assertRegex(result.stdout, rf"M128_MIXED_TOOL first={first} lifted={lifted} "
                                     r"donorScale=[0-9.]+ scale=[0-9.]+ moved=true donorSaves=1"
                                     r" saved=true followed=true ended=true")
            self.assertIn("M128 mixed tools keep exact placement authority", result.stdout)
            for mode in ("solo", "pair", "saved-pair", "covered"):
                self.assertIn("M128_DIRECT_CANCEL " + mode + " returned=true retired=true face=true", result.stdout)
