"""Exercise M234 rotation through the exact owner and native Workspace hook."""
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

from test_weekly_wallpaper_home import APP, ROOT, STUBS


@unittest.skipUnless(shutil.which("java"), "JDK required")
class RotatingWallpaperHomeTest(unittest.TestCase):
    def test_native_route_arms_only_around_release_and_checks_settlement(self):
        section = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8").split(
            "diff --git a/src/com/android/launcher3/Workspace.java ", 1)[1].split("diff --git ", 1)[0]
        dispatch = section.split("+    public boolean dispatchTouchEvent(MotionEvent event)", 1)[1].split("@@", 1)[0]
        self.assertIn("event.getToolType(0) == MotionEvent.TOOL_TYPE_FINGER", dispatch)
        self.assertLess(dispatch.index("wallpaper.beginRelease()"), dispatch.index("super.dispatchTouchEvent(event)"))
        self.assertGreater(dispatch.index("wallpaper.finishRelease()"), dispatch.index("super.dispatchTouchEvent(event)"))
        self.assertIn("MotionEvent.ACTION_POINTER_DOWN || action == MotionEvent.ACTION_CANCEL", dispatch)
        self.assertLess(section.index("wallpaper.expect(getChildAt(getCurrentPage()), getChildAt(whichPage), immediate)"),
                        section.index("super.snapToPage(whichPage, delta"))
        self.assertIn("getChildAt(getNextPage()), isPageInTransition(), mLauncher.canOpenHomeMenu()", section)
        self.assertEqual(section.count("mLauncher.wallpaperPageSettled()"), 1)

    def test_native_non_touch_routes_keep_explicit_action_and_same_page_ownership(self):
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        section = patch.split("diff --git a/src/com/android/launcher3/Workspace.java ", 1)[1].split(
            "diff --git ", 1)[0]
        self.assertIn("() -> super.dispatchUnhandledMove(focused, direction)", section)
        self.assertIn("() -> super.performAccessibilityAction(action, arguments)", section)
        self.assertIn("action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD", section)
        self.assertIn("action == AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD", section)
        self.assertIn("wallpaper.finishNavigation(ticket, handled && getChildAt(getNextPage()) == to)", section)
        self.assertNotIn("requestChildFocus", section)

        donor = ROOT / "reference/source"
        pager = (donor / "com/android/launcher3/PagedView.java").read_text(encoding="utf-8")
        self.assertIn("ar(getCurrentPage() - 1);", pager)
        self.assertIn("ar(getCurrentPage() + 1);", pager)
        self.assertIn("lS();", pager.split("public boolean performAccessibilityAction", 1)[1])
        self.assertIn("lR();", pager.split("public boolean performAccessibilityAction", 1)[1])
        self.assertIn("if (!z) {\n            at(nextPage);", pager)
        workspace = (donor / "com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java").read_text(
            encoding="utf-8").split("protected void at(int i)", 1)[1].split("@Override", 1)[0]
        self.assertIn("if (i != getNextPage())", workspace)
        self.assertIn("this.pD.kn();", workspace)

    def test_only_installed_focused_key_listeners_arm_wallpaper_navigation(self):
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        helper = patch.split("diff --git a/src/com/android/launcher3/FocusHelper.java ", 1)[1].split(
            "diff --git ", 1)[0]
        self.assertEqual(helper.count("return FocusHelper.dispatchWallpaperKey(v, keyCode, event,"), 2)
        self.assertIn("() -> FocusHelper.handleIconKeyEvent(v, keyCode, event)", helper)
        self.assertIn("() -> FocusHelper.handleHotseatButtonKeyEvent(v, keyCode, event)", helper)
        self.assertIn("event.getAction() != KeyEvent.ACTION_DOWN", helper)
        self.assertIn("event.isCanceled()", helper)
        self.assertNotIn("FullscreenKeyEventListener", helper)
        workspace = patch.split("diff --git a/src/com/android/launcher3/Workspace.java ", 1)[1].split(
            "diff --git ", 1)[0]
        self.assertIn("!source.isFocused() || !source.hasWindowFocus()", workspace)
        self.assertIn("wallpaperNavigationPage(start - 1), wallpaperNavigationPage(start + 1)", workspace)
        self.assertIn("handled && source.isAttachedToWindow() && source.hasWindowFocus()", workspace)

    def test_page_identity_and_foreground_owner(self):
        sources = STUBS | {
            name: (APP / name).read_text(encoding="utf-8")
            for name in ("WallpaperWeeklyHome.java", "WallpaperPageTurn.java", "WallpaperSlots.java")
        }
        names = ("WallpaperPageTurnProbe", "WallpaperRotatingHomeProbe")
        for name in names:
            sources[name + ".java"] = (ROOT / "tests/analysis" / (name + ".java.in")).read_text(encoding="utf-8")
        java = shutil.which("java")
        with tempfile.TemporaryDirectory(prefix="m234-native-turn-") as path:
            for name, source in sources.items():
                Path(path, name).write_text(source, encoding="utf-8")
            compiled = subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main",
                                       "-source", "8", "-target", "8", "-Xlint:-options",
                                       "-d", ".", *sources], cwd=path, capture_output=True, timeout=30)
            self.assertEqual(compiled.returncode, 0, compiled.stderr.decode())
            for name in names:
                ran = subprocess.run([java, "-cp", ".", "com.android.launcher3." + name],
                                     cwd=path, capture_output=True, timeout=25)
                self.assertEqual(ran.returncode, 0, ran.stderr.decode())
                self.assertIn("passed", ran.stdout.decode())
