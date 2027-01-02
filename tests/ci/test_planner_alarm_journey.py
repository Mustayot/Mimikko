"""Run the maintained private alert route and UI against deterministic Android doubles."""
from pathlib import Path
import re
import shutil
import sqlite3
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
HARNESS = ROOT / "tests/analysis/PlannerAlarmProbe.java.in"

DOUBLES = {
    "org/mimikko/launcher/companion/ClassicAlarmVoice.java": """
        package org.mimikko.launcher.companion;
        import android.content.Context;
        public final class ClassicAlarmVoice {
            public enum Cue {
                BREAKFAST;
                public static Cue roster(String name) { return "BREAKFAST".equals(name) ? BREAKFAST : null; }
            }
            public static Clip approved;
            public static boolean configured = true, muted;
            public static Cue requested;
            public static int selects;
            public static Clip select(Context context, Cue cue) {
                if (cue == null) return null;
                requested = cue;
                selects++;
                return configured && !muted ? approved : null;
            }
            public static final class Clip {
                public boolean live = true;
                public boolean canStart(Context context) { return live; }
            }
        }""",
    "android/content/Context.java": """package android.content; public class Context {
        public final android.os.Vibrator vibrator = new android.os.Vibrator();
        public <T> T getSystemService(Class<T> service) { return service.cast(vibrator); }
    }""",
    "android/os/VibrationEffect.java": """package android.os; public class VibrationEffect {
        public static VibrationEffect createWaveform(long[] pattern, int repeat) {
            if (pattern.length != 20 || repeat != -1) throw new AssertionError("not bounded");
            for (int i = 0; i < pattern.length; i++)
                if (pattern[i] != (i % 2 == 0 ? 1000 : 2000)) throw new AssertionError("wrong waveform");
            return new VibrationEffect();
        }
    }""",
    "android/os/Vibrator.java": """package android.os; public class Vibrator {
        public boolean present = true, reject;
        public int starts, cancels;
        public boolean hasVibrator() { return present; }
        public void vibrate(VibrationEffect effect) {
            if (reject) throw new IllegalStateException();
            starts++;
        }
        public void cancel() { cancels++; }
    }""",
    "android/content/Intent.java": """package android.content;
        public class Intent {
            public final Class<?> owner;
            private final java.util.Map<String,Boolean> flags = new java.util.HashMap<>();
            public String getAction() { return action; }
            public String getDataString() { return data == null ? null : data.toString(); }
            public Intent putExtra(String key, boolean value) { flags.put(key,value); return this; }
            public boolean getBooleanExtra(String key, boolean fallback) { return flags.getOrDefault(key, fallback); }
            public String action;
            public android.net.Uri data;
            public Intent(Context context, Class<?> owner) { this.owner = owner; }
            public Intent setAction(String value) { action = value; return this; }
            public Intent setData(android.net.Uri uri) { data = uri; return this; }
        }""",
    "android/content/ContentValues.java": """package android.content;
        public class ContentValues extends java.util.HashMap<String, Object> {}""",
    "android/content/res/Resources.java": """package android.content.res;
        public class Resources {
            public String[] getStringArray(int ignored) {
                return new String[]{"GOOD_MORNING","GOOD_EVENING","BREAKFAST","LUNCH","DINNER",
                    "SCHOOL","JOB","WORK","HOMEWORK","DATE","CUSTOM","BIRTHDAY"};
            }
        }""",
    "android/net/Uri.java": """package android.net; public class Uri {
        private final String uri;
        private Uri(String value) { uri = value; }
        public static Uri parse(String value) { return new Uri(value); }
        @Override public String toString() { return uri; }
    }""",
    "android/view/View.java": """package android.view;
        public class View {
            public static final int VISIBLE = 0, GONE = 8;
            private int visibility;
            private boolean enabled = true;
            public boolean attached = true, focused = true;
            private java.util.function.Consumer<View> click;
            protected final java.util.Map<Integer,View> children = new java.util.HashMap<>();
            public <T extends View> T findViewById(int id) {
                @SuppressWarnings("unchecked") T found = (T) children.get(id);
                if (found == null) throw new AssertionError("Missing view " + id);
                return found;
            }
            public void setVisibility(int value) { visibility = value; }
            public void setEnabled(boolean value) { enabled = value; }
            public boolean isEnabled() { return enabled; }
            public boolean isAttachedToWindow() { return attached; }
            public boolean hasWindowFocus() { return focused; }
            public boolean isShown() { return visibility == VISIBLE; }
            public void setOnClickListener(java.util.function.Consumer<View> callback) { click = callback; }
            public void tap() { if (enabled && visibility == VISIBLE && click != null) click.accept(this); }
        }""",
    "android/view/LayoutInflater.java": """package android.view;
        import android.widget.Button;
        import android.widget.TextView;
        import com.android.launcher3.R;
        public class LayoutInflater {
            public View inflate(int resource, View parent, boolean attach) {
                if (resource != R.layout.planner_alarm_alert || attach) throw new AssertionError();
                View layout = new View();
                for (int key : new int[]{R.id.alarm_alert_type, R.id.alarm_alert_label,
                        R.id.alarm_alert_status, R.id.alarm_alert_clock}) {
                    layout.children.put(key, new TextView());
                }
                for (int key : new int[]{R.id.alarm_alert_snooze, R.id.alarm_alert_clear, R.id.alarm_alert_back}) {
                    layout.children.put(key, new Button());
                }
                return layout;
            }
        }""",
    "android/widget/TextView.java": """package android.widget;
        public class TextView extends android.view.View {
            public String text;
            public void setText(CharSequence value) { text = value == null ? null : value.toString(); }
            public void setText(int id) { text = "" + id; }
        }""",
    "android/widget/Button.java": "package android.widget; public class Button extends TextView {}",
    "android/widget/LinearLayout.java": """package android.widget;
        public class LinearLayout extends android.view.View {
            android.view.View only;
            public void addView(android.view.View v) { only = v; }
            @Override public <T extends android.view.View> T findViewById(int id) { return only.findViewById(id); }
        }""",
    "android/widget/Toast.java": """package android.widget;
        public class Toast {
            public static final int LENGTH_LONG = 1, LENGTH_SHORT = 0;
            public static int last, shown;
            public static Toast makeText(android.content.Context owner, int label, int length) {
                last = label;
                return new Toast();
            }
            public void show() { shown++; }
        }""",
    "android/os/Bundle.java": "package android.os; public class Bundle {}",
    "android/os/Looper.java": """package android.os;
        public class Looper { public static Looper getMainLooper() { return new Looper(); } }""",
    "android/os/SystemClock.java": """package android.os; public class SystemClock {
        public static long uptimeMillis() { return Handler.now; }
    }""",
    "android/os/Handler.java": """package android.os;
        public class Handler {
            private static final java.util.ArrayDeque<Runnable> QUEUE = new java.util.ArrayDeque<>();
            public Handler(Looper looper) {}
            static long now;
            private static final java.util.LinkedHashMap<Runnable,Long> delayed = new java.util.LinkedHashMap<>();
            public void post(Runnable task) { QUEUE.add(task); }
            public void postDelayed(Runnable task, long ms) { delayed.put(task, now + ms); }
            public void removeCallbacks(Runnable task) { delayed.remove(task); }
            public static void advance(long ms) {
                now += ms;
                for (Runnable task : new java.util.ArrayList<>(delayed.keySet())) {
                    if (delayed.get(task) <= now) { delayed.remove(task); QUEUE.add(task); }
                }
                drain();
            }
            public static void drain() { while (!QUEUE.isEmpty()) QUEUE.remove().run(); }
        }""",
    "android/app/Activity.java": """package android.app;
        public class Activity extends android.content.Context {
            private boolean finishing;
            public boolean focused = true, destroyed;
            public int focusReadsBeforeLoss = -1;
            public android.view.LayoutInflater getLayoutInflater() {return new android.view.LayoutInflater();}
            public android.content.res.Resources getResources() {return new android.content.res.Resources();}
            public boolean isFinishing() {return finishing;}
            public boolean isDestroyed() {return destroyed;}
            public boolean hasWindowFocus() {
                if (focusReadsBeforeLoss == 0) { focusReadsBeforeLoss = -1; focused = false; }
                else if (focusReadsBeforeLoss > 0) focusReadsBeforeLoss--;
                return focused;
            }
            public void finish() {finishing = true;}
        }""",
    "android/app/Application.java": """package android.app;
        public class Application extends android.content.Context {
            public String getPackageName() {return "org.mimikko.launcher";}
            public String getString(int id, Object... args) {return "" + id;}
        }""",
    "android/app/PendingIntent.java": """package android.app;
        import android.content.Context;
        import android.content.Intent;
        public class PendingIntent {
            public static final int FLAG_IMMUTABLE = 1;
            public final Intent intent;
            public final String kind;
            private PendingIntent(Intent intent, int flags, String kind) {
                if (flags != FLAG_IMMUTABLE) throw new AssertionError("not immutable");
                this.intent = intent;
                this.kind = kind;
            }
            public static PendingIntent getActivity(Context ctx, int request, Intent intent, int flags) {
                return new PendingIntent(intent, flags, "activity");
            }
            public static PendingIntent getBroadcast(Context ctx, int request, Intent intent, int flags) {
                return new PendingIntent(intent, flags, "broadcast");
            }
        }""",
    "android/app/Notification.java": """package android.app;
        public class Notification {
            public PendingIntent activity, delete;
            public CharSequence content;
            public boolean autoCancel;
            public String getChannelId() {return "planner";}
            public final java.util.List<PendingIntent> actions = new java.util.ArrayList<>();
            public static class Builder {
                private final Notification n = new Notification();
                public Builder(Application app, String channel) {}
                public Builder setContentText(CharSequence text) {n.content = text; return this;}
                public Builder setContentIntent(PendingIntent item) {n.activity = item; return this;}
                public Builder setDeleteIntent(PendingIntent item) {n.delete = item; return this;}
                public Builder setAutoCancel(boolean value) {n.autoCancel = value; return this;}
                public Builder addAction(Action item) {n.actions.add(item.intent); return this;}
                public Builder setOnlyAlertOnce(boolean ignored) {return this;}
                public Builder setOngoing(boolean ignored) {return this;}
                public Builder setSmallIcon(int ignored) {return this;}
                public Builder setContentTitle(CharSequence title) {return this;}
                public Notification build() {return n;}
            }
            public static class Action {
                PendingIntent intent;
                public static class Builder {
                    private final Action action = new Action();
                    public Builder(Object icon, CharSequence title, PendingIntent intent) {action.intent = intent;}
                    public Action build() {return action;}
                }
            }
        }""",
    "android/app/NotificationManager.java": """package android.app;
        public class NotificationManager {
            public android.service.notification.StatusBarNotification[] getActiveNotifications() {
                return new android.service.notification.StatusBarNotification[0];
            }
            public void cancel(String tag, int id) {}
        }""",
    "android/service/notification/StatusBarNotification.java": """package android.service.notification;
        public class StatusBarNotification {
            public int getId() {return 1;}
            public String getTag() {return "";}
            public String getPackageName() {return "";}
            public android.app.Notification getNotification() {return null;}
        }""",
    "android/text/format/DateFormat.java": """package android.text.format;
        public class DateFormat {
            public static java.text.DateFormat getTimeFormat(android.content.Context app) {
                return java.text.DateFormat.getTimeInstance();
            }
        }""",
    "android/R.java": """package android;
        public class R {public static class drawable {public static final int ic_lock_idle_alarm = 1;}}""",
}


