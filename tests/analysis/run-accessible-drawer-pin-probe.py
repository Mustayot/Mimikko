#!/usr/bin/env python3
"""Run the pinned native Drawer Add, close ownership and ordinary writer against disposable SQLite."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
NATIVE = Path("src/com/android/launcher3")
BLOBS = {
    "accessibility/LauncherAccessibilityDelegate.java": "a0ad07aeb169150e31056939ebb6d1e48aeee25d",
    "Launcher.java": "32af05900832475ec82b23d2dd7e77b8bd3eb13b",
    "LauncherStateTransitionAnimation.java": "e2474900da0501064b559999b8f0849fcacf70a4",
    "Workspace.java": "37ee6d751b163ff051700f41b500e54182bb907d",
    "model/ModelWriter.java": "032ed780d607f703c472ed16b07f843d7bf703c3",
    "allapps/AllAppsTransitionController.java": "743b16ef19fdc5abc89afe26fb4b75ef201e3ae5",
    "keyboard/CustomActionsPopup.java": "938955ca2c6068f46c754bf64f31092277605591",
    "allapps/AllAppsContainerView.java": "4eba5c6df667fc2aba068e922d58dc383a3a64f9",
}


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + len("\n    }")]



def compile_sdk(work, sdk, launch_methods, methods, popup):
    """Type-check the changed native admission/return against actual Android View APIs."""
    source = work / "AccessibleDrawerSdkScope.java"
    source.write_text("""
import android.app.Activity;
import android.animation.AnimatorSet;
import android.os.Handler;
import android.view.View;
import android.view.ViewGroup;
import android.view.Menu;
import android.view.MenuItem;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityNodeInfo.AccessibilityAction;
import android.widget.PopupMenu;
import android.widget.PopupMenu.OnMenuItemClickListener;
import android.content.Context;
import android.util.Log;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

