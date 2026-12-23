#!/usr/bin/env python3
"""Parse pinned overlay Java, then exercise exact native Companion methods with Android peers."""
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3/WorkspaceCompanionTouch.java"

VIEW = """
package android.view;

public class View {
    private Object parent;
    private final int x, y;
    public View(Object parent, int x, int y) { this.parent = parent; this.x = x; this.y = y; }
    public Object getParent() { return parent; }
    public void setTestParent(Object parent) { this.parent = parent; }
    public void getLocationOnScreen(int[] location) { location[0] = x; location[1] = y; }
}
"""

EVENT = """
package android.view;

public class MotionEvent {
    public static final int ACTION_DOWN = 0, ACTION_UP = 1, ACTION_MOVE = 2, ACTION_CANCEL = 3,
        ACTION_POINTER_DOWN = 5, TOOL_TYPE_FINGER = 1, TOOL_TYPE_STYLUS = 2;
    private final int action, finger, count, tool;
    private final long down, time;
    private final float rawX, rawY;
    private float x, y;
    public boolean recycled;
    public MotionEvent(int action, long down, long time, int finger, int count, int tool,
                       float x, float y) {
        this.action = action; this.down = down; this.time = time; this.finger = finger;
        this.count = count; this.tool = tool; this.rawX = this.x = x; this.rawY = this.y = y;
    }
    public static MotionEvent obtain(MotionEvent event) {
        MotionEvent copy = new MotionEvent(event.action, event.down, event.time, event.finger,
                event.count, event.tool, event.rawX, event.rawY);
        copy.x = event.x; copy.y = event.y;
        return copy;
    }
    public int getActionMasked() { return action; }
    public int getPointerCount() { return count; }
    public int getPointerId(int index) { return finger; }
    public int getToolType(int index) { return tool; }
    public long getDownTime() { return down; }
    public long getEventTime() { return time; }
    public float getRawX() { return rawX; }
    public float getRawY() { return rawY; }
    public float getX() { return x; }
    public float getY() { return y; }
    public void offsetLocation(float x, float y) { this.x += x; this.y += y; }
    public void recycle() { recycled = true; }
}
"""

CELL = """
package com.android.launcher3;

class CellLayout {
    void bindUnderlay(android.view.View child) { child.setTestParent(this); }
    void unbindUnderlay(android.view.View child) { if (child.getParent() == this) child.setTestParent(null); }
    final int ordinaryChildren = 2;
    boolean occupied, rtl;
    int blockCell = -1;
    final class Container {
        boolean invertLayoutHorizontally() { return rtl; }
    }
    Container getShortcutsAndWidgets() { return new Container(); }
    int getCountX() { return 4; }
    int getWidth() { return 100; }
    int getHeight() { return 100; }
    void pointToCellExact(int x, int y, int[] cell) { cell[0] = 3; cell[1] = 0; }
    Object getChildAt(int x, int y) { return occupied || x == blockCell ? this : null; }
}
"""


def registration_and_touch(launcher):
    if not SOURCE.exists():
        raise AssertionError("No passive Companion workspace observer is wired yet")

    def method(signature):
        start = launcher.index(signature)
        return launcher[start:launcher.index("\n    }", start) + len("\n    }")]

    registration_probe = Path(__file__).with_name("LauncherCompanionRegistrationProbe.java.in").read_text()
    registration_probe = registration_probe.replace(
        "$POPULATE", method("protected void populateCustomContentContainer()"))
    for marker, signature in (
        ("$RECONCILE", "private void reconcileOptionalCompanion()"),
        ("$PRESENTS", "private boolean presentsCompanion()"),
        ("$ROLE_SCREEN", "public long companionScreenId()"),
        ("$RETIRE", "private void retireOptionalCompanion()"),
        ("$ACTION", "private void updateOptionalCompanionAction()"),
        ("$CHANGE", "private void changeOptionalCompanion("),
        ("$REGISTER", "public boolean setCompanionWorkspaceTouchObserver("),
    ):
        registration_probe = registration_probe.replace(marker, method(signature))

    with tempfile.TemporaryDirectory(prefix="mimikko-companion-workspace-") as parent:
        parent = Path(parent)
        files = {}
        for name, data in {
            "android/view/View.java": VIEW,
            "android/view/MotionEvent.java": EVENT,
            "com/android/launcher3/CellLayout.java": CELL,
            "com/android/launcher3/LauncherCompanionRegistrationProbe.java": registration_probe,
            "com/android/launcher3/WorkspaceCompanionTouchProbe.java": (
                Path(__file__).with_name("WorkspaceCompanionTouchProbe.java.in").read_text()
            ),
        }.items():
            path = parent / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(data)
            files[name] = path
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                        "-d", str(parent), str(SOURCE), *map(str, files.values())], check=True)
        subprocess.run(["java", "-cp", str(parent), "com.android.launcher3.WorkspaceCompanionTouchProbe"],
                       check=True)

        subprocess.run(["java", "-cp", str(parent),
                        "com.android.launcher3.LauncherCompanionRegistrationProbe"], check=True)

