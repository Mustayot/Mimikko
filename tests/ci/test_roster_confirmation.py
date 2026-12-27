"""Compile the exact NotebookActions source and exercise its confirmation owner."""
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
HARNESS = ROOT / "tests/analysis/RosterConfirmationProbe.java.in"

DOUBLES = {
    "android/content/Context.java": """package android.content;
        public class Context { public String getString(int id) { return "" + id; } }""",
    "android/app/Activity.java": """package android.app;
        public class Activity extends android.content.Context {
            public boolean finishing, destroyed;
            public AlertDialog shown;
            public boolean isFinishing() { return finishing; }
            public boolean isDestroyed() { return destroyed; }
        }""",
    "android/content/DialogInterface.java": """package android.content;
        public interface DialogInterface {
            int BUTTON_POSITIVE = -1, BUTTON_NEGATIVE = -2;
            interface OnClickListener { void onClick(DialogInterface dialog, int which); }
            interface OnDismissListener { void onDismiss(DialogInterface dialog); }
        }""",
    "android/app/AlertDialog.java": """package android.app;
        import android.content.Context;
        import android.content.DialogInterface;
        import android.view.View;
        import android.view.Window;
        public class AlertDialog implements DialogInterface {
            private final Activity owner;
            private final Window window = new Window();
            private final View positiveButton = new View(window.peekDecorView());
            private final View negativeButton = new View(window.peekDecorView());
            private OnDismissListener dismissed;
            public OnClickListener positive, negative;
            public CharSequence title;
            public int message, positiveId, negativeId;
            private AlertDialog(Activity owner) { this.owner = owner; }
            public Window getWindow() { return window; }
            public View getButton(int which) {
                return which == BUTTON_POSITIVE ? positiveButton : negativeButton;
            }
            public View getListView() { return window.peekDecorView(); }
            public boolean isShowing() { return owner.shown == this; }
            public void setOnDismissListener(OnDismissListener cb) { dismissed = cb; }
            public void show() { owner.shown = this; }
            public void dismiss() {
                if (owner.shown == this) owner.shown = null;
                if (dismissed != null) dismissed.onDismiss(this);
            }
            public void press(int which) {
                if (owner.shown != this) throw new AssertionError("Dialog not shown");
                View button = getButton(which);
                if (button.click != null) {
                    button.click.onClick(button);
                    return;
                }
                OnClickListener choice = which == BUTTON_POSITIVE ? positive : negative;
                if (choice != null) choice.onClick(this, which);
                dismiss();
            }
            public static class Builder {
                private final AlertDialog dialog;
                public Builder(Context owner) { dialog = new AlertDialog((Activity) owner); }
                public Builder setTitle(CharSequence title) { dialog.title = title; return this; }
                public Builder setMessage(CharSequence message) { return this; }
                public Builder setMessage(int id) { dialog.message = id; return this; }
                public Builder setItems(CharSequence[] items, OnClickListener click) { return this; }
                public Builder setPositiveButton(int id, OnClickListener cb) {
                    dialog.positiveId = id; dialog.positive = cb; return this;
                }
                public Builder setNegativeButton(int id, OnClickListener cb) {
                    dialog.negativeId = id; dialog.negative = cb; return this;
                }
                public Builder setNeutralButton(int id, OnClickListener cb) { return this; }
                public AlertDialog create() { return dialog; }
            }
        }""",
    "android/view/View.java": """package android.view;
        public class View {
            private final View root;
            public OnClickListener click;
            public View() { this.root = this; }
            public View(View root) { this.root = root; }
            public boolean isAttachedToWindow() { return true; }
            public boolean isShown() { return true; }
            public boolean isEnabled() { return true; }
            public boolean hasWindowFocus() { return true; }
            public View getRootView() { return root; }
            public interface OnClickListener { void onClick(View view); }
            public void setOnClickListener(OnClickListener listener) { click = listener; }
        }""",
    "android/view/Window.java": """package android.view;
        public class Window {
            private final View decor = new View();
            public View peekDecorView() { return decor; }
            private final WindowManager.LayoutParams attrs = new WindowManager.LayoutParams();
            public WindowManager.LayoutParams getAttributes() { return attrs; }
            public void addFlags(int flags) { attrs.flags |= flags; }
        }""",
    "android/view/WindowManager.java": """package android.view;
        public interface WindowManager {
            class LayoutParams { public static final int FLAG_SECURE = 0x2000; public int flags; }
        }""",
    "android/R.java":
        "package android; public final class R { public static class string { public static final int cancel = 1; } }",
    "com/android/launcher3/R.java": """package com.android.launcher3;
        public final class R {
            public static final class string {
                public static final int book_folder_move = 2, plan_edit = 3, plan_done = 4,
                        plan_delete = 5, plan_confirm = 6;
            }
        }""",
}


class RosterConfirmationTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_exact_confirmation_compiles_and_fences_retired_owner(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            sources = [PLANNER / f"{name}.java" for name in (
                "NotebookActions", "NotebookLockIndex", "FolderIndex", "Notebook",
                "Reminder", "Roster", "Recurrence")]
            for relative, java in DOUBLES.items():
                source = root / relative
                source.parent.mkdir(parents=True, exist_ok=True)
                source.write_text(java, encoding="utf-8")
                sources.append(source)
            probe = root / "RosterConfirmationProbe.java"
            probe.write_bytes(HARNESS.read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                                   "-d", root, *sources, probe],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run(["java", "-cp", root, "org.mimikko.launcher.planner.RosterConfirmationProbe"],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("Roster confirmation: 10 controls passed", run.stdout)
