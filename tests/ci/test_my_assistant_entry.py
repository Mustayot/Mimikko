"""Focused no-device contracts for the provisional P9 settings and apparel routes."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
ASSISTANT = ROOT / "app/src/main/java/org/mimikko/launcher/assistant"


DOUBLES = {
    "Context.java": """package android.content;
        public class Context {
            public android.content.res.Resources getResources() { return new android.content.res.Resources(); }
            public static final int MODE_PRIVATE = 0;
            public final SharedPreferences prefs = new SharedPreferences();
            public SharedPreferences getSharedPreferences(String name, int mode) {
                if (!"home_bird".equals(name) || mode != MODE_PRIVATE) throw new AssertionError(name);
                return prefs;
            }
        }
    """,
    "SharedPreferences.java": """package android.content;
        import java.util.ArrayList;
        import java.util.LinkedHashMap;
        import java.util.LinkedHashSet;
        import java.util.Map;
        import java.util.Set;
        public class SharedPreferences {
            public interface OnSharedPreferenceChangeListener {
                void onSharedPreferenceChanged(SharedPreferences prefs, String key);
            }
            private final Map<String, Object> values = new LinkedHashMap<>();
            private final Set<OnSharedPreferenceChangeListener> listeners = new LinkedHashSet<>();
            public int writes;
            public boolean deferNotification;
            public void dispatch(String key) {
                for (OnSharedPreferenceChangeListener listener : new ArrayList<>(listeners)) {
                    listener.onSharedPreferenceChanged(this, key);
                }
            }
            public boolean getBoolean(String key, boolean fallback) {
                return (boolean) values.getOrDefault(key, fallback);
            }
            public int getInt(String key, int fallback) {
                return (int) values.getOrDefault(key, fallback);
            }
            public void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {
                listeners.add(l);
            }
            public void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {
                listeners.remove(l);
            }
            public int observers() { return listeners.size(); }
            public Editor edit() { return new Editor(); }
            public class Editor {
                private String key;
                private Object value;
                public Editor putInt(String key, int value) {
                    this.key = key; this.value = value; return this;
                }
                public Editor putBoolean(String key, boolean value) {
                    this.key = key; this.value = value; return this;
                }
                public void apply() {
                    writes++;
                    Object old = values.put(key, value);
                    if (!deferNotification && !value.equals(old)) dispatch(key);
                }
            }
        }
    """,
    "NoticePool.java": """package org.mimikko.launcher.companion;
        public final class NoticePool {
            public static java.util.List<String> atNoon(android.content.SharedPreferences settings) {
                return ClassicReturn.pool(java.time.LocalTime.NOON, "STUDENT",
                        CompanionRandomNotices.effectiveFlags(settings));
            }
        }
    """,
    "R.java": """package com.android.launcher3;
        public final class R {
            public static final class string {
                public static final int service_grid_mine=1, my_assistant_settings=2,
                        my_assistant_done=3, my_assistant_back=4, floating_servant_page=51,
                        floating_servant_missing_renderer=52, floating_servant_bangumi_unavailable=53,
                        service_grid_schedule=54, floating_servant_exit=55, my_assistant_notices=56;
            }
            public static final class layout {
                public static final int my_assistant=5, my_assistant_voice=6, my_assistant_notices=57;
            }
            public static final class id {
                public static final int my_assistant_settings=7, bird_mute=8, bird_touch_voice=9,
                        my_assistant_voice_master=10, my_assistant_touch_voice=11,
                        my_assistant_outfit=12, my_assistant_color=13,
                        my_assistant_show_character=14, my_assistant_touch_character=15, my_assistant_wardrobe_home=16,
                        my_assistant_notices=17, notice_random=18, notice_identity=19, notice_official=20,
                        notice_cute=21, notice_birthday=22, notice_daily=23,
                        my_assistant_dressup_voice=24, my_assistant_shake_voice=25, my_assistant_battery_voice=26,
                        my_assistant_network_voice=27, my_assistant_role=28,
                        my_assistant_language=29, my_assistant_level=30, my_assistant_salutation=31,
                        my_assistant_lock=32, my_assistant_position_reset=33;
            }
        }
    """,
    "ViewTreeObserver.java": """package android.view;
        public final class ViewTreeObserver {
            public interface OnWindowFocusChangeListener { void onWindowFocusChanged(boolean focused); }
            public OnWindowFocusChangeListener listener;
            public void addOnWindowFocusChangeListener(OnWindowFocusChangeListener value) {
                if (listener != null) throw new AssertionError("Duplicate focus owner");
                listener = value;
            }
            public void removeOnWindowFocusChangeListener(OnWindowFocusChangeListener value) {
                if (listener != value) throw new AssertionError("Wrong focus owner");
                listener = null;
            }
            public boolean isAlive() { return true; }
        }
    """,
    "View.java": """package android.view;
        import java.util.ArrayList;
        import java.util.HashMap;
        import java.util.List;
        import java.util.Map;
        public class View {
            private final ViewTreeObserver observer = new ViewTreeObserver();
            public ViewTreeObserver getViewTreeObserver() { return observer; }
            public static final int VISIBLE = 0, GONE = 8;
            private int visibility;
            public void setVisibility(int value) { visibility = value; }
            public int getVisibility() { return visibility; }
            public interface OnClickListener { void onClick(View view); }
            public interface OnAttachStateChangeListener {
                void onViewAttachedToWindow(View view);
                void onViewDetachedFromWindow(View view);
            }
            public boolean attached = true;
            public boolean focused = true;
            private final List<OnAttachStateChangeListener> lifecycle = new ArrayList<>();
            public void addOnAttachStateChangeListener(OnAttachStateChangeListener value) {
                lifecycle.add(value);
            }
            public void removeOnAttachStateChangeListener(OnAttachStateChangeListener value) {
                lifecycle.remove(value);
            }
            public void attach(boolean value) {
                attached = value;
                for (OnAttachStateChangeListener listener : new ArrayList<>(lifecycle)) {
                    if (value) listener.onViewAttachedToWindow(this);
                    else listener.onViewDetachedFromWindow(this);
                }
            }
            private boolean enabled = true;
            protected OnClickListener click;
            private final Map<Integer, View> children = new HashMap<>();
            public void add(int id, View child) { children.put(id, child); }
            @SuppressWarnings("unchecked")
            public <T extends View> T findViewById(int id) { return (T) children.get(id); }
            public boolean isAttachedToWindow() { return attached; }
            public boolean hasWindowFocus() { return focused; }
            public void setOnClickListener(OnClickListener listener) { click = listener; }
            public void setEnabled(boolean value) { enabled = value; }
            public boolean isEnabled() { return enabled; }
            public boolean performClick() {
                if (!enabled || click == null) return false;
                click.onClick(this);
                return true;
            }
        }
    """,
    "CheckBox.java": """package android.widget;
        import android.view.View;
        import java.util.function.Consumer;
        public class CheckBox extends View {
            private boolean value;
            public Consumer<Boolean> change;
            public boolean isChecked() { return value; }
            public void setChecked(boolean requested) {
                if (value == requested) return;
                value = requested;
                if (change != null) change.accept(value);
            }
            @Override public boolean performClick() {
                if (!isEnabled()) return false;
                setChecked(!value);
                return super.performClick();
            }
        }
    """,
    "LayoutInflater.java": """package android.view;
        import android.content.Context;
        import android.widget.CheckBox;
        import com.android.launcher3.R;
        public final class LayoutInflater {
            private static android.widget.TextView button(String label) {
                android.widget.TextView row = new android.widget.TextView(null);
                row.setText(label);
                return row;
            }
            public static LayoutInflater from(Context context) { return new LayoutInflater(); }
            public View inflate(int id, View unused) {
                View view = new View();
                if (id == R.layout.my_assistant) {
                    view.add(R.id.my_assistant_settings, new View());
                    view.add(R.id.my_assistant_role, button("role"));
                    view.add(R.id.my_assistant_language, button("language"));
                    view.add(R.id.my_assistant_level, button("level"));
                    view.add(R.id.my_assistant_salutation, button("salutation"));
                    view.add(R.id.my_assistant_outfit, button("outfit"));
                    view.add(R.id.my_assistant_color, button("color"));
                    View explanation = new View();
                    explanation.setVisibility(View.GONE);
                    view.add(R.id.my_assistant_wardrobe_home, explanation);
                }
                if (id == R.layout.my_assistant_voice) {
                    view.add(R.id.my_assistant_voice_master, new CheckBox());
                    view.add(R.id.my_assistant_touch_voice, new CheckBox());
                    view.add(R.id.my_assistant_dressup_voice, new CheckBox());
                    view.add(R.id.my_assistant_shake_voice, new CheckBox());
                    view.add(R.id.my_assistant_battery_voice, new CheckBox());
                    view.add(R.id.my_assistant_network_voice, new CheckBox());
                    view.add(R.id.my_assistant_notices, new View());
                    view.add(R.id.my_assistant_show_character, new CheckBox());
                    view.add(R.id.my_assistant_touch_character, new CheckBox());
                    view.add(R.id.my_assistant_lock, new CheckBox());
                    view.add(R.id.my_assistant_position_reset, new View());
                }
                if (id == R.layout.my_assistant_notices) {
                    for (int row : new int[]{R.id.notice_random, R.id.notice_identity, R.id.notice_official,
                            R.id.notice_cute, R.id.notice_birthday, R.id.notice_daily}) {
                        view.add(row, new CheckBox());
                    }
                }
                return view;
            }
        }
    """,
    "Activity.java": """package android.app;
        public class Activity extends android.content.Context {
            public android.view.View content;
            private boolean finishing;
            protected void onCreate(android.os.Bundle state) {}
            protected void onStart() {}
            protected void onStop() {}
            protected void onDestroy() {}
            public void setContentView(android.view.View view) { content = view; }
            public boolean isFinishing() { return finishing; }
            public void finish() { finishing = true; }
            public void createForTest() { onCreate(null); }
            public void startForTest() { onStart(); }
            public void stopForTest() { onStop(); }
            public void destroyForTest() { onDestroy(); }
        }
    """,
    "Bundle.java": "package android.os; public class Bundle {}",
    "Resources.java": """package android.content.res;
        public final class Resources {
            public DisplayMetrics getDisplayMetrics() { return new DisplayMetrics(); }
            public static final class DisplayMetrics { public float density = 1; }
        }
    """,
    "ViewGroup.java": """package android.view;
        public class ViewGroup extends View {
            public final java.util.List<View> views = new java.util.ArrayList<>();
            public void addView(View child) { views.add(child); }
            public static class LayoutParams { public static final int MATCH_PARENT = -1; }
        }
    """,
    "LinearLayout.java": """package android.widget;
        public class LinearLayout extends android.view.ViewGroup {
            public static final int VERTICAL = 1;
            public LinearLayout(android.content.Context context) {}
            public void setOrientation(int value) {}
            public void setPadding(int start, int top, int end, int bottom) {}
            public void addView(android.view.View child, LayoutParams params) { addView(child); }
            public static final class LayoutParams extends android.view.ViewGroup.LayoutParams {
                public LayoutParams(int width, int height, int weight) {}
            }
        }
    """,
    "TextView.java": """package android.widget;
        public class TextView extends android.view.View {
            private CharSequence label;
            public void setAllCaps(boolean value) {}
            public void setSingleLine(boolean value) {}
            public void setText(CharSequence title) { label = title; }
            public CharSequence getText() { return label; }
            public int text;
            public TextView(android.content.Context context) {}
            public void setText(int resource) { text = resource; }
            public void setTextSize(int size) {}
        }
    """,
    "Button.java": """package android.widget;
        public class Button extends TextView {
            public Button(android.content.Context context) { super(context); }
        }
    """,
    "PlannerActivity.java": """package org.mimikko.launcher.planner;
        public final class PlannerActivity {
            public static int rosterOpens;
            public static void openRoster(android.app.Activity owner) { rosterOpens++; }
        }
    """,
    "AlertDialog.java": """package android.app;
        import android.content.Context;
        import android.view.View;
        import java.util.function.Consumer;
        public final class AlertDialog {
            public static AlertDialog latest;
            public static Runnable nextShow;
            public final View content;
            public final int title;
            private Consumer<AlertDialog> onDismiss;
            private boolean showing;
            public boolean deferDismiss;
            public AlertDialog(View content, int title) { this.content=content; this.title=title; }
            public void show() {
                showing=true;
                latest=this;
                Runnable shown = nextShow;
                nextShow = null;
                if (shown != null) shown.run();
            }
            public void dismiss() {
                if (!showing) return;
                showing=false;
                if (!deferDismiss) dispatchDismiss();
            }
            public void dispatchDismiss() {
                if (onDismiss != null) onDismiss.accept(this);
            }
            public boolean isShowing() { return showing; }
            public void setOnDismissListener(Consumer<AlertDialog> listener) { onDismiss=listener; }
            public static final class Builder {
                private View content;
                private int title;
                public Builder(Context context) { }
                public Builder setTitle(int value) { title=value; return this; }
                public Builder setView(View value) { content=value; return this; }
                public Builder setNegativeButton(int id, Object listener) { return this; }
                public AlertDialog create() { return new AlertDialog(content, title); }
            }
        }
    """,
}

class MyAssistantEntryTest(unittest.TestCase):
    def test_mine_is_routed_without_unblocking_unrelated_actions(self):
        source = (ASSISTANT / "ServicePage.java").read_text(encoding="utf-8")
        self.assertRegex(source, r"findViewById\(R\.id\.service_mine\)\s*"
                                 r"\.setOnClickListener\(v -> myAssistant\.open\(\)\)")
        self.assertNotRegex(source, r"for \(int id : new int\[\]\{[^}]*R\.id\.service_mine")
        for name in ("service_login", "service_store", "service_skin"):
            self.assertRegex(source, rf"for \(int id : new int\[\]\{{[^}}]*R\.id\.{name}")
        self.assertRegex(source, r"void dispose\(\)\s*\{\s*myAssistant\.dispose\(\);")

    def test_mine_has_independent_outfit_and_color_controls(self):
        layout = ROOT / "app/src/main/res/layout/my_assistant.xml"
        android = "{http://schemas.android.com/apk/res/android}"
        rows = {row.get(android + "id"): row.get(android + "text")
                for row in ET.parse(layout).getroot().iter()}
        self.assertEqual(rows.get("@+id/my_assistant_language"), "@string/classic_voice_language")
        self.assertEqual(rows.get("@+id/my_assistant_level"), "@string/classic_voice_level")
        self.assertEqual(rows.get("@+id/my_assistant_salutation"), "@string/classic_voice_salutation")
        self.assertEqual(rows.get("@+id/my_assistant_role"), "@string/classic_role_current")
        self.assertEqual(rows.get("@+id/my_assistant_outfit"), "@string/classic_wardrobe_outfit")
        self.assertEqual(rows.get("@+id/my_assistant_color"), "@string/classic_wardrobe_color")
        self.assertEqual(rows.get("@+id/my_assistant_settings"), "@string/my_assistant_settings")

    def test_m123_separates_visibility_and_touch_from_voice(self):
        layout = ROOT / "app/src/main/res/layout/my_assistant_voice.xml"
        android = "{http://schemas.android.com/apk/res/android}"
        tree = ET.parse(layout).getroot()
        rows = [row.get(android + "text") for row in tree.iter()
                if row.get(android + "text") is not None]
        self.assertEqual(rows, ["@string/classic_companion_voice_section",
                                "@string/bird_voice", "@string/my_assistant_dressup_voice",
                                "@string/classic_shake_voice_title", "@string/bird_touch_voice",
                                "@string/classic_battery_voice_title", "@string/my_assistant_network_voice",
                                "@string/my_assistant_activity_hint",
                                "@string/my_assistant_notices", "@string/my_assistant_notices_description",
                                "@string/companion_other_settings",
                                "@string/companion_show_character", "@string/companion_touch_character",
                                "@string/my_assistant_lock", "@string/my_assistant_position_reset"])
        self.assertEqual(tree.tag, "ScrollView")

    def test_notice_rows_and_l3_chinese_labels(self):
        res = ROOT / "app/src/main/res"
        android = "{http://schemas.android.com/apk/res/android}"
        tree = ET.parse(res / "layout/my_assistant_notices.xml").getroot()
        self.assertEqual(tree.tag, "ScrollView")
        ids = ["notice_random", "notice_identity", "notice_official",
               "notice_cute", "notice_birthday", "notice_daily"]
        keys = ["my_assistant_notices", *ids[1:]]
        rows = [(row.get(android + "id"), row.get(android + "text")) for row in tree.iter("CheckBox")]
        self.assertEqual(rows, [("@+id/" + name, "@string/" + key) for name, key in zip(ids, keys)])
        keys.append("my_assistant_notices_description")
        for locale in ("values", "values-zh-rCN"):
            labels = {item.get("name"): item.text for item in ET.parse(res / locale / "my_assistant.xml").getroot()}
            self.assertTrue(all(labels.get(key) for key in keys))
            if locale == "values-zh-rCN":
                self.assertEqual([labels[key] for key in keys], [
                    "非定时提醒", "身份提醒", "日常提醒(正式)", "日常提醒(可爱)",
                    "他人生日提醒", "不定时日常提醒", "开启或者关闭助手非定时提醒语音"])

    def test_m266_uses_the_existing_my_assistant_entry_only_in_the_private_proxy(self):
        proxy = ROOT / "experiments/servant-proxy/android"
        activity = proxy / "java/org/mimikko/launcher/proxy/ServantProxyActivity.java"
        manifest = ET.parse(proxy / "AndroidManifest.xml").getroot()
        android = "{http://schemas.android.com/apk/res/android}"
        routes = [(row.get(android + "name"), row.get(android + "exported"))
                  for row in manifest.findall("./application/activity")]
        self.assertEqual(routes, [("org.mimikko.launcher.proxy.ServantProxyActivity", "false")])
        self.assertRegex(activity.read_text(encoding="utf-8"),
                         r"action\(content, R\.string\.service_grid_mine, .*::open\)")

    def test_home_shares_the_binding_with_its_playback_callback(self):
        home = (ASSISTANT.parent / "companion/HomeCompanion.java").read_text(encoding="utf-8")
        self.assertIn("this::refreshFigureVoice", home)
        self.assertRegex(home, r"if \(!disposed\)\s*\{\s*voiceControls\.attach\(\);")
        self.assertRegex(home, r"void onDetachedFromWindow\(\)\s*\{[^}]*"
                               r"voiceControls\.detach\(\);[^}]*super\.onDetachedFromWindow\(\);")
        self.assertIn("figure.setMuted(isMuted());", home)
        self.assertIn("figure.setTouchVoiceEnabled(CompanionVoiceControls.touchEnabled(settings));", home)

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_native_flow_against_platform_signatures(self):
        actual = ASSISTANT / "MyAssistantRoute.java"
        binding = ASSISTANT.parent / "companion/CompanionVoiceControls.java"
        timing = ASSISTANT.parent / "companion/ClassicActionTiming.java"
        returns = ASSISTANT.parent / "companion/ClassicReturn.java"
        notices = ASSISTANT.parent / "companion/CompanionRandomNotices.java"
        entry = ASSISTANT.parent / "companion/ClassicWardrobeEntry.java"
        display = ASSISTANT.parent / "companion/CompanionDisplayControls.java"
        proxy = ROOT / ("experiments/servant-proxy/android/java/org/mimikko/launcher/proxy/"
                        "ServantProxyActivity.java")
        probe = ROOT / "tests/analysis/MyAssistantRouteProbe.java.in"
        with tempfile.TemporaryDirectory() as workspace:
            work = Path(workspace)
            files = []
            for name, source in DOUBLES.items():
                path = work / name
                path.write_text(source, encoding="utf-8")
                files.append(path)
            harness = work / "MyAssistantRouteProbe.java"
            harness.write_bytes(probe.read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"
            ]
            compiled = subprocess.run(
                compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                            "-d", work, actual, binding, timing, returns, notices,
                            entry, display, proxy, harness] + files,
                capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(
                ["java", "-cp", work, "org.mimikko.launcher.assistant.MyAssistantRouteProbe"],
                capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("168 Android-signature host assertions passed", result.stdout)


if __name__ == "__main__":
    unittest.main()