def parse_native_sources(patched):
    # Check the entire generated files with their original context. Extracting individual methods
    # for the host behavior probe must not hide a stray brace or another native syntax error.
    with tempfile.TemporaryDirectory(prefix="mimikko-native-parse-") as temp:
        scanner = Path(temp) / "ParseNativeLauncher.java"
        scanner.write_text(r"""
import com.sun.source.util.JavacTask;
import java.nio.file.Path;
import java.util.Arrays;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.JavaFileObject;
import javax.tools.ToolProvider;

class ParseNativeLauncher {
    public static void main(String[] args) throws Exception {
        var compiler = ToolProvider.getSystemJavaCompiler();
        var messages = new DiagnosticCollector<JavaFileObject>();
        try (var files = compiler.getStandardFileManager(messages, null, null)) {
            var sources = files.getJavaFileObjectsFromPaths(Arrays.stream(args).map(Path::of).toList());
            var task = (JavacTask) compiler.getTask(null, files, messages,
                    Arrays.asList("-proc:none", "-source", "8", "-Xlint:-options"), null, sources);
            for (var unit : task.parse()) {
                if (unit.getTypeDecls().isEmpty()) {
                    throw new AssertionError("Native source did not contain a parsed type");
                }
            }
        }
        for (var message : messages.getDiagnostics()) {
            if (message.getKind() == Diagnostic.Kind.ERROR) {
                System.err.println(message);
                throw new AssertionError("Native Launcher3 syntax error");
            }
        }
    }
}
""", encoding="utf-8")
        subprocess.run(["java", str(scanner), *(str(patched / name) for name in (
            "Launcher.java", "CellLayout.java", "Workspace.java", "LauncherProvider.java", "LauncherModel.java",
            "model/BgDataModel.java", "model/LoaderTask.java", "model/LoaderResults.java", "util/PendingRequestArgs.java",
            "model/ModelWriter.java", "model/AddWorkspaceItemsTask.java"
        ))], check=True)
    print("WorkspaceCompanionTouchProbe: full generated native syntax parsed")


def main(patched):
    parse_native_sources(patched)
    launcher = (patched / "Launcher.java").read_text()
    registration_and_touch(launcher)
    cell = (patched / "CellLayout.java").read_text()
    workspace = (patched / "Workspace.java").read_text()
    entry = launcher.split("public boolean dispatchTouchEvent(MotionEvent ev)", 1)[1].split("\n    }", 1)[0]
    assert entry.index("mCompanionTouch.beforeDispatch(ev);") < entry.index("super.dispatchTouchEvent(ev)")
    assert entry.index("super.dispatchTouchEvent(ev)") < entry.index("mCompanionTouch.afterDispatch")
    assert entry.index("mCompanionTouch.afterDispatch") < entry.index("return handled;")
    fallback = cell.split("public boolean onTouchEvent(MotionEvent ev)", 1)[1].split("\n    }", 1)[0]
    assert fallback.index("boolean handled = super.onTouchEvent(ev);") < fallback.index(
        "mLauncher.recordCompanionCellTouch(this, ev);"
    )
    def body(source, signature):
        return source.split(signature, 1)[1].split("\n    }", 1)[0]

    for signature in ("protected void onPageBeginTransition()",
                      "protected void notifyPageSwitchListener(int prevPage)",
                      "protected void onDetachedFromWindow()"):
        assert "cancelCompanionWorkspaceTouch();" in body(workspace, signature), signature
    for signature in ("public void onWindowFocusChanged(boolean hasFocus)",
                      "protected void onPause()", "protected void onNewIntent(Intent intent)",
                      "public void onBackPressed()", "public void onDragStarted()",
                      "void showOverviewMode(boolean animated, boolean requestButtonFocus)",
                      "private void setState(State state)"):
        assert "cancelCompanionWorkspaceTouch();" in body(launcher, signature), signature
    rebind = body(launcher, "public void startBinding()")
    assert rebind.index("retireOptionalCompanion();") < rebind.index("mHomeServices.dispose();")
    owner = body(launcher, "void reconcileOptionalCompanion()")
    retire = body(launcher, "void retireOptionalCompanion()")
    assert retire.index("mCompanionTouch.setObserver(null, null);") < retire.index("old.dispose();")
    assert owner.index("new HomeCompanion(this, (owner, input)") < owner.index("page.bindUnderlay(")
    assert "setCompanionWorkspaceTouchObserver(owner, input == null ? null" in owner
    assert "input.observe(local);" in owner and "input.cancel();" in owner
    destroy = body(launcher, "public void onDestroy()")
    assert destroy.index("retireOptionalCompanion();") < destroy.index("mHomeServices.dispose();")
    classic_home = (ROOT / "app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java").read_text()
    accepts = body(classic_home, "private boolean acceptsInput(")
    assert "isPreparedOriginal()" in accepts and "owner.trial == null" in accepts
    registration = body(launcher, "public boolean setCompanionWorkspaceTouchObserver")
    assert "owner != mHomeCompanion" in registration and "owner.getParent()" in registration
    print("WorkspaceCompanionTouchProbe: native fallback/dispatch/lifecycle hooks ordered")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-companion-workspace-touch-probe.py path/to/patched/launcher3")
    main(Path(sys.argv[1]))