@unittest.skipUnless(shutil.which("java"), "JDK required")
class PlannerAlarmJourneyTest(unittest.TestCase):
    def test_exact_notice_route_alert_ownership_and_action_results(self):
        planner = (JAVA / "Planner.java").read_text(encoding="utf-8")
        activity = (JAVA / "PlannerActivity.java").read_text(encoding="utf-8")

        def method(source, name):
            match = re.search(rf"^    (?:private |static |synchronized )?\w+ {name}\(", source, re.M)
            self.assertIsNotNone(match, name)
            end = source.index("\n    }", match.end()) + len("\n    }")
            return source[match.start():end]

        result = re.search(r"^    enum ActionResult \{[^}]+}", planner, re.M)
        self.assertIsNotNone(result)
        probe = HARNESS.read_text(encoding="utf-8").replace("$RESULT", result.group())
        probe = probe.replace("$PLANNER", "\n\n".join(method(planner, n) for n in ("act", "closeAlert")))
        # Freeze only the clock read in the production saveTask method; no device alarm or DB.
        probe = probe.replace("$SAVE_TASK", method(planner, "saveTask").replace(
            "System.currentTimeMillis()", "scheduleClock"))
        probe = probe.replace("$INTENT", method(activity, "alertIntent") + "\n" + method(activity, "fromDelivery"))
        # Retain the Activity's exact Intent/state decision. Only add the
        # manual executor of the existing real AlarmScreen host fixture.
        on_create = activity.split("protected void onCreate(Bundle saved)", 1)[1].split(
            "protected void onResume()", 1)[0]
        alert_ctor = re.search(r"alarmScreen = (new AlarmScreen\([^;]+\));", on_create)
        self.assertIsNotNone(alert_ctor)
        probe = probe.replace("$ALERT_CREATE", alert_ctor[1][:-1] + ", worker)")
        actual = [JAVA / f"{name}.java" for name in
                  ("AlarmScreen", "AlarmVibration", "AlarmTone", "AlarmTarget", "AlarmAction", "Reminder", "ReminderNotices", "Roster",
                   "Recurrence", "ScheduleDraft")]
        sources = probe + "\n".join(path.read_text(encoding="utf-8") for path in actual)
        resource = "package com.android.launcher3; public class R {"
        for kind in ("array", "id", "layout", "string"):
            names = sorted(set(re.findall(rf"(?<!android\.)R\.{kind}\.(\w+)", sources)))
            fields = " ".join(f"public static final int {name} = {i + 1};" for i, name in enumerate(names))
            resource += "public static final class " + kind + " {" + fields + "}"
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            files = dict(DOUBLES, **{"com/android/launcher3/R.java": resource + "}",
                                     "PlannerAlarmProbe.java": probe})
            paths = []
            for name, text in files.items():
                path = root / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(text, encoding="utf-8")
                paths.append(path)
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            run = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                                 "-d", str(root)] + actual + paths, capture_output=True, text=True)
            self.assertEqual(run.returncode, 0, run.stderr)
            documents = []
            for locale in ("values", "values-zh-rCN"):
                resources = ET.parse(ROOT / "app/src/main/res" / locale / "roster.xml")
                items = resources.findall("./string-array[@name='roster_template_documents']/item")
                self.assertEqual(len(items), 12)
                self.assertTrue(items[2].text)
                self.assertTrue(items[10].text)
                documents.extend((items[2].text, items[10].text))
            run = subprocess.run(["java", "-cp", root, "org.mimikko.launcher.planner.PlannerAlarmProbe", *documents],
                                 capture_output=True, text=True)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("Restored notification: starts=1 picks=1 writes=0", run.stdout)
            self.assertIn("Notification recreation: original voice ownership and regular controls", run.stdout)
            self.assertIn("Active reminder journey:", run.stdout)
            self.assertIn("M222 creation deadline: repeated pause, stale recheck, manual race and refusal passed", run.stdout)
            witness = re.search(r"^M222_SQL ((?:\d+ ?){9})$", run.stdout, re.M)
            self.assertIsNotNone(witness, run.stdout)
            identity, version, due, week, delayed_version, delay, claimed_version, claimed_due, claimed_delay = map(
                int, witness[1].split())
            schema = re.search(r'db\.execSQL\(("CREATE TABLE entries .*?)\);', planner, re.S)[1]
            create = "".join(re.findall(r'"([^"]*)"', schema))
            predicate = re.search(r'db\.update\("entries", row, "([^"]+)", key\(old\)\)', planner)[1]
            self.assertEqual(predicate, "id=? AND version=?")
            # Production transition values from the real host AlarmAction/Planner.act
            # above, persisted through the maintained exact-generation SQLite predicate.
            # No Android scheduling or actual Planner SQLite JNI is simulated as passed.
            db_path = root / "deadline-witness.sqlite"
            update = ("UPDATE entries SET version=?,due=?,snooze_until=?,alert_open=?,state=? WHERE "
                      + predicate)
            with sqlite3.connect(db_path) as db:
                db.execute(create)
                db.execute("INSERT INTO entries(id,version,kind,body,due,state,template,week,alert_open) "
                           "VALUES(?,?,?,?,?,?,?,?,?)",
                           (identity,version,"EVENT","synthetic",due,"REQUESTED","BREAKFAST",week,1))
                receipt = (delayed_version,due,delay,0,"REQUESTED",identity,version)
                self.assertEqual(db.execute(update, receipt).rowcount, 1)
                self.assertEqual(db.execute(update, receipt).rowcount, 0)
            with sqlite3.connect(db_path) as db:
                self.assertEqual(db.execute("SELECT version,due,snooze_until,alert_open FROM entries").fetchone(),
                                 (delayed_version,due,delay,0))
                claim = (claimed_version,claimed_due,claimed_delay,1,"WAITING",identity,delayed_version)
                self.assertEqual(db.execute(update, claim).rowcount, 1)
                self.assertEqual(db.execute(update, claim).rowcount, 0)
                self.assertEqual(db.execute("SELECT version,due,snooze_until,alert_open FROM entries").fetchone(),
                                 (claimed_version,due,0,1))

            print(run.stdout.strip())
