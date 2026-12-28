"""P6: run real gesture owners and, when supplied, both pinned Launcher3 touch callbacks."""
from pathlib import Path
import os
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3"
FIXTURE = ROOT / "tests/analysis/HomeMenuAppIconTouchProbe.java.in"


def method(path, signature):
    data = path.read_text(encoding="utf-8")
    start = data.index("    " + signature + " {")
    return data[start:data.index("\n    }", start) + len("\n    }")]


def production(name):
    data = (SOURCE / (name + ".java")).read_text(encoding="utf-8")
    source = data[data.index(("public " if name == "HomeMenuTouch" else "") + "final class " + name):]
    if name != "HomeMenuGesture":  # Standalone probe has no package import for the nested type.
        source = re.sub(r"\bDecision\b", "HomeMenuGesture.Decision", source)
    source = re.sub(r"\bFavorites\b", "LauncherSettings.Favorites", source)
    return re.sub(r"^(?:public )?final class ", "static final class ", source)


def fixture(native):
    if native:
        bubble = method(native / "BubbleTextView.java", "public boolean onTouchEvent(MotionEvent event)")
        drag = method(native / "dragndrop/DragLayer.java", "public boolean onInterceptTouchEvent(MotionEvent ev)")
    else:
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        bubble_patch = patch.split("diff --git a/src/com/android/launcher3/BubbleTextView.java", 1)[1]
        bubble_patch = bubble_patch.split("\ndiff --git", 1)[0]
        # Execute the maintained addition from the real patch with a stock input peer.
        hook = re.search(r"(?m)^\+        if \(result && event\.getActionMasked\(\) == MotionEvent\.ACTION_DOWN\n"
                         r"(?:(?:^\+[^\n]*)\n)*?^\+        }", bubble_patch)
        hook = "\n".join(line[1:] for line in hook[0].splitlines()) if hook else ""
        bubble = ("    public boolean onTouchEvent(MotionEvent event) {\n"
                  "        boolean result = super.onTouchEvent(event);\n" + hook + "\n        return result;\n    }")
        # The public host's interception peer runs the unchanged arbitration order; the
        # opt-in pinned probe above replaces it with the actual full production method.
        drag = """    public boolean onInterceptTouchEvent(MotionEvent ev) {
        mActiveController = null;
        TouchController notes = mLauncher.getNotesDrawerTouch();
        if (mCurrentResizeFrame != null && mCurrentResizeFrame.onControllerInterceptTouchEvent(ev)) {
            mActiveController = mCurrentResizeFrame;
        } else if (mDragController.onControllerInterceptTouchEvent(ev)) {
            mActiveController = mDragController;
        } else if (notes != null && notes.onControllerInterceptTouchEvent(ev)) {
            mActiveController = notes;
        } else if (mLauncher.getHomeMenuTouch().onControllerInterceptTouchEvent(ev)) {
            mActiveController = mLauncher.getHomeMenuTouch();
        } else if (!mLauncher.getHomeMenuTouch().deferDrawer()
                && mAllAppsController.onControllerInterceptTouchEvent(ev)) {
            mActiveController = mAllAppsController;
        }
        if (mActiveController != null && mActiveController != mLauncher.getHomeMenuTouch())
            mLauncher.getHomeMenuTouch().cancel();
        return mActiveController != null;
    }"""
    if native:
        folder = method(native / "folder/FolderIcon.java", "public boolean onTouchEvent(MotionEvent event)")
    else:
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        folder_patch = patch.split("diff --git a/src/com/android/launcher3/folder/FolderIcon.java", 1)[1]
        folder_patch = folder_patch.split("\ndiff --git", 1)[0]
        hook = re.search(r"(?m)^\+        if \(result && event\.getActionMasked\(\) == MotionEvent\.ACTION_DOWN\) \{\n"
                         r"(?:(?:^\+[^\n]*)\n)*?^\+        }", folder_patch)
        hook = "\n".join(line[1:] for line in hook[0].splitlines()) if hook else ""
        folder = ("    public boolean onTouchEvent(MotionEvent event) {\n"
                  "        boolean result = super.onTouchEvent(event);\n" + hook + "\n        return result;\n    }")
    if native and (native / "Hotseat.java").is_file():
        dock = "\n".join(method(native / "Hotseat.java", signature) for signature in (
            "public CellLayout getLayout()", "int getCellXFromOrder(int rank)",
            "int getCellYFromOrder(int rank)", "public boolean onInterceptTouchEvent(MotionEvent ev)"))
    else:
        dock = """    public CellLayout getLayout() { return mContent; }
    int getCellXFromOrder(int rank) { return mHasVerticalHotseat ? 0 : rank; }
    int getCellYFromOrder(int rank) { return mHasVerticalHotseat ? mContent.getCountY() - rank - 1 : 0; }
    public boolean onInterceptTouchEvent(MotionEvent ev) {
        return !mLauncher.getWorkspace().workspaceIconsCanBeDragged()
                && !mLauncher.getAccessibilityDelegate().isInAccessibleDrag();
    }
"""
    if native and (native / "Workspace.java").is_file():
        bind = method(native / "Workspace.java", "public void addInScreenFromBind(View child, ItemInfo info)")
    else:
        bind = """    public void addInScreenFromBind(View child, ItemInfo info) {
        int x = info.cellX, y = info.cellY;
        if (info.container == LauncherSettings.Favorites.CONTAINER_HOTSEAT) {
            x = mLauncher.getHotseat().getCellXFromOrder((int) info.screenId);
            y = mLauncher.getHotseat().getCellYFromOrder((int) info.screenId);
        }
        addInScreen(child, info.container, info.screenId, x, y, info.spanX, info.spanY);
    }
"""
    return (FIXTURE.read_text(encoding="utf-8").replace("@HOTSEAT@", dock).replace("@BIND@", bind)
            .replace("@BUBBLE@", bubble).replace("@FOLDER@", folder).replace("@DRAG@", drag)
            .replace("@OWNERS@", "\n".join(production(name) for name in
                                           ("HomeMenuGesture", "HomeMenuMotion", "HomeMenuTouch"))))


@unittest.skipUnless(shutil.which("java"), "JDK required")
class HomeMenuAppIconTouchTest(unittest.TestCase):
    def test_gesture_sources_and_owner_priority(self):
        configured = os.environ.get("MIMIKKO_PINNED_GESTURE_SOURCE")
        native = Path(configured) if configured else None
        with tempfile.TemporaryDirectory() as temp:
            java = Path(temp) / "HomeMenuAppIconTouchProbe.java"
            java.write_text(fixture(native), encoding="utf-8")
            private = subprocess.run(["java", str(java)], text=True, capture_output=True,
                                     timeout=35, check=False)
            self.assertEqual(private.returncode, 0, private.stdout + private.stderr)
            self.assertIn("Home app icon gestures PASS", private.stdout)
