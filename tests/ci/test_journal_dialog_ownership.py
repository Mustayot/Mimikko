"""Compile production journal callbacks against disposable view doubles."""

import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
SOURCES = ("Journal", "JournalDialogs", "JournalDialogOwner", "CheckInRecords", "CheckInRecordDialog",
           "OriginalCheckInBoard", "MakeupCalendar", "MakeupDialog")
DOUBLES = {
    "DialogInterface": """package android.content;
        public interface DialogInterface { interface OnDismissListener {
            void onDismiss(DialogInterface dialog);
        } }""",
    "Context": """package android.content;
        public class Context {
            public String getString(int id, Object... ignored) {
                return id == com.android.launcher3.R.string.check_in_date_format
                    ? "uuuu-MM-dd" : String.valueOf(id);
            }
            public Resources getResources() { return new Resources(); }
            public static class Resources {
                public float density = 1;
                public Resources getDisplayMetrics() { return this; }
                public Resources getConfiguration() { return this; }
                public java.util.List<java.util.Locale> getLocales() {
                    return java.util.Collections.singletonList(java.util.Locale.US);
                }
            }
        }""",
    "View": """package android.view;
        import android.content.Context;
        public class View {
            private final Context context;
            public boolean enabled = true;
            public final java.util.List<View> children = new java.util.ArrayList<>();
            public View(Context context) { this.context = context; }
            public Context getContext() { return context; }
            public Context.Resources getResources() { return context.getResources(); }
            private android.view.ViewGroup.LayoutParams size = new android.view.ViewGroup.LayoutParams();
            public android.view.ViewGroup.LayoutParams getLayoutParams() { return size; }
            public void setLayoutParams(android.view.ViewGroup.LayoutParams p) { size = p; }
            public boolean isShown() { return true; }
            public boolean requestFocus() { return true; }
            public void setContentDescription(String value) {}
            public void measure(int width, int height) {}
            public int getMeasuredHeight() { return 48; }
            public static class MeasureSpec { public static final int UNSPECIFIED = 0; }
            public void setBackgroundColor(int color) {}
            public void setPadding(int a, int b, int c, int d) {}
            public void setMinimumHeight(int size) {}
            public void setGravity(int value) {}
            public void setEnabled(boolean value) { enabled = value; }
            public java.util.function.Consumer<View> retainedClick;
            public void setOnClickListener(java.util.function.Consumer<View> click) {
                retainedClick = click;
            }
            public void addView(View child, Object... ignored) { children.add(child); }
        }""",
    "ViewGroup": """package android.view;
        public class ViewGroup extends View {
            public ViewGroup(android.content.Context c) { super(c); }
            public void removeView(View v) { children.remove(v); }
            public static class LayoutParams { public int height; }
        }""",
    "PagerAdapter": """package android.support.v4.view;
        import android.view.*;
        public abstract class PagerAdapter {
            public abstract int getCount();
            public abstract boolean isViewFromObject(View v, Object o);
            public abstract Object instantiateItem(ViewGroup g, int i);
            public abstract void destroyItem(ViewGroup g, int i, Object o);
        }""",
    "ViewPager": """package android.support.v4.view;
        import android.view.*;
        public class ViewPager extends ViewGroup {
            public ViewPager(android.content.Context c) { super(c); }
            public static class SimpleOnPageChangeListener { public void onPageSelected(int i) {} }
            public void addOnPageChangeListener(SimpleOnPageChangeListener l) { listener = l; }
            private SimpleOnPageChangeListener listener;
            private int index;
            public void setAdapter(PagerAdapter a) {
                for (int i = 0; i < a.getCount(); ++i) a.instantiateItem(this, i);
            }
            public int getCurrentItem() { return index; }
            public void setCurrentItem(int i, boolean animate) {
                index = i;
                if (listener != null) listener.onPageSelected(i);
            }
        }""",
    "LinearLayout": """package android.widget;
        public class LinearLayout extends android.view.ViewGroup {
            public LinearLayout(android.content.Context c) { super(c); }
            public static final int VERTICAL = 1;
            public void setOrientation(int orientation) {}
            public static class LayoutParams {
                public static final int WRAP_CONTENT = -2;
                public LayoutParams(int width, int height, float weight) {}
            }
        }""",
    "TextView": """package android.widget;
        public class TextView extends android.view.View {
            public TextView(android.content.Context c) { super(c); }
            public String text;
            public void setTextSize(float size) {}
            public void setText(String value) { text = value; }
            public void setText(int id) { setText(getContext().getString(id)); }
        }""",
    "Button": """package android.widget;
        public class Button extends TextView {
            public Button(android.content.Context c) { super(c); }
            public Button(android.content.Context c, Object attr, int style) { super(c); }
            public void setAllCaps(boolean value) {}
        }""",
    "ScrollView": """package android.widget;
        public class ScrollView extends android.view.View {
            public ScrollView(android.content.Context c) { super(c); }
        }""",
    "Gravity": """package android.view;
        public class Gravity { public static final int CENTER = 17, CENTER_VERTICAL = 16; }""",
    "R": """package android;
        public class R { public static final class string { public static final int ok = 1, cancel = 0; }
            public static class attr { public static final int borderlessButtonStyle = 1; } }""",
    "JournalTable": """package org.mimikko.launcher.companion;
        final class JournalTable {
            static final int PAGE = 20;
            static final class Receipt {
                long seq, recorded;
                int design;
                Journal.Entry entry;
            }
        }""",
    "AlertDialog": """package android.app;
        import android.content.Context;
        import android.content.DialogInterface;
        import android.view.View;
        import java.util.function.*;
        public class AlertDialog implements DialogInterface {
            public View root;
            public BiConsumer<AlertDialog, Integer> positive, negative, neutral;
            private Consumer<AlertDialog> cancel;
            private OnDismissListener dismissed;
            private boolean showing;
            public static AlertDialog latest;
            public void show() { showing = true; latest = this; }
            public boolean isShowing() { return showing; }
            public void setOnDismissListener(OnDismissListener listener) { dismissed = listener; }
            public void dismiss() {
                if (!showing) return;
                showing = false;
                if (dismissed != null) dismissed.onDismiss(this);
            }
            // Window removal and queued callback delivery are distinct in Android.
            public void beginBack() { showing = false; }
            public void finishBack() {
                if (cancel != null) cancel.accept(this);
                if (dismissed != null) dismissed.onDismiss(this);
            }
            public static final class Builder {
                private final Context context;
                private final AlertDialog dialog = new AlertDialog();
                public Builder(Context context) { this.context = context; }
                public Context getContext() { return context; }
                public Builder setTitle(int id) { return this; }
                public Builder setMessage(Object value) { return this; }
                public Builder setView(View value) { dialog.root = value; return this; }
                public Builder setPositiveButton(int id, BiConsumer<AlertDialog, Integer> click) {
                    dialog.positive = click; return this;
                }
                public Builder setNegativeButton(int id, BiConsumer<AlertDialog, Integer> click) {
                    dialog.negative = click; return this;
                }
                public Builder setNeutralButton(int id, BiConsumer<AlertDialog, Integer> click) {
                    dialog.neutral = click; return this;
                }
                public Builder setOnCancelListener(Consumer<AlertDialog> callback) {
                    dialog.cancel = callback; return this;
                }
                public Builder setOnDismissListener(OnDismissListener callback) {
                    dialog.dismissed = callback; return this;
                }
                public AlertDialog create() { return dialog; }
                public AlertDialog show() { dialog.show(); return dialog; }
            }
        }""",
}


