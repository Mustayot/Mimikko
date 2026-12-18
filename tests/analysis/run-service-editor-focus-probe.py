#!/usr/bin/env python3
"""Exercise the exact M147 focus callback on host doubles, not Android UI."""
from pathlib import Path
import subprocess
import sys
import tempfile


def extract(source, signature, optional=False):
    start = source.find("    " + signature + " {\n")
    if start < 0 and optional:
        return ""
    if start < 0:
        raise AssertionError(signature)
    end = source.index("\n    }", start) + len("\n    }")
    return source[start:end]


def main(source):
    code = source.read_text()
    fields = {"$POST": ("private void postFocusIfPending(Holder holder)", True),
              "$FOCUS": ("private boolean focusIfReady(Holder holder)", False),
              "$CAN": ("private boolean canRetryFocus(View goal)", True),
              "$CLEAR": ("private void clearRowFocus()", True),
              "$VISIT": ("private boolean currentVisit()", False),
              "$EDITOR": ("private boolean editorFocused()", False),
              "$CHILD": ("private boolean childFocused(DialogInterface candidate)", False),
              "$ROW": ("private Row focusedRow(Holder holder)", False)}
    harness = JAVA
    for key, (name, optional) in fields.items():
        harness = harness.replace(key, extract(code, name, optional))
    harness = harness.replace("$CALL_POST", "postFocusIfPending(holder);" if "private void postFocusIfPending" in code else "")
    # Red on the previous editor's missing bind retry while still exercising its real focus method.
    with tempfile.TemporaryDirectory(prefix="mimikko-service-focus-") as directory:
        path = Path(directory, "ServiceEditorFocusProbe.java")
        path.write_text(harness)
        subprocess.run(["java", str(path)], check=True)
    bind = code.split("void onBindViewHolder(Holder holder, int position)", 1)[1].split("\n        }", 1)[0]
    attach = code.split("void onViewAttachedToWindow(Holder holder)", 1)[1].split("\n        }", 1)[0]
    assert bind.rfind("postFocusIfPending(holder);") > bind.index("holder.bound = items.get(position);")
    assert "postFocusIfPending(holder);" in attach
    print("ServiceEditorFocusProbe: same-ID bind and native attach both schedule the retry")


JAVA = """
class ServiceEditorFocusProbe {
    static final class Row { }
    static class View {
        boolean attached = true, grant = true, windowFocused = true;
        int requests;
        boolean isAttachedToWindow() { return attached; }
        boolean requestFocus() { requests++; return grant; }
        boolean hasWindowFocus() { return windowFocused; }
    }
    static final class ListView extends View {
        boolean touchMode;
        final java.util.ArrayList<Runnable> queued = new java.util.ArrayList<>();
        boolean hasWindowFocus() { return windowFocused; }
        boolean isInTouchMode() { return touchMode; }
        void post(Runnable task) { queued.add(task); }
        void flush() {
            for (Runnable task : java.util.List.copyOf(queued)) task.run();
            queued.clear();
        }
    }
    static final class Holder {
        Row bound;
        final View itemView = new View(), handle = new View(), toggle = new View();
    }

    final ListView list = new ListView();
    interface DialogInterface { }
    static final class Window {
        final View decor = new View();
        View getDecorView() { return decor; }
    }
    static final class AlertDialog implements DialogInterface {
        boolean showing = true;
        final Window window = new Window();
        boolean isShowing() { return showing; }
        Window getWindow() { return window; }
    }
    static final class Rows {
        Row current(Holder holder) { return holder.bound; }
    }

    AlertDialog moveDialog;
    final Rows rows = new Rows();
    Row pendingFocus;
    View focusOrigin, focus;
    boolean restoreHandle;
    boolean showing = true, visitCurrent = true;
    final java.util.function.Predicate<ServiceEditorFocusProbe> ownsVisit = editor -> editor.visitCurrent;
    boolean isShowing() { return showing; }
    View getCurrentFocus() { return focus; }

$POST
$CAN
$CLEAR
$FOCUS
$VISIT
$EDITOR
$CHILD
$ROW

    private void bindRetry(Holder holder) {
        $CALL_POST
    }

    static void check(boolean passed, String description) {
        if (!passed) throw new AssertionError(description);
    }

    public static void main(String[] args) {
        ServiceEditorFocusProbe editor = new ServiceEditorFocusProbe();
        Holder attached = new Holder();
        attached.bound = new Row();
        check(editor.focusedRow(attached) == attached.bound, "ordinary row has the focused edit owner");
        attached.itemView.attached = false;
        check(editor.focusedRow(attached) == null, "detached row never opens edits or drag");
        attached.itemView.attached = true;
        editor.list.windowFocused = false;
        check(editor.focusedRow(attached) == null, "background editor cannot edit");
        AlertDialog old = new AlertDialog();
        AlertDialog child = new AlertDialog();
        editor.moveDialog = child;
        check(editor.childFocused(child) && !editor.childFocused(old),
                "only live focused child, not the previous picker, may move");
        child.window.decor.windowFocused = false;
        check(!editor.childFocused(child), "background picker cannot move");
        child.window.decor.windowFocused = true;
        child.showing = false;
        check(!editor.childFocused(child), "dismissed child cannot move");
        child.showing = true;
        editor.visitCurrent = false;
        check(!editor.childFocused(child) && !editor.currentVisit(),
                "retired Services visit cannot use either nested window");
        editor.visitCurrent = true;
        editor.list.attached = false;
        check(!editor.childFocused(child), "detached parent cannot publish its picker result");
        editor.list.attached = true;
        editor.list.windowFocused = true;
        editor.moveDialog = null;
        editor.pendingFocus = attached.bound = new Row();
        editor.focusOrigin = new View();
        editor.focus = editor.focusOrigin;
        attached.toggle.grant = false;
        editor.focusIfReady(attached);
        check(editor.pendingFocus == attached.bound, "layout not ready must retain the exact pending row");
        attached.toggle.grant = true;
        editor.bindRetry(attached);
        check(editor.list.queued.size() == 1, "already attached rebind schedules another focus attempt");
        editor.list.flush();
        check(attached.toggle.requests == 2 && editor.pendingFocus == null,
                "same target grants after rebind");

        editor.pendingFocus = attached.bound;
        editor.focusOrigin = new View();
        editor.focus = new View();
        editor.bindRetry(attached);
        editor.list.flush();
        check(attached.toggle.requests == 2 && editor.pendingFocus == null,
                "do not steal focus from another control");

        editor.pendingFocus = attached.bound;
        editor.focus = editor.focusOrigin = null;
        editor.list.windowFocused = false;
        editor.bindRetry(attached);
        editor.list.flush();
        check(editor.pendingFocus != null && attached.toggle.requests == 2,
                "wait for this dialog to own real window focus");
        editor.list.windowFocused = true;
        editor.bindRetry(attached);
        Row unrelated = new Row();
        attached.bound = unrelated;
        editor.list.flush();
        check(editor.pendingFocus != null && attached.toggle.requests == 2,
                "ignore recycled holder no longer bound to the pending row");
        attached.bound = editor.pendingFocus;
        editor.restoreHandle = true;
        editor.bindRetry(attached);
        editor.list.flush();
        check(attached.handle.requests == 1 && editor.pendingFocus == null, "move picker returns to handle");
        System.out.println("ServiceEditorFocusProbe: pending rebind, focus owner, and recycled rows passed");
    }
}
"""


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-service-editor-focus-probe.py path/to/ServiceEditor.java")
    main(Path(sys.argv[1]))
