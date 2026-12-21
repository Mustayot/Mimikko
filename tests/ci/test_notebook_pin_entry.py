"""Exercise Notebook's native protected-entry prompt without stored PINs or Android."""
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher/planner"

STUBS = {
    "android/app/Activity": """package android.app;
        public class Activity {
            public final java.util.concurrent.BlockingQueue<Runnable> ui=
                new java.util.concurrent.LinkedBlockingQueue<>();
            public void runOnUiThread(Runnable action) { ui.add(action); }
            public String getString(int id) { return "label "+id; }
        }""",
    "android/app/AlertDialog": """package android.app;
        public class AlertDialog {
            public static final int BUTTON_POSITIVE=1;
            public static AlertDialog latest;
            public final android.widget.Button ok=new android.widget.Button();
            public android.widget.EditText editor;
            public boolean shown, secure;
            java.util.function.Consumer<AlertDialog> dismissed;
            public void show() { shown=true; latest=this; }
            public void dismiss() { if (shown) { shown=false; dismissed.accept(this); } }
            public boolean isShowing() { return shown; }
            public android.widget.Button getButton(int which) { return ok; }
            public static class Builder {
                final AlertDialog dialog=new AlertDialog();
                public Builder(Activity a) {}
                public Builder setTitle(int id) { return this; }
                public Builder setView(android.view.View v) { dialog.editor=(android.widget.EditText)v; return this; }
                public Builder setPositiveButton(int id, Object listener) { return this; }
                public Builder setNegativeButton(int id, Object listener) { return this; }
                public Builder setOnDismissListener(java.util.function.Consumer<AlertDialog> callback) {
                    dialog.dismissed=callback; return this;
                }
                public AlertDialog create() { return dialog; }
            }
        }""",
    "android/view/View": """package android.view;
        public class View {
            public static final int IMPORTANT_FOR_AUTOFILL_NO=2;
            public boolean attached=true, focused=true;
            public boolean isAttachedToWindow() { return attached; }
            public boolean hasWindowFocus() { return focused; }
            public void setImportantForAutofill(int flag) {}
        }""",
    "android/view/KeyEvent": """package android.view;
        public class KeyEvent {
            public static final int KEYCODE_ENTER=66, KEYCODE_NUMPAD_ENTER=160, ACTION_DOWN=0, ACTION_UP=1;
            private final int code, action, repeats;
            public KeyEvent(int code,int action,int repeats) {
                this.code=code; this.action=action; this.repeats=repeats;
            }
            public int getKeyCode() { return code; }
            public int getAction() { return action; }
            public int getRepeatCount() { return repeats; }
        }""",
    "android/view/inputmethod/EditorInfo": """package android.view.inputmethod;
        public class EditorInfo {
            public static final int IME_ACTION_DONE=6, IME_FLAG_NO_PERSONALIZED_LEARNING=0x01000000;
        }""",
    "android/widget/Button": """package android.widget;
        public class Button extends android.view.View {
            public java.util.function.Consumer<android.view.View> click;
            public boolean enabled=true;
            public void setEnabled(boolean on) { enabled=on; }
            public void setOnClickListener(java.util.function.Consumer<android.view.View> action) { click=action; }
            public void tap() { if (enabled) click.accept(this); }
        }""",
    "android/widget/EditText": """package android.widget;
        import android.view.*;
        import android.text.*;
        public class EditText extends View {
            public Editor editor;
            public int hint, imeOptions;
            public boolean saveEnabled=true;
            final Editable input=new Editable();
            public EditText(android.app.Activity a) {}
            public void setInputType(int type) {}
            public void setFilters(InputFilter[] filters) {}
            public void setHint(int value) { hint=value; }
            public void setSingleLine(boolean single) {}
            public void setSaveEnabled(boolean enabled) { saveEnabled=enabled; }
            public void setImeOptions(int options) { imeOptions=options; }
            public void setError(String value) {}
            public Editable getText() { return input; }
            public void setOnEditorActionListener(Editor listener) { editor=listener; }
            public interface Editor { boolean onAction(EditText view,int id,KeyEvent event); }
            public boolean key(int code,int action,int repeat) {
                return editor.onAction(this,0,new KeyEvent(code,action,repeat));
            }
            public boolean done() { return editor.onAction(this,6,null); }
        }""",
    "android/text/Editable": """package android.text;
        public class Editable {
            public String value="";
            public int length() { return value.length(); }
            public void getChars(int start,int end,char[] into,int at) { value.getChars(start,end,into,at); }
            public void clear() { value=""; }
        }""",
    "android/text/InputFilter": """package android.text;
        public interface InputFilter {
            final class LengthFilter implements InputFilter { public LengthFilter(int length) {} }
        }""",
    "android/text/InputType": """package android.text;
        public class InputType { public static final int TYPE_CLASS_NUMBER=2, TYPE_NUMBER_VARIATION_PASSWORD=16; }
    """,
    "android/os/Build": """package android.os;
        public class Build { public static class VERSION { public static int SDK_INT=35; } }
    """,
    "android/R": """package android;
        public class R { public static class string { public static final int ok=1,cancel=2; } }
    """,
    "com/android/launcher3/R": """package com.android.launcher3;
        public class R {
            public static class string {
                public static final int book_pin_setup=3,book_pin_enter=4,book_lock_title=5,
                    book_pin_invalid=6,book_pin_again=7,book_pin_mismatch=8,book_pin_rejected=9;
            }
        }""",
    "org/mimikko/launcher/planner/NotebookProtection": """package org.mimikko.launcher.planner;
        final class NotebookProtection {
            static boolean valid(char[] input) { return input.length==4; }
        }""",
    "org/mimikko/launcher/planner/NotebookActions": """package org.mimikko.launcher.planner;
        final class NotebookActions {
            static void secure(android.app.AlertDialog dialog) { dialog.secure=true; }
        }""",
}
PROBE = """package org.mimikko.launcher.planner;
import android.app.*;
import android.view.KeyEvent;
import android.widget.EditText;
import com.android.launcher3.R;
import java.util.concurrent.TimeUnit;
final class NotebookPinEntryProbe {
    static void check(boolean ok,String note) { if (!ok) throw new AssertionError(note); }
    public static void main(String[] ignored) throws Exception {
        Activity activity=new Activity();
        boolean[] owns={true};
        int[] accepted={0}, dismissed={0};
        new NotebookPinDialog(activity,true,()->owns[0],p->false,p->accepted[0]++,()->dismissed[0]++);
        AlertDialog window=AlertDialog.latest;
        EditText input=window.editor;
        check(window.secure && !input.saveEnabled && (input.imeOptions&0xff)==6,
                "secure input must opt into explicit IME Done without saving");
        input.getText().value="0123";
        input.done();
        check(window.shown && input.getText().length()==0 && input.hint==R.string.book_pin_again
                && accepted[0]==0,"Done should advance only to the repeat step");
        input.getText().value="0123";
        input.key(KeyEvent.KEYCODE_ENTER,KeyEvent.ACTION_UP,0);
        input.key(KeyEvent.KEYCODE_ENTER,KeyEvent.ACTION_DOWN,1);
        check(accepted[0]==0 && input.getText().length()==4,"key up/repeat submitted");
        owns[0]=false;
        input.done();
        check(accepted[0]==0 && input.getText().length()==4,"stale owner submitted");
        owns[0]=true;
        input.focused=false;
        window.ok.tap();
        check(accepted[0]==0 && input.getText().length()==4,"unfocused button submitted");
        input.focused=true;
        input.key(KeyEvent.KEYCODE_NUMPAD_ENTER,KeyEvent.ACTION_DOWN,0);
        check(accepted[0]==1 && dismissed[0]==1 && input.getText().length()==0,"hardware confirm did not finish");
        input.done();
        check(accepted[0]==1,"retired owner submitted again");

        new NotebookPinDialog(activity,false,()->owns[0],p->true,p->accepted[0]++,()->dismissed[0]++);
        window=AlertDialog.latest;
        window.editor.getText().value="0123";
        window.ok.tap();
        check(window.shown && !window.ok.enabled,"visible submit did not wait on verification");
        window.editor.done();
        Runnable verify=activity.ui.poll(2,TimeUnit.SECONDS);
        check(verify!=null,"verification callback did not arrive");
        window.dismiss();
        verify.run();
        check(accepted[0]==1 && dismissed[0]==2,"dismissed verification escaped its owner");
    }
}
"""


class NotebookPinEntryTest(unittest.TestCase):
    def test_exact_prompt_keys_button_and_retired_async_owner(self):
        pkg = "org/mimikko/launcher/planner/"
        fixtures = {**STUBS, pkg + "NotebookPinEntryProbe": PROBE,
                    pkg + "NotebookPinDialog": (JAVA / "NotebookPinDialog.java").read_text(encoding="utf-8")}
        with tempfile.TemporaryDirectory() as tmp:
            sources = []
            for name, text in fixtures.items():
                p = Path(tmp) / (name + ".java")
                p.parent.mkdir(parents=True, exist_ok=True)
                p.write_text(text, encoding="utf-8")
                sources.append(p)
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, *sources], check=True)
            subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.planner.NotebookPinEntryProbe"], check=True)
