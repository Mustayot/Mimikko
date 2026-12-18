#!/usr/bin/env python3
"""Run exact M167 parent/child ownership methods on synthetic Java view doubles."""
from pathlib import Path
import subprocess
import tempfile


SOURCE = (Path(__file__).resolve().parents[2] / "app" / "src" / "main" / "java"
          / "com" / "android" / "launcher3" / "HomeMenuSettings.java")


def method(source, signature):
    start = source.index("    " + signature + " {\n")
    end = source.index("\n    }", start) + len("\n    }")
    return source[start:end]


HARNESS = """
class HomeMenuSettingsVisitProbe {
    static class Context { }
    static final class Activity extends Context {
        boolean finish, destroyed;
        boolean isFinishing() { return finish; }
        boolean isDestroyed() { return destroyed; }
    }
    static class View {
        boolean attached = true, shown = true, focused = true;
        boolean isAttachedToWindow() { return attached; }
        boolean isShown() { return shown; }
        boolean hasWindowFocus() { return focused; }
    }
    static final class Window {
        final View decor = new View();
        View getDecorView() { return decor; }
    }
    static final class AlertDialog {
        boolean showing = true;
        Window window = new Window();
        Runnable onDismiss;
        boolean isShowing() { return showing; }
        Window getWindow() { return window; }
        void dismiss() {
            showing = false;
            if (onDismiss != null) onDismiss.run();
        }
    }

    final Activity context = new Activity();
    View controls = new View(), version = new View(), speed = new View(), labels = new View();
    AlertDialog picker;
    boolean stopped;

$OWNS_ROW
$OWNS_PICKER
$CLOSE_PICKER

    static void check(boolean ok, String reason) {
        if (!ok) throw new AssertionError(reason);
    }

    public static void main(String[] args) {
        var main = new HomeMenuSettingsVisitProbe();
        var dialog = new AlertDialog();
        var other = new AlertDialog();
        main.picker = dialog;
        main.version.focused = false;
        check(main.ownsPicker(main.version, dialog),
                "focused child remains legitimate with underlying row unfocused");
        check(!main.ownsPicker(main.version, other), "replacement or stale child cannot select");
        dialog.window.decor.focused = false;
        check(!main.ownsPicker(main.version, dialog), "background child cannot select");
        dialog.window.decor.focused = true;
        main.context.finish = true;
        check(!main.ownsPicker(main.version, dialog), "finishing parent cannot select");
        main.context.finish = false;
        main.context.destroyed = true;
        check(!main.ownsPicker(main.version, dialog), "destroyed parent cannot select");
        main.context.destroyed = false;
        main.controls.attached = false;
        check(!main.ownsPicker(main.version, dialog), "detached parent cannot select");
        main.controls.attached = true;
        main.speed.shown = false;
        check(!main.ownsPicker(main.speed, dialog), "hidden New-only row cannot select");
        var oldRow = main.version;
        main.version = new View();
        check(!main.ownsPicker(oldRow, dialog), "retired row is not recognized after replacement");
        dialog.onDismiss = () -> {
            check(main.picker == null, "identity retired before synchronous dismiss callback");
            check(!main.ownsPicker(main.version, dialog), "dismiss callback cannot publish");
        };
        main.closePicker();
        check(main.picker == null && !dialog.showing, "native picker closes once");
        main.picker = other;
        check(main.ownsPicker(main.version, other), "new owner still usable after retirement");
        main.stopped = true;
        check(!main.ownsPicker(main.version, other), "owner stop retires the edit authority");
        System.out.println("HomeMenuSettingsVisitProbe: exact row, shared popup and dismiss controls passed");
    }
}
"""


def main():
    src = SOURCE.read_text()
    methods = {"$OWNS_ROW": "private boolean ownsRow(View row)",
               "$OWNS_PICKER": "private boolean ownsPicker(View row, AlertDialog dialog)",
               "$CLOSE_PICKER": "private void closePicker()"}
    java = HARNESS
    for key, signature in methods.items():
        java = java.replace(key, method(src, signature))
    dispatch = src.split("list.setOnItemClickListener", 1)[1].split("});", 1)[0]
    assert dispatch.index("if (!ownsPicker(row, dialog)) return;") < dispatch.index("prefs.choose")
    assert dispatch.index("if (result == Result.KEEP) return;") < dispatch.index("closePicker();")
    assert dispatch.index("closePicker();") < dispatch.index("refresh();")
    with tempfile.TemporaryDirectory(prefix="mimikko-menu-visit-") as folder:
        probe = Path(folder, "HomeMenuSettingsVisitProbe.java")
        probe.write_text(java)
        subprocess.run(["java", str(probe)], check=True)


if __name__ == "__main__":
    main()
