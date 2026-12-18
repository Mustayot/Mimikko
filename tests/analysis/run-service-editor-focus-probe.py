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
              "$CLEAR": ("private void clearRowFocus()", True)}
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
        boolean attached = true, grant = true;
        int requests;
        boolean isAttachedToWindow() { return attached; }
        boolean requestFocus() { requests++; return grant; }
    }
    static final class ListView extends View {
        boolean windowFocused = true, touchMode;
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
    Object moveDialog;
    Row pendingFocus;
    View focusOrigin, focus;
    boolean restoreHandle;
    boolean showing = true, visitCurrent = true;
    boolean isShowing() { return showing; }
    boolean editorFocused() { return showing && visitCurrent && moveDialog == null && list.hasWindowFocus(); }
    View getCurrentFocus() { return focus; }

$POST
$CAN
$CLEAR
$FOCUS

    private void bindRetry(Holder holder) {
        $CALL_POST
    }

    static void check(boolean passed, String description) {
        if (!passed) throw new AssertionError(description);
    }

    public static void main(String[] args) {
        ServiceEditorFocusProbe editor = new ServiceEditorFocusProbe();
        Holder attached = new Holder();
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