class JournalDialogOwnership(unittest.TestCase):
    def test_only_current_dialog_can_transition(self):
        java = shutil.which("java")
        if java is None:
            self.skipTest("Journal ownership probe NOT_RUN: install a JDK 17+")
        sources = {name: (APP / f"{name}.java").read_text(encoding="utf-8") for name in SOURCES}
        refs = r"(?<!android\.)R\.string\.(\w+)"
        names = sorted(set(re.findall(refs, "\n".join(sources.values()))))
        ids = "package com.android.launcher3; public final class R { public static class string {"
        ids += "".join(f"public static final int {name} = {i};" for i, name in enumerate(names, 2))
        ids += "}}"
        probe = ROOT / "tests/analysis/JournalDialogOwnershipProbe.java.in"
        with tempfile.TemporaryDirectory(prefix="mimikko-journal-dialog-") as tmp:
            work = Path(tmp)
            files = {**sources, **DOUBLES}
            files["JournalDialogOwnershipProbe"] = probe.read_text(encoding="utf-8")
            # Compile the actual ordinary Home/panel entry and callback adapter, not a second route.
            def method(filename, signature):
                source = (APP / filename).read_text(encoding="utf-8")
                start = source.index(signature)
                end = source.index("\n    }", start) + len("\n    }")
                return source[start:end]
            ordinary = (ROOT / "tests/analysis/OriginalCheckInProbe.java.in").read_text(encoding="utf-8")
            files["OriginalCheckInProbe"] = ordinary.replace(
                "/* HOME ENTRY */", method("HomeCompanion.java", "public boolean openCheckIn()")
            ).replace("/* PANEL ENTRY */", method("CompanionPanel.java", "void openCheckIn()"))
            for name, source in files.items():
                (work / f"{name}.java").write_text(source, encoding="utf-8")
            (work / "launcher").mkdir()
            (work / "launcher/R.java").write_text(ids, encoding="utf-8")
            result = subprocess.run(
                [java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-encoding", "UTF-8",
                 "-d", ".", *sorted(str(p.relative_to(work)) for p in work.rglob("*.java"))],
                cwd=work, capture_output=True, text=True, timeout=30,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            ordinary = subprocess.run(
                [java, "-cp", ".", "org.mimikko.launcher.companion.OriginalCheckInProbe"],
                cwd=work, capture_output=True, text=True, timeout=10,
            )
            self.assertEqual(ordinary.returncode, 0, ordinary.stderr)
            controls = ("today", "claim", "history", "rules", "records", "active", "replace",
                        "mixed-history")
            for control in controls:
                with self.subTest(control=control):
                    result = subprocess.run(
                        [java, "-cp", ".", "org.mimikko.launcher.companion.JournalDialogOwnershipProbe",
                         control], cwd=work, capture_output=True, text=True, timeout=10,
                    )
                    self.assertEqual(result.returncode, 0, result.stderr)
