"""Ordinary Apps-button/return timing and native integration boundaries."""
import pathlib
import shutil
import subprocess
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
TRACK = ROOT / "app/src/main/java/com/android/launcher3/allapps/DrawerTransitionTrack.java"


class DrawerTransitionTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_java_track(self):
        with tempfile.TemporaryDirectory() as work:
            main = pathlib.Path(work) / "Probe.java"
            main.write_text("""
final class Probe {
    static void check(boolean ok) { if (!ok) throw new AssertionError(); }
    public static void main(String[] args) {
        DrawerTransitionTrack s = new DrawerTransitionTrack();
        Object a = new Object(), b = new Object();
        check(!s.owns(null) && !s.clear() && s.DURATION_MS == 250);
        s.start(a, true);
        check(s.owns(a) && !s.owns(b));
        check(s.offset(1083, 1f) == 270 && s.offset(1083, 0f) == 0);
        check(s.opacity(1f) == 0f && s.opacity(0f) == 1f && !s.dismissed(1f));
        s.start(b, false);
        check(!s.owns(a) && s.owns(b));
        check(s.offset(1080, 0.25f) == 0 && s.opacity(0f) == 1 && s.opacity(0.25f) == .75f);
        check(s.opacity(.5f) == 0 && s.opacity(1f) == 0);
        check(!s.dismissed(.499f) && s.dismissed(.5f) && s.dismissed(1f));
        check(s.clear() && !s.owns(b) && !s.clear());
    }
}""" + TRACK.read_text(encoding="utf-8").split(";", 1)[1], encoding="utf-8")
            subprocess.run(["java", str(main)], check=True)

    def test_integration_boundaries(self):
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        for clause in ("v == mAllAppsButton && mHomeResumed", "requestClassicButton(false)",
                       "mState == State.APPS", "requestClassicReturn(false)",
                       "mClassicButton && mDetector.isIdleState() && mProgress == 1f",
                       "mClassicReturn && mDetector.isIdleState() && mProgress == 0f",
                       "mAppsView.isAttachedToWindow() && mAppsView.hasWindowFocus()",
                       "if (mClassic.owns(animation)) retireClassicPaint()",
                       "content.setTranslationY(mClassic.offset", "content.setAlpha(mClassic.opacity",
                       "if (mClassic.dismissed(progress))", "mClassicHidDrawer = true",
                       "mAppsView.setVisibility(View.INVISIBLE)", "clearClassicPaint(false)",
                       "mAllAppsController.retireClassicPaint()"):
            self.assertIn(clause, patch)
