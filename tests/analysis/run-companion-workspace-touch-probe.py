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
    public boolean isShown() { return true; }
    public boolean isAttachedToWindow() { return parent != null; }
    public void setTestParent(Object parent) { this.parent = parent; }
    public void getLocationOnScreen(int[] location) { location[0] = x; location[1] = y; }
}
"""

EVENT = """
package android.view;

public class MotionEvent {
    public static final int ACTION_DOWN = 0, ACTION_UP = 1, ACTION_MOVE = 2, ACTION_CANCEL = 3,
        ACTION_POINTER_DOWN = 5, ACTION_POINTER_UP = 6, TOOL_TYPE_FINGER = 1, TOOL_TYPE_STYLUS = 2,
        FLAG_CANCELED = 32;
    private final int action, index, flags;
    private final int[] ids, tools;
    private final long down, time;
    private final float rawX, rawY;
    private final float[] x, y;
    public boolean recycled;
    public MotionEvent(int action, long down, long time, int finger, int count, int tool, float x, float y) {
        this(action, count == 2 ? 1 : 0, 0, down, time,
                count == 1 ? new int[]{finger} : new int[]{finger, finger + 1},
                count == 1 ? new int[]{tool} : new int[]{tool, tool},
                count == 1 ? new float[]{x} : new float[]{x, x + 35},
                count == 1 ? new float[]{y} : new float[]{y, y + 15});
    }
    public MotionEvent(int action, int index, int flags, long down, long time, int[] ids, int[] tools,
            float[] x, float[] y) {
        this(action, index, flags, down, time, ids, tools, x, y, x[0], y[0]);
    }
    private MotionEvent(int action, int index, int flags, long down, long time, int[] ids, int[] tools,
            float[] x, float[] y, float rawX, float rawY) {
        this.action = action; this.index = index; this.flags = flags; this.down = down; this.time = time;
        this.ids = ids.clone(); this.tools = tools.clone(); this.x = x.clone(); this.y = y.clone();
        this.rawX = rawX; this.rawY = rawY;
    }
    public static MotionEvent obtain(MotionEvent e) {
        return new MotionEvent(e.action, e.index, e.flags, e.down, e.time, e.ids, e.tools,
                e.x, e.y, e.rawX, e.rawY);
    }
    public int getActionMasked() { return action; }
    public int getActionIndex() { return index; }
    public int getFlags() { return flags; }
    public int getPointerCount() { return ids.length; }
    public int getPointerId(int i) { return ids[i]; }
    public int findPointerIndex(int id) {
        for (int i = 0; i < ids.length; i++) if (ids[i] == id) return i;
        return -1;
    }
    public int getToolType(int i) { return tools[i]; }
    public long getDownTime() { return down; }
    public long getEventTime() { return time; }
    public float getRawX() { return rawX; }
    public float getRawY() { return rawY; }
    public float getX() { return x[0]; }
    public float getY() { return y[0]; }
    public float getX(int i) { return x[i]; }
    public float getY(int i) { return y[i]; }
    public void offsetLocation(float dx, float dy) {
        for (int i = 0; i < ids.length; i++) { x[i] += dx; y[i] += dy; }
    }
    public void recycle() { recycled = true; }
}
"""

CELL = """
package com.android.launcher3;
import android.view.MotionEvent;
import android.view.View;

class FrameworkCellPeer {
    boolean handled;
    long longPressAt = -1;
    int ownCancels, longPresses;
    float pressedX;
    Runnable onLongPress = () -> {};
    public boolean onTouchEvent(MotionEvent event) {
        if (!handled) return false;
        // Native View's long-press clock survives POINTER_DOWN/UP and a stationary pointer 0.
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                pressedX = event.getX();
                longPressAt = event.getEventTime() + 500;
                break;
            case MotionEvent.ACTION_MOVE:
                if (Math.abs(event.getX() - pressedX) > 8) longPressAt = -1;
                break;
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL:
                longPressAt = -1;
                break;
        }
        return true;
    }
    public void cancelLongPress() { ownCancels++; longPressAt = -1; }
    void advance(long time) {
        if (longPressAt >= 0 && time >= longPressAt) {
            longPressAt = -1;
            longPresses++;
            onLongPress.run();
        }
    }
}
class CellLayout extends FrameworkCellPeer {
    private android.view.View mUnderlay;
    LauncherBridge mLauncher;
    static final int WORKSPACE = 1;
    int mContainerType = WORKSPACE, mCellWidth = 10, mCellHeight = 10;
    final LauncherBridge.Stylus mStylusEventHelper = new LauncherBridge.Stylus();

