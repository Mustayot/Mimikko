"""Source and synthetic geometry controls for the ordinary P3 workspace markers."""
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java"


class ClassicWorkspaceMarkersTest(unittest.TestCase):
    def test_only_ordinary_portrait_workspace_draw_is_replaced(self):
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        path = "src/com/android/launcher3/pageindicators/PageIndicatorLineCaret.java"
        self.assertIn(f"diff --git a/{path} b/{path}", patch,
                      "ordinary portrait Workspace still draws the stock line")
        route = patch.split(f"diff --git a/{path} b/{path}", 1)[1].split("diff --git ", 1)[0]
        self.assertIn("workspace.getPageIndicator() == this", route)
        self.assertIn("workspace.getState() == com.android.launcher3.Workspace.State.NORMAL", route)
        self.assertIn("!workspace.isSwitchingState()", route)
        self.assertIn("!mLauncher.isAllAppsVisible()", route)
        self.assertIn("!mLauncher.isWorkspaceLoading()", route)
        self.assertIn("workspace::getScreenIdForPageIndex", route)
        self.assertIn("workspace.getCurrentPage()", route)
        self.assertIn("workspace.getScrollX(), workspace::getScrollForPage", route)
        self.assertIn("workspace.isLaidOut() && !workspace.isLayoutRequested()", route)
        self.assertIn("postInvalidateOnAnimation();", route)
        self.assertIn("protected void onDetachedFromWindow()", route)
        self.assertNotIn("onFinishInflate()", route)
        self.assertNotIn("all_apps_handle", route)
        self.assertNotIn("setAccessibilityDelegate", route)
        self.assertNotIn("setContentDescription", route)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_bound_page_id_projection_and_marker_fit(self):
        markers = JAVA / "com/android/launcher3/pageindicators/ClassicWorkspaceMarkers.java"
        travel = markers.with_name("WorkspaceMarkerTravel.java")
        source = markers.read_text(encoding="utf-8")
        source = "\n".join(line for line in source.splitlines()
                           if not line.startswith("import android."))
        probe = (ROOT / "tests/analysis/ClassicWorkspaceMarkerProbe.java.in").read_text(encoding="utf-8")
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        native = patch.split("diff --git a/src/com/android/launcher3/pageindicators/"
                             "PageIndicatorLineCaret.java ", 1)[1].split("diff --git ", 1)[0]
        added = "\n".join(line[1:] for line in native.splitlines()
                          if line.startswith("+") and not line.startswith("+++"))
        begin = added.index("    private boolean usesClassicWorkspaceMarkers(")
        end = added.index("    @Override", begin)
        helpers = added[begin:end].replace("com.android.launcher3.Workspace", "Workspace")
        helpers = helpers.replace("android.content.res.Configuration", "Configuration")
        helpers = helpers.replace("android.animation.ValueAnimator.areAnimatorsEnabled()", "animations")
        helpers = helpers.replace("android.os.SystemClock.uptimeMillis()", "time")
        draw = next(line for line in added.splitlines()
                    if "if (drawClassicWorkspaceMarkers(canvas)) return;" in line)
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / markers.name).write_text(source, encoding="utf-8")
            fixture = root / "ClassicWorkspaceMarkerProbe.java"
            fixture.write_text(probe.replace("$DRAW_ROUTE", draw).replace("$HELPERS", helpers),
                               encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            root / markers.name, travel, fixture], check=True, timeout=30)
            result = subprocess.run(
                ["java", "-cp", tmp, "com.android.launcher3.pageindicators.ClassicWorkspaceMarkerProbe"],
                text=True, capture_output=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("38 workspace marker controls passed", result.stdout)
