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
}


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + len("\n    }")]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3", type=Path, help="root of the pinned upstream Launcher3 source")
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
            "public boolean returnFromDrawerForAccessibility(", "private boolean settledAccessibleDrawer(",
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
        # Exact pinned allocation and worker insertion, with a disposable host provider.
        test = work / "AccessibleDrawerPinProbe.java"
        test.write_text(Path(__file__).with_name("AccessibleDrawerPinProbe.java.in").read_text()
                        .replace("$ACTION", add).replace("$METHODS", methods)
                        .replace("$LAUNCHER", launch_methods).replace("$TRANSITION", entry)
                        .replace("$RETURN_LISTENER", listener)
                        .replace("$PIN_IDS", method(workspace, "public java.util.Set<Long> drawerTargetPinIds("))
                        .replace("$PIN_WRITER", pin_writer))
        view = work / "ViewParent.java"
        view.write_text("package android.view; public interface ViewParent { ViewParent getParent(); }\n")
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
                        "-Xlint:all,-options", "-Werror", "-d", "classes", str(view), str(test)],
                       cwd=work, check=True)
        subprocess.run(["java", "-cp", "classes", "AccessibleDrawerPinProbe"], cwd=work, check=True)


if __name__ == "__main__":
    main()