final class AccessibleDrawerSdkScope {
    static final class DeviceProfile {}
    static final class DrawerBatchAdd { boolean active(){return false;} void dismiss(){} }
    static final class Touch { void cancel(){} }
    static final class WorkspaceMenu {
        Touch touch=new Touch();
        DrawerBatchAdd drawerBatchAdd(){return null;}
    }
    static final class AbstractFloatingView {
        static Object getTopOpenView(Launcher owner){return null;}
        static void closeAllOpenViews(Launcher owner){}
    }
    static final class Callback { void onWindowFocusChanged(boolean focused){} }
    static final class AccessibilityOwner { boolean isInAccessibleDrag(){return false;} }
    static final class DragController { boolean isDragging(){return false;} }
    static final class AllAppsController {
        boolean isTransitioning(){return false;}
        float getProgress(){return 0f;}
        void requestClassicReturn(boolean requested){}
    }
    static final class Transition {
        AnimatorSet mCurrentAnimation;
        void startAnimationToWorkspace(Launcher.State from,Workspace.State state,Workspace.State to,boolean animated,Runnable done){}
        void startAnimationToAllApps(boolean animated){}
        void startAnimationToWidgets(boolean animated){}
    }
    static final class HomePages { static final long COMPANION=0; }
    static final class LauncherSettings { static final class Favorites { static final int CONTAINER_DESKTOP=-100; }}
    static final class R {
        static final class string { static final int item_added_to_workspace=1; }
        static final class id { static final int action_add_to_workspace=1; }
    }
    static final class LauncherAccessibilityDelegate {
        void addSupportedActions(View host,AccessibilityNodeInfo info,boolean keyboard){}
        boolean performAction(View host,ItemInfo item,int action){return false;}
    }
    static final class PopupContainerWithArrow {
        static PopupContainerWithArrow getOpen(Launcher launcher){return null;}
        LauncherAccessibilityDelegate getAccessibilityDelegate(){return null;}
    }
    static class ItemInfo { int spanX=1,spanY=1; }
    static class AppInfo extends ItemInfo { ShortcutInfo makeShortcut(){return null;} }
    static class ShortcutInfo extends ItemInfo {}
    static final class ModelWriter { void addItemToDatabase(ItemInfo row,long container,long screen,int x,int y){} }
    static final class CellLayout extends ViewGroup {
        CellLayout(Context ctx){super(ctx);}
        protected void onLayout(boolean changed,int l,int t,int r,int b){}
        boolean findCellForSpan(int[] at,int x,int y){return false;}
        boolean isRegionVacant(int x,int y,int w,int h){return false;}
    }
    static final class Workspace extends ViewGroup {
        enum State { NORMAL, NORMAL_HIDDEN, OVERVIEW }
        Workspace(Context ctx){super(ctx);}
        protected void onLayout(boolean changed,int l,int t,int r,int b){}
        boolean isTouchActive(){return false;}
        boolean isSwitchingState(){return false;}
        boolean isPageInTransition(){return false;}
        int getCurrentPage(){return 0;}
        int getNextPage(){return 0;}
        View getPageAt(int page){return getChildAt(page);}
        State getState(){return State.NORMAL;}
        CellLayout getScreenWithId(long id){return null;}
        long getScreenIdForPageIndex(int page){return -1;}
        java.util.Set<Long> drawerTargetPinIds(AppInfo app){return Collections.emptySet();}
        ArrayList<Long> getScreenOrder(){return new ArrayList<>();}
        boolean hasCustomContent(){return false;}
        void addExtraEmptyScreen(){}
        long commitExtraEmptyScreen(){return -1;}
    }
    static final class Launcher extends Activity {
        enum State { WORKSPACE,APPS,WIDGETS,APPS_SPRING_LOADED,WIDGETS_SPRING_LOADED }
        boolean mHomeResumed,mPaused,mHasFocus;
        State mState;
        Runnable mAccessibleDrawerReturn,mExitSpringLoadedModeRunnable;
        KeyboardDrawerAdd mKeyboardDrawerAdd;
        Workspace mWorkspace;
        Handler mHandler;
        DragController mDragController;
        AccessibilityOwner mAccessibilityDelegate;
        AllAppsController mAllAppsController;
        Transition mStateTransitionAnimation;
        WorkspaceMenu mWorkspaceMenu;
        ViewGroup mAppsView;
        View mAllAppsButton,mOverviewPanel;
        Callback mLauncherCallbacks;
        boolean isWorkspaceLocked(){return false;}
        boolean isAppsViewVisible(){return false;}
        boolean ownsCompanionDesktopCell(CellLayout layout){return false;}
        long explicitDrawerRevision(){return 0;}
        DrawerBatchAdd drawerBatchAdd(){return null;}
        boolean ownsExplicitDrawerApp(AppInfo app,long revision){return false;}
        DeviceProfile getDeviceProfile(){return null;}
        Workspace getWorkspace(){return mWorkspace;}
        LauncherAccessibilityDelegate getAccessibilityDelegate(){return null;}
        DragController getDragController(){return mDragController;}
        ModelWriter getModelWriter(){return null;}
        void bindItems(List<ItemInfo> list,boolean animate){}
        void updateSoftInputMode(){}
        void markAppsViewShown(){}
        void tryAndUpdatePredictedApps(){}
        void cancelCompanionWorkspaceTouch(){}
        void revokeWeeklyWallpaperVisit(){}
        void cancelNotesDrawerTouch(){}
        void updateOverviewHomePage(){}
        void interruptOverviewPageDrop(){}
        void maybeOfferHomeRoleReminder(){}
""" + launch_methods + """
    }
    final Launcher mLauncher=null;
    static final String TAG="AccessibleDrawer";
    void announceConfirmation(int which){}
""" + methods + """
""" + popup[popup.index("public class CustomActionsPopup"):].replace(
        "public class CustomActionsPopup", "static class CustomActionsPopup", 1).replace(
        "    private List<AccessibilityAction> getActionList()",
        '    @SuppressWarnings({"unchecked", "deprecation"})\n    private List<AccessibilityAction> getActionList()', 1) + """
}
""")
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
                    "-Xlint:all,-options", "-Werror", "-classpath", str(sdk.resolve(strict=True)),
                    "-d", "sdk-classes", str(source)], cwd=work, check=True)
    print("Native Drawer admission, lifecycle and placement Java 8 Android SDK type-check PASS")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3", type=Path, help="root of the pinned upstream Launcher3 source")
    parser.add_argument("--android-jar", type=Path, help="optional Android SDK API type-check")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="mimikko-drawer-pin-") as tmp:
        work = Path(tmp)
        patch = (ROOT / "app/launcher3.patch").read_text()
        parts = re.split(r"(?=^diff --git )", patch, flags=re.M)
        for name, blob in BLOBS.items():
            path = NATIVE / name
            pinned = options.launcher3 / path
            assert subprocess.check_output(["git", "hash-object", pinned], text=True).strip() == blob
            native = work / path
            native.parent.mkdir(parents=True, exist_ok=True)
            native.write_bytes(pinned.read_bytes())
            selected = [part for part in parts if part.startswith(f"diff --git a/{path} ")]
            assert len(selected) == 1, path
            change = work / "native.patch"
            change.write_text(selected[0])
            subprocess.run(["git", "apply", "--unidiff-zero", "--whitespace=error", str(change)], cwd=work, check=True)
        source = (work / NATIVE / "accessibility/LauncherAccessibilityDelegate.java").read_text()
        start = source.index("        } else if (action == ADD_TO_WORKSPACE) {")
        end = source.index("        } else if (action == MOVE_TO_WORKSPACE) {", start)
        add = source[start:end].replace("        } else if", "        if", 1) + "        }"
        methods = "\n".join(method(source, signature) for signature in (
            "private boolean addDrawerAppToWorkspace(", "private boolean ownsDrawerPinPage(",
            "protected long findSpaceOnWorkspace(",
        ))
        launcher = (work / NATIVE / "Launcher.java").read_text()
        launch_methods = "\n".join(method(launcher, signature) for signature in (
            "public boolean returnFromDrawerForAccessibility(", "private boolean ownsAccessibleDrawerAnchor(",
            "private final class KeyboardDrawerAdd", "public boolean beginKeyboardDrawerAdd(",
            "private boolean ownsKeyboardDrawerAdd(", "public boolean selectKeyboardDrawerAdd(",
            "public void dismissKeyboardDrawerAdd(", "private void keyboardDrawerWindowFocusChanged(",
            "private void scheduleKeyboardDrawerAdd(", "public void retireKeyboardDrawerAdd()",
            "public void cancelKeyboardDrawerAdd(", "public void retireKeyboardDrawerAddForAnchor(",
            "private boolean settledAccessibleDrawer(",
            "void retireAccessibleDrawerReturn(", "void cancelAccessibleDrawerReturn(",
            "public boolean showWorkspace(boolean animated, Runnable", "private void setState(State state)",
            "public void showAppsView(", "private boolean showAppsOrWidgets(",
            "public void onWindowFocusChanged(", "void showOverviewMode(boolean animated, boolean",
        ))
        transition = (work / NATIVE / "LauncherStateTransitionAnimation.java").read_text()
        entry = method(transition, "public void startAnimationToWorkspace(")
        overlay = method(transition, "private void startAnimationToWorkspaceFromOverlay(")
        pullup = overlay[overlay.index("} else if (animType == PULLUP)"):]
        first = pullup.index("new AnimatorListenerAdapter()")
        last = pullup.index("            });", first)
        listener = pullup[first:last].rstrip() + "}"
        # The callback precedes the controller listener's settled progress/visibility.
        assert pullup.index("onCompleteRunnable.run()") < pullup.index("mAllAppsController.animateToWorkspace(")
        controller = (work / NATIVE / "allapps/AllAppsTransitionController.java").read_text()
        close = method(controller, "public boolean animateToWorkspace(")
        assert close.index("finishPullDown();") < close.index("cleanUpAnimation();") < close.index("mDetector.finishedScrolling();")
        assert "setProgress(1f)" in method(controller, "public void finishPullDown()")
        workspace = (work / NATIVE / "Workspace.java").read_text()
        for signature in ("protected void onPageBeginTransition()", "protected void notifyPageSwitchListener(int prevPage)"):
            assert "retireAccessibleDrawerReturn()" in method(workspace, signature)
        for signature in ("protected void onPause()", "public void onDestroy()", "public void onDragStarted()",
                          "public void onBackPressed()", "public void startBinding()"):
            assert "retireAccessibleDrawerReturn()" in method(launcher, signature)
        writer = (work / NATIVE / "model/ModelWriter.java").read_text()
        pin_writer = method(writer, "public void addItemToDatabase(")
        drawer = (work / NATIVE / "allapps/AllAppsContainerView.java").read_text()
        assert "retireKeyboardDrawerAddForAnchor(icon)" in method(drawer, "void onDrawerIconWillBind(")
        for signature in ("public boolean onKeyDown(", "public boolean onKeyShortcut(",
                          "protected void onNewIntent(", "public boolean dispatchTouchEvent("):
            assert "retireKeyboardDrawerAdd()" in method(launcher, signature)
        menu = (ROOT / "app/src/main/java/com/android/launcher3/WorkspaceMenu.java").read_text()
        assert "retireKeyboardDrawerAdd()" in method(menu, "void retireExplicitDrawerVisit()")
        popup = (work / NATIVE / "keyboard/CustomActionsPopup.java").read_text()
        popup_methods = "\n".join(method(popup, signature) for signature in (
            "public CustomActionsPopup(", "public boolean show()", "public boolean onMenuItemClick("))
        keyboard_case = method(launcher, "public boolean onKeyShortcut(")
        keyboard_case = keyboard_case[keyboard_case.index("                case KeyEvent.KEYCODE_O:"):]
        keyboard_case = keyboard_case[:keyboard_case.index("                    break;") + len("                    break;")]
        assert "if (new CustomActionsPopup(this, getCurrentFocus()).show())" in keyboard_case
        # Exact pinned allocation and worker insertion, with a disposable host provider.
        test = work / "AccessibleDrawerPinProbe.java"
        test.write_text(Path(__file__).with_name("AccessibleDrawerPinProbe.java.in").read_text()
                        .replace("$ACTION", add).replace("$METHODS", methods)
                        .replace("$LAUNCHER", launch_methods).replace("$TRANSITION", entry)
                        .replace("$RETURN_LISTENER", listener)
                        .replace("$PIN_IDS", method(workspace, "public java.util.Set<Long> drawerTargetPinIds("))
                        .replace("$PIN_WRITER", pin_writer)
                        .replace("$PAGE_BEGIN", method(workspace, "protected void onPageBeginTransition()"))
                        .replace("$POPUP", popup_methods)
                        .replace("$KEYBOARD_CASE", keyboard_case))
        view = work / "ViewParent.java"
        view.write_text("package android.view; public interface ViewParent { ViewParent getParent(); }\n")
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
                        "-Xlint:all,-options", "-Werror", "-d", "classes", str(view), str(test)],
                       cwd=work, check=True)
        subprocess.run(["java", "-cp", "classes", "AccessibleDrawerPinProbe"], cwd=work, check=True)
        if options.android_jar:
            # Delegate's native findSpace method is shared and already verified by the host
            # controls; the SDK scope exercises it with actual Android View types.
            compile_sdk(work, options.android_jar, launch_methods, methods, popup)


if __name__ == "__main__":
    main()
