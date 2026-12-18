"""Focused no-device contracts for the provisional P9 → M123 route."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree


ROOT = Path(__file__).resolve().parents[2]
ASSISTANT = ROOT / "app/src/main/java/org/mimikko/launcher/assistant"


DOUBLES = {
    "Context.java": """package android.content;
        public final class Context {
            public static final int MODE_PRIVATE = 0;
            public String getString(int id, Object... args) {
                return "Text " + id + java.util.Arrays.toString(args);
            }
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
                return (Boolean) values.getOrDefault(key, fallback);
            }
            public int getInt(String key, int fallback) {
                return (Integer) values.getOrDefault(key, fallback);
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
                    if (!deferNotification && !java.util.Objects.equals(old, value)) dispatch(key);
                }
            }
        }
    """,
    "R.java": """package com.android.launcher3;
        public final class R {
            public static final class string {
                public static final int service_grid_mine=1, my_assistant_settings=2,
                        my_assistant_done=3, my_assistant_back=4,
                        my_assistant_position_reset_done=21, my_assistant_position_reset_ack=22,
                        my_assistant_exchange_unavailable=30, my_assistant_exchange_rules_title=31,
                        my_assistant_exchange_rules_body=32, my_assistant_exchange_rules_ack=33,
                        my_assistant_unprepared=34, classic_role_current=35, my_assistant_profile_level=36,
                        my_assistant_random_notice_title=37;
            }
            public static final class layout {
                public static final int my_assistant=5, my_assistant_voice=6, my_assistant_random_notices=50;
            }
            public static final class id {
                public static final int my_assistant_settings=7, bird_mute=8, bird_touch_voice=9,
                        my_assistant_voice_master=10, my_assistant_touch_voice=11, my_assistant_role=12,
                        my_assistant_outfit=13, my_assistant_color=14, my_assistant_language=15,
                        my_assistant_level=16, my_assistant_salutation=17,
                        my_assistant_dressup_voice=18, my_assistant_shake_voice=19, my_assistant_battery_voice=20,
                        my_assistant_show_character=23, my_assistant_character_touch=24,
                        my_assistant_position_lock=25, my_assistant_position_reset=26,
                        my_assistant_exchange_rules=40, my_assistant_exchange=41, my_assistant_profile_name=42,
                        my_assistant_profile_level=43, my_assistant_guest_rewards=44,
                        my_assistant_random_notice=51, random_notice_enabled=52,
                        random_notice_identity=53, random_notice_official=54,
                        random_notice_cute=55, random_notice_birthday=56, random_notice_daily=57,
                        random_notice_unreadable=58;
            }
        }
    """,
    "View.java": """package android.view;
        import java.util.ArrayList;
        import java.util.HashMap;
        import java.util.List;
        import java.util.Map;
        public class View {
            public interface OnClickListener { void onClick(View view); }
            public interface OnAttachStateChangeListener {
                void onViewAttachedToWindow(View view);
                void onViewDetachedFromWindow(View view);
            }
            public static final int VISIBLE = 0, GONE = 8;
            public boolean attached = true, focused = true;
            public int visibility;
            private final ViewTreeObserver tree = new ViewTreeObserver(this);
            public ViewTreeObserver getViewTreeObserver() { return tree; }
            public boolean hasWindowFocus() { return focused; }
            public void setVisibility(int next) { visibility = next; }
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
    "ViewTreeObserver.java": """package android.view;
        public final class ViewTreeObserver {
            public interface OnWindowFocusChangeListener { void onWindowFocusChanged(boolean focused); }
            private final View owner;
            private OnWindowFocusChangeListener listener;
            public ViewTreeObserver(View owner) { this.owner = owner; }
            public boolean isAlive() { return true; }
            public boolean observing() { return listener != null; }
            public void addOnWindowFocusChangeListener(OnWindowFocusChangeListener value) { listener=value; }
            public void removeOnWindowFocusChangeListener(OnWindowFocusChangeListener value) {
                if (listener == value) listener=null;
            }
            public void focus(boolean value) {
                owner.focused = value;
                if (listener != null) listener.onWindowFocusChanged(value);
            }
        }
    """,
    "TextView.java": """package android.widget;
        import android.view.View;
        public class TextView extends View {
            private CharSequence text = "Title";
            public CharSequence getText() { return text; }
            public void setText(CharSequence value) { text = value; }
            public void setText(int resource) { text = "Text " + resource; }
            public void setAllCaps(boolean value) {}
            public void setSingleLine(boolean value) {}
        }
    """,
    "Toast.java": """package android.widget;
        import android.content.Context;
        public final class Toast {
            public static final int LENGTH_SHORT = 0;
            public static int shown, last;
            private final int resource;
            private Toast(int resource) { this.resource = resource; }
            public static Toast makeText(Context context, int resource, int duration) {
                if (duration != LENGTH_SHORT) throw new AssertionError("wrong toast duration");
                return new Toast(resource);
            }
            public void show() { last = resource; shown++; }
        }
    """,
    "ClassicReadiness.java": """package org.mimikko.launcher.companion;
        public final class ClassicReadiness {
            public static boolean configured;
            public static boolean hasOriginalSource() { return configured; }
        }
    """,
    "CompoundButton.java": """package android.widget;
        import android.view.View;
        public class CompoundButton extends View {
            public interface OnCheckedChangeListener {
                void onCheckedChanged(CompoundButton control, boolean checked);
            }
            private boolean value, broadcasting;
            private OnCheckedChangeListener listener;
            public boolean isChecked() { return value; }
            public void setOnCheckedChangeListener(OnCheckedChangeListener value) { listener = value; }
            public void setChecked(boolean requested) {
                if (value == requested) return;
                value = requested;
                if (broadcasting || listener == null) return;
                broadcasting = true;
                try { listener.onCheckedChanged(this, value); }
                finally { broadcasting = false; }
            }
            @Override public boolean performClick() {
                if (!isEnabled()) return false;
                setChecked(!value);
                return super.performClick();
            }
        }
    """,
    "CheckBox.java": """package android.widget;
        public class CheckBox extends CompoundButton { }
    """,
    "Switch.java": """package android.widget;
        public class Switch extends CompoundButton { }
    """,
    "LayoutInflater.java": """package android.view;
        import android.content.Context;
        import android.widget.Switch;
        import android.widget.TextView;
        import com.android.launcher3.R;
        public final class LayoutInflater {
            public static LayoutInflater from(Context context) { return new LayoutInflater(); }
            public View inflate(int id, View unused) {
                View view = new View();
                if (id == R.layout.my_assistant) {
                    view.add(R.id.my_assistant_settings, new View());
                    view.add(R.id.my_assistant_profile_name, new TextView());
                    view.add(R.id.my_assistant_profile_level, new TextView());
                    view.add(R.id.my_assistant_guest_rewards, new View());
                    view.add(R.id.my_assistant_exchange, new View());
                    view.add(R.id.my_assistant_exchange_rules, new View());
                    for (int row : new int[] {R.id.my_assistant_role, R.id.my_assistant_outfit,
                            R.id.my_assistant_color, R.id.my_assistant_language, R.id.my_assistant_level,
                            R.id.my_assistant_salutation}) {
                        TextView button = new TextView();
                        button.setVisibility(View.GONE);
                        view.add(row, button);
                    }
                }
                if (id == R.layout.my_assistant_voice) {
                    view.add(R.id.my_assistant_voice_master, new Switch());
                    view.add(R.id.my_assistant_touch_voice, new Switch());
                    view.add(R.id.my_assistant_dressup_voice, new Switch());
                    view.add(R.id.my_assistant_shake_voice, new Switch());
                    view.add(R.id.my_assistant_battery_voice, new Switch());
                    view.add(R.id.my_assistant_show_character, new Switch());
                    view.add(R.id.my_assistant_character_touch, new Switch());
                    view.add(R.id.my_assistant_position_lock, new Switch());
                    view.add(R.id.my_assistant_position_reset, new View());
                    view.add(R.id.my_assistant_random_notice, new View());
                }
                if (id == R.layout.my_assistant_random_notices) {
                    view.add(R.id.random_notice_unreadable, new View());
                    for (int row : new int[] {R.id.random_notice_enabled, R.id.random_notice_identity,
                            R.id.random_notice_official, R.id.random_notice_cute,
                            R.id.random_notice_birthday, R.id.random_notice_daily}) {
                        view.add(row, new Switch());
                    }
                }
                return view;
            }
        }
    """,
    "AlertDialog.java": """package android.app;
        import android.content.Context;
        import android.view.View;
        import java.util.function.Consumer;
        public final class AlertDialog {
            public static AlertDialog latest;
            public final View content;
            public final int title, message;
            private Consumer<AlertDialog> onDismiss;
            private Consumer<AlertDialog> queuedDismiss;
            public boolean deferDismiss;
            private boolean showing;
            public AlertDialog(View content, int title, int message) {
                this.content=content; this.title=title; this.message=message;
            }
            public void show() { showing=true; latest=this; }
            public void dismiss() {
                if (!showing) return;
                showing=false;
                if (deferDismiss) queuedDismiss = onDismiss;
                else if (onDismiss != null) onDismiss.accept(this);
            }
            public void deliverDismiss() {
                Consumer<AlertDialog> callback = queuedDismiss;
                queuedDismiss = null;
                if (callback != null) callback.accept(this);
            }
            public boolean isShowing() { return showing; }
            public void setOnDismissListener(Consumer<AlertDialog> listener) { onDismiss=listener; }
            public static final class Builder {
                private View content;
                private int title, message;
                public Builder(Context context) { }
                public Builder setTitle(int value) { title=value; return this; }
                public Builder setMessage(int value) { message=value; return this; }
                public Builder setView(View value) { content=value; return this; }
                public Builder setNegativeButton(int id, Object listener) { return this; }
                public AlertDialog create() { return new AlertDialog(content, title, message); }
            }
        }
    """,
}

class MyAssistantEntryTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_service_and_home_routes_against_production_methods(self):
        service = (ASSISTANT / "ServicePage.java").read_text(encoding="utf-8")
        heading = (ASSISTANT / "ServiceHeading.java").read_text(encoding="utf-8")
        home = (ASSISTANT.parent / "companion/HomeCompanion.java").read_text(encoding="utf-8")

        def method(source, name):
            start = re.search(rf"(?m)^    (?:@Override )?(?:private |protected |public )?(?:static )?\w+ {name}\(", source)
            self.assertIsNotNone(start, name)
            line_end = source.index("\n", start.end())
            end = line_end if source[start.end():line_end].endswith("}") else (
                source.index("\n    }", line_end) + len("\n    }"))
            return source[start.start():end].replace("@Override ", "").replace("    @Override\n", "")

        service_methods = "\n\n".join(method(service, name) for name in
            ("onCreateViewHolder", "onBindViewHolder", "onViewRecycled", "bindUserActions", "bindUserAction",
             "applyAvatar", "applyPanelArt", "quickIcon", "editorOwnerReady", "stopEditor",
             "clearReturnFocus", "removeFocusObserver", "dispose"))
        tools = (ROOT / "app/src/main/java/com/android/launcher3/DesktopTools.java").read_text(encoding="utf-8")
        theme_key = re.search(r'(?m)^    private static final String SETTINGS_THEME = "[^"]+";', tools)
        self.assertIsNotNone(theme_key)
        theme_route = theme_key.group() + "\n" + method(tools, "openSettingsTheme")
        self.assertIn("getBooleanExtra(SETTINGS_THEME, false)", method(tools, "render"))
        self.assertIn("new SettingsThemePanel(", method(tools, "render"))
        self.assertIn("themePanel.back()", method(tools, "onBackPressed"))
        heading_methods = "\n\n".join(method(heading, name) for name in ("ready", "tap"))
        heading_click = re.search(r"(?m)^        heading\.setOnClickListener\([^;]+;", heading)
        self.assertIsNotNone(heading_click)
        editor_owner = re.search(
            r"(?ms)^    private final View\.OnAttachStateChangeListener editorOwner = .*?^    };", service)
        self.assertIsNotNone(editor_owner)
        home_methods = "\n\n".join(method(home, name) for name in
            ("isMuted", "refreshFigureVoice", "onAttachedToWindow", "onDetachedFromWindow", "dispose"))
        assignment = re.search(r"(?m)^        voiceControls = new CompanionVoiceControls\([^;]+;", home)
        self.assertIsNotNone(assignment)
        template = (ROOT / "tests/analysis/P9OwnershipProbe.java.in").read_text(encoding="utf-8")
        resource_classes = []
        for kind in ("id", "string", "layout", "drawable"):
            names = sorted(set(re.findall(rf"R\.{kind}\.(\w+)", template + service_methods)))
            fields = " ".join(f"static final int {name} = {i + 1};" for i, name in enumerate(names))
            resource_classes.append(f"static final class {kind} {{ {fields} }}")
        code = template.replace("$SERVICE", service_methods).replace("$HOME", home_methods)
        user_binding = re.search(r"(?m)^        private Object userBinding;", service)
        self.assertIsNotNone(user_binding)
        code = code.replace("$USER_BINDING", user_binding.group())
        code = code.replace("$THEME_ROUTE", theme_route)
        code = code.replace("$EDITOR_OWNER", editor_owner.group())
        code = code.replace("$HEADING_METHODS", heading_methods).replace("$HEADING_CLICK", heading_click.group())
        code = code.replace("$VOICE_ASSIGNMENT", assignment.group())
        code = code.replace("$RESOURCES", "static final class R { " + " ".join(resource_classes) + " }")
        with tempfile.TemporaryDirectory() as workspace:
            probe = Path(workspace) / "P9OwnershipProbe.java"
            probe.write_text(code, encoding="utf-8")
            run = subprocess.run(["java", str(probe)], capture_output=True, text=True)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("P9 ownership:", run.stdout)

    def test_settings_sections_follow_supported_l3_order(self):
        layout = ROOT / "app/src/main/res/layout/my_assistant_voice.xml"
        root = ElementTree.parse(layout).getroot()
        self.assertEqual(root.tag, "ScrollView")
        android_id = "{http://schemas.android.com/apk/res/android}id"
        sections = root.find("LinearLayout")
        self.assertEqual([view.get(android_id) for view in sections], [
            "@+id/my_assistant_reminder_group",
            "@+id/my_assistant_behavior_group",
            "@+id/my_assistant_position_reset",
        ])
        self.assertEqual([view.get(android_id) for view in sections[0].iter("Switch")], [
            "@+id/my_assistant_voice_master",
            "@+id/my_assistant_dressup_voice",
            "@+id/my_assistant_shake_voice",
            "@+id/my_assistant_touch_voice",
            "@+id/my_assistant_battery_voice",
        ])
        self.assertEqual([view.get(android_id) for view in sections[1].iter("Switch")], [
            "@+id/my_assistant_show_character",
            "@+id/my_assistant_character_touch",
            "@+id/my_assistant_position_lock",
        ])
        self.assertEqual(len(sections[2].findall("TextView")), 2)

        rows = [row.get(android_id) for row in sections[0]]
        self.assertGreater(rows.index("@+id/my_assistant_random_notice"),
                           rows.index("@+id/my_assistant_battery_voice"))

    def test_random_notice_layout_preserves_master_and_original_categories(self):
        resources = ROOT / "app/src/main/res"
        path = resources / "layout/my_assistant_random_notices.xml"
        root = ElementTree.parse(path).getroot()
        android_id = "{http://schemas.android.com/apk/res/android}id"
        self.assertEqual(root.tag, "ScrollView")
        self.assertEqual([v.get(android_id) for v in root.iter("Switch")], ["@+id/random_notice_" + x
                         for x in ("enabled", "identity", "official", "cute", "birthday", "daily")])
        labels = ElementTree.parse(resources / "values-zh-rCN/companion_random_notice.xml")
        self.assertEqual([v.text for v in labels.iter("string")][:7],
                         ["非定时提醒", "开启或者关闭助手非定时提醒语音", "身份提醒", "日常提醒(正式)",
                          "日常提醒(可爱)", "他人生日提醒", "不定时日常提醒"])

    def test_profile_and_data_subtrees_retain_original_order(self):
        path = ROOT / "app/src/main/res/layout/my_assistant.xml"
        layout = ElementTree.parse(path)
        android_id = "{http://schemas.android.com/apk/res/android}id"
        rows = [v.get(android_id) for v in layout.iter("Button")]
        self.assertEqual(rows, ["@+id/my_assistant_" + name for name in
                                ("exchange_rules", "exchange", "role", "outfit", "color",
                                 "level", "language", "salutation", "settings")])
        self.assertEqual([v.get("{http://schemas.android.com/apk/res/android}progressDrawable")
                          for v in layout.iter("ProgressBar")],
                         ["@drawable/my_assistant_affection_bar", "@drawable/my_assistant_energy_bar"])

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_native_flow_against_platform_signatures(self):
        actual = ASSISTANT / "MyAssistantRoute.java"
        binding = ASSISTANT.parent / "companion/CompanionVoiceControls.java"
        display = ASSISTANT.parent / "companion/CompanionDisplayControls.java"
        wardrobe = ASSISTANT.parent / "companion/ClassicWardrobeEntry.java"
        random = [ASSISTANT.parent / ("companion/" + name + ".java") for name in
                  ("CompanionRandomNotices", "CompanionRandomNoticeControls")]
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
                            "-d", work, actual, binding, display, wardrobe, harness] + random + files,
                capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(
                ["java", "-cp", work, "org.mimikko.launcher.assistant.MyAssistantRouteProbe"],
                capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("29 Android-signature host assertions passed", result.stdout)
            self.assertIn("Assistant original-owner controls passed", result.stdout)
            self.assertIn("Assistant supported reminder controls passed", result.stdout)
            self.assertIn("Assistant M126 random-reminder controls passed", result.stdout)
            self.assertIn("Assistant Home settings ownership and position reset passed", result.stdout)
            self.assertIn("Assistant Switch checked transitions: 8/8", result.stdout)
            self.assertIn("Assistant profile and offline exchange lifecycle passed", result.stdout)
            self.assertIn("Assistant child callback order controls passed", result.stdout)


if __name__ == "__main__":
    unittest.main()