    static final class LauncherBridge {
        final LauncherCompanionRegistrationProbe owner;
        LauncherBridge(LauncherCompanionRegistrationProbe owner) { this.owner = owner; }
        final Workspace mWorkspace = new Workspace();
        static final class Workspace { boolean isInOverviewMode() { return false; } }
        static final class Touch {
            void backgroundDown(CellLayout cell, android.view.MotionEvent e) {}
        }
        static final class Stylus {
            boolean onMotionEvent(android.view.MotionEvent e) { return false; }
        }
        void recordCompanionCellTouch(CellLayout cell, android.view.MotionEvent e) {
            owner.recordCompanionCellTouch(cell, e);
        }
        Touch getHomeMenuTouch() { return new Touch(); }
        void notesBackgroundDown(CellLayout cell, android.view.MotionEvent e) {}
    }
$CELL_TOUCH
$CELL_PAIR_LONG_PRESS
    int childCancels;
    @Override public void cancelLongPress() { super.cancelLongPress(); childCancels++; }
    void bindUnderlay(android.view.View child) {
        if (mUnderlay != null) throw new IllegalStateException("Underlay already bound");
        mUnderlay = child;
        child.setTestParent(this);
    }
    void unbindUnderlay(android.view.View child) {
        if (!ownsUnderlay(child)) return;
        mUnderlay = null;
        child.setTestParent(null);
    }
    boolean ownsUnderlay(android.view.View child) {
        return child != null && mUnderlay == child && child.getParent() == this;
    }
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
    void pointToCellExact(int x, int y, int[] cell) { cell[0] = Math.min(3, x / 10); cell[1] = 0; }
    Object getChildAt(int x, int y) { return occupied || x == blockCell ? this : null; }
}
"""


PREFERENCES = """
package android.content;
public interface SharedPreferences {
    boolean getBoolean(String key, boolean fallback);
    float getFloat(String key, float fallback);
    Editor edit();
    void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener listener);
    void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener listener);
    interface Editor {
        Editor putBoolean(String key, boolean value);
        Editor putFloat(String key, float value);
        void apply();
    }
    interface OnSharedPreferenceChangeListener {
        void onSharedPreferenceChanged(SharedPreferences settings, String key);
    }
}
"""


def registration_and_touch(launcher, cell, workspace, pager):
    if not SOURCE.exists():
        raise AssertionError("No passive Companion workspace observer is wired yet")

    def method(signature, source=launcher):
        start = source.index(signature)
        return source[start:source.index("\n    }", start) + len("\n    }")]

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
        ("$DISPATCH", "public boolean dispatchTouchEvent(MotionEvent ev)"),
        ("$CANCEL_MANUAL_PIN", "private void cancelManualPinLanding()"),
        ("$SETTLED", "private CellLayout companionTouchPage()"),
        ("$RECORD", "void recordCompanionCellTouch("),
    ):
        registration_probe = registration_probe.replace(marker, method(signature))

    landing = (SOURCE.parent / "ManualPinPageLanding.java").read_text(encoding="utf-8")
    registration_probe = registration_probe.replace(
        "$LANDING_RETIRE", method("static synchronized void retire(Workspace workspace)", landing))

    registration_probe = registration_probe.replace(
        "$SCROLL_START", method("protected void determineScrollingStart(MotionEvent ev)", workspace))
    registration_probe = registration_probe.replace("$PAGER_START", "\n".join(
        method(signature, pager) for signature in ("protected void determineScrollingStart(MotionEvent ev)",
                                                  "protected void determineScrollingStart(MotionEvent ev, float")))
    for marker, signature in (
        ("$HOLD_PLACEMENT", "boolean keepsCompanionPlacement("),
        ("$CANCEL_COMPANION", "void cancelCompanionWorkspaceTouch()"),
    ):
        registration_probe = registration_probe.replace(marker, method(signature) if signature in launcher else "")

    with tempfile.TemporaryDirectory(prefix="mimikko-companion-workspace-") as parent:
        parent = Path(parent)
        files = {}
        for name, data in {
            "android/view/View.java": VIEW,
            "android/view/MotionEvent.java": EVENT,
            "com/android/launcher3/CellLayout.java": CELL.replace(
                "$CELL_TOUCH", method("public boolean onTouchEvent(MotionEvent ev)", cell)
            ).replace("$CELL_PAIR_LONG_PRESS", method("void cancelOwnCompanionPlacementLongPress(", cell)),
            "android/content/SharedPreferences.java": PREFERENCES,
            "org/mimikko/launcher/companion/NativePlacementPeer.java": (
                Path(__file__).with_name("NativePlacementPeer.java.in").read_text()
            ),
            "com/android/launcher3/LauncherCompanionRegistrationProbe.java": registration_probe,
            "com/android/launcher3/WorkspaceCompanionTouchProbe.java": (
                Path(__file__).with_name("WorkspaceCompanionTouchProbe.java.in").read_text()
            ),
        }.items():
            path = parent / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(data)
            files[name] = path
        placement = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
        for model in ("ClassicPositionInput", "ClassicPosition", "ClassicAppearance", "ClassicGaze"):
            files[model] = placement / (model + ".java")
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
    cell = (patched / "CellLayout.java").read_text()
    workspace = (patched / "Workspace.java").read_text()
    pager = (patched / "PagedView.java").read_text()
    registration_and_touch(launcher, cell, workspace, pager)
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
