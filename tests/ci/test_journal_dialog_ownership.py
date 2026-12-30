"""Compile production journal callbacks against disposable view doubles."""

import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
SOURCES = ("Journal", "JournalDialogs", "JournalDialogOwner", "CheckInRecords", "CheckInRecordDialog",
           "OriginalCheckInBoard", "MakeupCalendar", "MakeupDialog")
DOUBLES = {
    "DialogInterface": """package android.content;
        public interface DialogInterface {
            int BUTTON_NEUTRAL = -3;
            interface OnDismissListener {
            void onDismiss(DialogInterface dialog);
        } }""",
    "Context": """package android.content;
        public class Context {
            private BroadcastReceiver receiver;
            public Intent launched;
            public int launches;
            public boolean failStart;
            public void startActivity(Intent intent) {
                launches++;
                if (failStart) throw new ActivityNotFoundException();
                launched = intent;
            }
            public Intent registerReceiver(BroadcastReceiver callback, IntentFilter filter) {
                if (receiver != null) throw new AssertionError("duplicate clock receiver");
                receiver = callback;
                return null;
            }
            public void unregisterReceiver(BroadcastReceiver callback) {
                if (receiver != callback) throw new AssertionError("wrong clock receiver");
                receiver = null;
            }
            public void sendClock(String action) {
                if (receiver != null) receiver.onReceive(this, new Intent(action));
            }
            public boolean observingClock() { return receiver != null; }
            public String getString(int id, Object... ignored) {
                return id == com.android.launcher3.R.string.check_in_date_format
                    ? "uuuu-MM-dd" : ignored.length == 0 ? String.valueOf(id)
                    : java.util.Arrays.toString(ignored);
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
    "ActivityNotFoundException": """package android.content;
        public class ActivityNotFoundException extends RuntimeException {}""",
    "BroadcastReceiver": """package android.content;
        public abstract class BroadcastReceiver {
            public abstract void onReceive(Context context, Intent intent);
        }""",
    "Intent": """package android.content;
        public class Intent {
            public static final String ACTION_DATE_CHANGED = "date", ACTION_TIME_CHANGED = "time",
                ACTION_TIMEZONE_CHANGED = "zone", ACTION_TIME_TICK = "tick";
            public static final String ACTION_SEND = "send", ACTION_CHOOSER = "chooser",
                EXTRA_TEXT = "text";
            public final String action;
            public String type;
            public Intent shared;
            public final java.util.Map<String, String> extras = new java.util.HashMap<>();
            public Intent(String action) { this.action = action; }
            public Intent setType(String type) { this.type = type; return this; }
            public Intent putExtra(String key, String value) { extras.put(key, value); return this; }
            public static Intent createChooser(Intent target, CharSequence title) {
                Intent chooser = new Intent(ACTION_CHOOSER);
                chooser.shared = target;
                return chooser;
            }
        }""",
    "IntentFilter": """package android.content;
        public class IntentFilter {
            public IntentFilter(String action) {}
            public void addAction(String action) {}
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
            public boolean attached = true, focused = true;
            public boolean isAttachedToWindow() { return attached; }
            public boolean hasWindowFocus() { return focused; }
            public static final int VISIBLE = 0, GONE = 8;
            public int visibility = VISIBLE;
            public void setVisibility(int visibility) { this.visibility = visibility; }
            public boolean isShown() { return visibility == VISIBLE; }
            public boolean keyboardFocused;
            public int focusRequests;
            public boolean hasFocus() { return keyboardFocused; }
            public boolean requestFocus() { focusRequests++; keyboardFocused = true; return true; }
            public void setContentDescription(String value) {}
            public void measure(int width, int height) {}
            public int getMeasuredHeight() { return 48; }
            public static class MeasureSpec { public static final int UNSPECIFIED = 0; }
            public void setBackgroundColor(int color) {}
            public static final int OVER_SCROLL_NEVER = 2;
            public void setPadding(int a, int b, int c, int d) {}
            public void setPaddingRelative(int a, int b, int c, int d) {}
            public void setMinimumHeight(int size) {}
            public void setGravity(int value) {}
            public void setEnabled(boolean value) { enabled = value; }
            public boolean isEnabled() { return enabled; }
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
            public void removeAllViews() { children.clear(); }
            public int getChildCount() { return children.size(); }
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
                public static final int WRAP_CONTENT = -2, MATCH_PARENT = -1;
                public LayoutParams(int width, int height, float weight) {}
            }
        }""",
    "TextView": """package android.widget;
        public class TextView extends android.view.View {
            public TextView(android.content.Context c) { super(c); }
            public String text;
            public void setTextSize(float size) {}
            public void setTextColor(int color) {}
            public android.graphics.Typeface getTypeface() { return null; }
            public void setTypeface(android.graphics.Typeface face, int style) {}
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
            public void setOverScrollMode(int mode) {}
            public void setFillViewport(boolean fill) {}
            private int scrollY;
            public int getScrollY() { return scrollY; }
            public void scrollTo(int x, int y) { scrollY = y; }
        }""",
    "Toast": """package android.widget;
        public class Toast {
            public static final int LENGTH_SHORT = 0;
            public static Toast makeText(android.content.Context c, int text, int duration) { return new Toast(); }
            public void show() {}
        }""",
    "Gravity": """package android.view;
        public class Gravity { public static final int CENTER = 17, CENTER_VERTICAL = 16; }""",
    "R": """package android;
        public class R { public static final class string { public static final int ok = 1, cancel = 0; }
            public static class attr { public static final int borderlessButtonStyle = 1; }
            public static class style { public static final int Theme_Material_Light_NoActionBar = 1; } }""",
    "Typeface": """package android.graphics;
        public class Typeface { public static final int BOLD = 1; }""",
    "ColorDrawable": """package android.graphics.drawable;
        public class ColorDrawable { public ColorDrawable(int color) {} }""",
    "Window": """package android.view;
        public class Window {
            public int width, height;
            public void setBackgroundDrawable(android.graphics.drawable.ColorDrawable color) {}
            public void setLayout(int w, int h) { width = w; height = h; }
        }""",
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
            public Object message;
            private android.widget.Button shareButton;
            public android.widget.Button getButton(int which) {
                if (which != BUTTON_NEUTRAL) throw new AssertionError("not the neutral button");
                return shareButton;
            }
            public BiConsumer<AlertDialog, Integer> positive, negative, neutral;
            private Consumer<AlertDialog> cancel;
            private OnDismissListener dismissed;
            private boolean showing;
            public static AlertDialog latest;
            private final android.view.Window window = new android.view.Window();
            public android.view.Window getWindow() { return window; }
            public void setCanceledOnTouchOutside(boolean value) {}
            public void setView(View value, int a, int b, int c, int d) { root = value; }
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
                public Builder(Context context, int style) { this(context); }
                public Context getContext() { return context; }
                public Builder setTitle(int id) { return this; }
                public Builder setMessage(Object value) { dialog.message = value; return this; }
                public Builder setView(View value) { dialog.root = value; return this; }
                public Builder setPositiveButton(int id, BiConsumer<AlertDialog, Integer> click) {
                    dialog.positive = click; return this;
                }
                public Builder setNegativeButton(int id, BiConsumer<AlertDialog, Integer> click) {
                    dialog.negative = click; return this;
                }
                public Builder setNeutralButton(int id, BiConsumer<AlertDialog, Integer> click) {
                    dialog.neutral = click;
                    dialog.shareButton = new android.widget.Button(context);
                    dialog.shareButton.setText(id);
                    dialog.shareButton.setOnClickListener(v -> {
                        if (click != null) click.accept(dialog, DialogInterface.BUTTON_NEUTRAL);
                    });
                    return this;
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
    def test_l3_m225_fixed_header_and_distinct_row_contract(self):
        layouts = ROOT / "archived/decoded/res/layout"
        screen = ET.parse(layouts / "bu.xml").getroot()
        self.assertEqual(screen[1][0].attrib["layout"], "@layout/ir")
        self.assertTrue(screen[1][1].tag.endswith(".RecyclerView"))
        self.assertEqual(screen[1][1].get("{http://schemas.android.com/apk/res/android}layout_weight"), "1.0")
        header = ET.parse(layouts / "ir.xml").getroot()
        row = ET.parse(layouts / "h_.xml").getroot()
        attr = "{http://schemas.android.com/apk/res/android}"
        expected = ["4.2", "2.4", "3.4"]
        self.assertEqual([child.get(attr + "layout_weight") for child in header], expected)
        self.assertEqual([child.get(attr + "layout_weight") for child in row
                          if child.get(attr + "layout_weight") is not None], expected)

    def test_l3_m225_read_failure_keeps_activity_and_retry(self):
        source = (ROOT / "reference/source/com/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity.java").read_text()
        self.assertIn("this.bWg.showLoading();", source)
        failure = source[source.index("public void cP(boolean z)"):source.index("private List<SignRecord> a(", source.index("public void cP(boolean z)"))]
        self.assertIn("this.bWg.loadMoreFail();", failure)
        self.assertIn("this.bWg.auu();", failure)
        self.assertNotIn("finish()", failure)
        self.assertIn("SignRecordActivity.this.acb();", source)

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
            ).replace("/* PANEL ENTRY */", method("CompanionPanel.java", "void openCheckIn()")).replace(
                "/* PANEL COVER */", method("CompanionPanel.java", "void setCheckInResumed(boolean value)")
            ).replace("/* HOME COVER */", re.search(r"panel\.setCheckInResumed\(value\);",
                method("HomeCompanion.java", "public void setResumed(boolean value)")).group())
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
            for route in ((), ("rejected",), ("read-failed",), ("retired-write",), ("in-flight",), ("record-initial-loading",), ("record-page-failure",), ("records-cover",),
                          ("records-retirement",), ("records-empty",)):
                with self.subTest(route=route):
                    ordinary = subprocess.run(
                        [java, "-cp", ".", "org.mimikko.launcher.companion.OriginalCheckInProbe", *route],
                        cwd=work, capture_output=True, text=True, timeout=10,
                    )
                    self.assertEqual(ordinary.returncode, 0, ordinary.stderr)
                    if ordinary.stdout.strip(): print(ordinary.stdout.strip())
            controls = ("today", "claim", "history", "rules", "records", "record-layout", "active", "replace",
                        "mixed-history")
            for control in controls:
                with self.subTest(control=control):
                    result = subprocess.run(
                        [java, "-cp", ".", "org.mimikko.launcher.companion.JournalDialogOwnershipProbe",
                         control], cwd=work, capture_output=True, text=True, timeout=10,
                    )
                    self.assertEqual(result.returncode, 0, result.stderr)


    def test_today_guard_runs_inside_production_journal_table(self):
        java = shutil.which("java")
        if java is None:
            self.skipTest("Journal store probe NOT_RUN: install a JDK 17+")
        files = {name: (APP / (name + ".java")).read_text(encoding="utf-8")
                 for name in ("Journal", "JournalTable", "CheckInRecords")}
        files.update({
            "Cursor": """package android.database;
                public final class Cursor implements AutoCloseable {
                    private final Object[][] rows;
                    private int i = -1;
                    public Cursor(Object[][] rows) { this.rows = rows; }
                    public boolean moveToFirst() { i = -1; return moveToNext(); }
                    public boolean moveToNext() { return ++i < rows.length; }
                    public long getLong(int j) { return ((Number) rows[i][j]).longValue(); }
                    public int getInt(int j) { return (int) getLong(j); }
                    public String getString(int j) { return (String) rows[i][j]; }
                    public void close() {}
                }""",
            "SQLiteDatabase": """package android.database.sqlite;
                import android.database.Cursor;
                import java.util.ArrayList;
                public final class SQLiteDatabase {
                    public final ArrayList<Object[]> rows = new ArrayList<>();
                    public void execSQL(String q) { throw new AssertionError(q); }
                    public void execSQL(String q, Object[] a) {
                        if (!q.startsWith("INSERT INTO journal")) throw new AssertionError(q);
                        rows.add(new Object[]{rows.size()+1, a[0], a[1], a[2], a[3]});
                    }
                    public Cursor rawQuery(String q, String[] a) {
                        if (q.startsWith("SELECT (SELECT COUNT"))
                            return new Cursor(new Object[][]{{0, 9, 0, 0}});
                        ArrayList<Object[]> out = new ArrayList<>();
                        for (Object[] r : rows) {
                            long target = (Long) r[2];
                            if (q.startsWith("SELECT target FROM")) {
                                if (r[1].equals("STAMP") && target >= Long.parseLong(a[0])
                                        && target <= Long.parseLong(a[1])) out.add(new Object[]{target});
                            } else if (q.contains("WHERE kind=? AND target=?")) {
                                if (r[1].equals(a[0]) && target == Long.parseLong(a[1])) out.add(r);
                            } else throw new AssertionError(q);
                        }
                        return new Cursor(out.toArray(new Object[0][]));
                    }
                }""",
            "TodayGuard": """package org.mimikko.launcher.companion;
                import android.database.sqlite.SQLiteDatabase;
                import java.time.*;
                final class TodayGuard {
                    static void require(boolean ok, String why) {
                        if (!ok) throw new AssertionError(why);
                    }
                    public static void main(String[] args) {
                        Instant instant = Instant.parse("2026-02-06T23:59:59Z");
                        Clock before = Clock.fixed(instant, ZoneOffset.UTC);
                        for (Clock after : new Clock[] {Clock.fixed(instant.plusSeconds(1), ZoneOffset.UTC),
                                Clock.fixed(instant, ZoneOffset.ofHours(1))}) {
                            SQLiteDatabase db = new SQLiteDatabase();
                            Journal.Entry prior = JournalTable.read(db, before).stamp(0);
                            Journal.Entry today = JournalTable.read(db, after).stamp(0);
                            require(JournalTable.recordToday(db, after, prior) == null
                                    && db.rows.isEmpty(), "Today backfilled the previous date");
                            JournalTable.Receipt stamp = JournalTable.recordToday(db, after, today);
                            require(stamp != null && stamp.recorded == today.target && db.rows.size() == 1,
                                    "current date not committed");
                            require(JournalTable.recordToday(db, after, today).seq == stamp.seq
                                    && db.rows.size() == 1, "duplicate current stamp");
                            JournalTable.Receipt makeup = JournalTable.record(db, after, prior);
                            require(makeup != null && makeup.entry.target == prior.target
                                    && makeup.recorded == today.target, "dated fixture/M226 regressed");
                            require(JournalTable.recordToday(db, after, prior) == null,
                                    "stale Today returned an explicit make-up receipt");
                            Journal.Entry fixture = JournalTable.read(db, after).playGoal;
                            require(JournalTable.recordToday(db, after, fixture) == null
                                    && JournalTable.record(db, after, fixture) != null,
                                    "fixture mission reward or Today mode regressed");
                        }
                    }
                }""",
        })
        with tempfile.TemporaryDirectory(prefix="mimikko-journal-table-") as tmp:
            work = Path(tmp)
            for name, source in files.items():
                (work / (name + ".java")).write_text(source, encoding="utf-8")
            compile_result = subprocess.run(
                [java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", ".",
                 *sorted(p.name for p in work.glob("*.java"))],
                cwd=work, capture_output=True, text=True, timeout=30,
            )
            self.assertEqual(compile_result.returncode, 0, compile_result.stderr)
            result = subprocess.run(
                [java, "-cp", ".", "org.mimikko.launcher.companion.TodayGuard"],
                cwd=work, capture_output=True, text=True, timeout=10,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
