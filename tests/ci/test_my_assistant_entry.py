"""Focused no-device contracts for the provisional P9 → M123 route."""
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree

from test_classic_foreground_input import method

extract_native_method = method


ROOT = Path(__file__).resolve().parents[2]
ASSISTANT = ROOT / "app/src/main/java/org/mimikko/launcher/assistant"


DOUBLES = {
    "PrivatePageSkin.java": """package com.android.launcher3;
        import android.content.Context;
        import android.view.View;
        import android.view.Window;
        import java.util.IdentityHashMap;
        // The actual paint/revision behavior is exercised by SettingsThemeProbe.
        // This peer records exact native route-to-window binding and retirement.
        public final class PrivatePageSkin {
            public static final IdentityHashMap<Window, PrivatePageSkin> bindings = new IdentityHashMap<>();
            public final View paper;
            public final String page;
            public boolean closed;
            private PrivatePageSkin(Window w, View p, String kind) {
                paper=p; page=kind; bindings.put(w,this);
            }
            public static PrivatePageSkin assistantProfile(Context c, Window w, View p) {
                return new PrivatePageSkin(w,p,"profile");
            }
            public static PrivatePageSkin assistantPage(Context c, Window w, View p, int id) {
                return new PrivatePageSkin(w,p,"page");
            }
            public void resume() {}
            public void close() { closed=true; }
        }
    """,
    "Context.java": """package android.content;
        public final class Context {
            public static final int MODE_PRIVATE = 0;
            public String getString(int id, Object... args) {
                return "Text " + id + java.util.Arrays.toString(args);
            }
            public final SharedPreferences prefs;
            public final int theme;
            public Context() { this(0); }
            public Context(int theme) { this(new SharedPreferences(), theme); }
            private Context(SharedPreferences prefs, int theme) {
                this.prefs = prefs;
                this.theme = theme;
            }
            public Context withTheme(int theme) { return new Context(prefs, theme); }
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
                        my_assistant_position_reset_unavailable=79,
                        my_assistant_exchange_unavailable=30, my_assistant_exchange_rules_title=31,
                        my_assistant_exchange_rules_body=32, my_assistant_exchange_rules_ack=33,
                        my_assistant_source_unconfigured=69, my_assistant_unprepared=34, classic_role_current=35, my_assistant_profile_level=36,
                        my_assistant_random_notice_title=37, classic_wardrobe_outfit=53, classic_wardrobe_color=54,
                        classic_voice_level=55, classic_voice_language=56, classic_voice_salutation=57;
            }
            public static final class style { public static final int ClassicAssistantPage=65; }
            public static final class layout {
                public static final int my_assistant_settings_screen=62, my_assistant_reminder_screen=63, my_assistant=5, my_assistant_voice=6, my_assistant_random_notices=50;
            }
            public static final class id {
                public static final int assistant_child_toolbar=151, assistant_page_title=64, my_assistant_settings=7, bird_mute=8, bird_touch_voice=9,
                        my_assistant_voice_master=10, my_assistant_touch_voice=11, my_assistant_role=12,
                        my_assistant_outfit=13, my_assistant_color=14, my_assistant_language=15,
                        my_assistant_level=16, my_assistant_salutation=17,
                        my_assistant_dressup_voice=18, my_assistant_shake_voice=19, my_assistant_battery_voice=20, my_assistant_network_voice=67, my_assistant_app_voice=66,
                        my_assistant_show_character=23, my_assistant_character_touch=24,
                        my_assistant_position_lock=25, my_assistant_position_reset=26,
                        my_assistant_exchange_rules=40, my_assistant_exchange=41, my_assistant_profile_name=42,
                        my_assistant_profile_level=43, my_assistant_guest_rewards=44,
                        my_assistant_screen_back=45, my_assistant_data_title=46,
                        my_assistant_data_value=47, my_assistant_data_arrow=48,
                        my_assistant_random_notice=51, random_notice_enabled=52,
                        random_notice_identity=53, random_notice_official=54,
                        random_notice_cute=55, random_notice_birthday=56, random_notice_daily=57,
                        random_notice_unreadable=58, my_assistant_settings_body=80, my_assistant_screen_scroll=81,
                        my_assistant_reminder_body=82,
                        my_assistant_voice_master_description=100,
                        my_assistant_dressup_voice_description=101,
                        my_assistant_shake_voice_description=102,
                        my_assistant_touch_voice_description=103,
                        my_assistant_battery_voice_description=104,
                        my_assistant_network_voice_description=105,
                        my_assistant_app_voice_description=106,
                        my_assistant_show_character_description=107,
                        my_assistant_character_touch_description=108,
                        my_assistant_position_lock_description=109,
                        my_assistant_random_notice_description=110;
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
            public static final int VISIBLE = 0, INVISIBLE = 4, GONE = 8;
            public boolean attached = true, focused = true;
            public int visibility;
            public android.content.Context inflationContext;
            private ViewTreeObserver tree = new ViewTreeObserver(this);
            public ViewTreeObserver getViewTreeObserver() { return tree; }
            public void moveTreeObserverToWindow() { tree = tree.moveToWindow(); }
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
            public boolean clickable, focusable;
            public CharSequence description;
            protected OnClickListener click;
            public void setClickable(boolean value) { clickable = value; }
            public void setFocusable(boolean value) { focusable = value; }
            public void setContentDescription(CharSequence value) { description = value; }
            private final Map<Integer, View> children = new HashMap<>();
            public void add(int id, View child) { children.put(id, child); }
            @SuppressWarnings("unchecked")
            public <T extends View> T findViewById(int id) { return (T) children.get(id); }
            public boolean isAttachedToWindow() { return attached; }
            public boolean isShown() { return visibility == VISIBLE; }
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
    "ViewGroup.java": """package android.view;
        public class ViewGroup extends View {
            public static class LayoutParams { public static final int MATCH_PARENT = -1; }
        }
    """,
    "Window.java": """package android.view;
        public class Window {
            public int width, height;
            public void setLayout(int x, int y) { width = x; height = y; }
        }
    """,
    "ViewTreeObserver.java": """package android.view;
        public final class ViewTreeObserver {
            public interface OnPreDrawListener { boolean onPreDraw(); }
            public interface OnWindowFocusChangeListener { void onWindowFocusChanged(boolean focused); }
            private OnPreDrawListener preDraw;
            public int pendingDraws() { return preDraw == null ? 0 : 1; }
            public OnPreDrawListener queuedDraw() { return preDraw; }
            public void addOnPreDrawListener(OnPreDrawListener value) {
                if (preDraw != null) throw new AssertionError("duplicate viewport restore");
                preDraw=value;
            }
            public void removeOnPreDrawListener(OnPreDrawListener value) {
                if (preDraw == value) preDraw=null;
            }
            public void draw() {
                if (preDraw != null && !preDraw.onPreDraw()) throw new AssertionError("suppressed drawing");
            }
            private final View owner;
            private OnWindowFocusChangeListener listener;
            public ViewTreeObserver(View owner) { this.owner = owner; }
            private boolean alive = true;
            public boolean isAlive() { return alive; }
            ViewTreeObserver moveToWindow() {
                ViewTreeObserver merged = new ViewTreeObserver(owner);
                merged.listener = listener;
                merged.preDraw = preDraw;
                preDraw = null;
                listener = null;
                alive = false;
                return merged;
            }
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
    "ScrollView.java": """package android.widget;
        public class ScrollView extends android.view.View {
            public int maxScroll, calls;
            private int y;
            public int getScrollY() { return y; }
            public void scrollTo(int x, int y) {
                if (x != 0) throw new AssertionError("unexpected horizontal scroll");
                calls++;
                this.y = Math.max(0, Math.min(maxScroll, y));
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
            public static String role;
            public static Snapshot snapshot;
            public static Snapshot current() { return snapshot; }
            public static String selectedHomeRole() { return role; }
            public static final class Snapshot {
                private final ClassicWardrobe.Binding binding;
                public Snapshot(ClassicWardrobe.Binding binding) { this.binding = binding; }
                public ClassicWardrobe.Binding wardrobe() { return binding; }
            }
            public static boolean hasOriginalSource() { return configured; }
        }
    """,
    "CompoundButton.java": """package android.widget;
        import android.view.View;
        public class CompoundButton extends TextView {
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
            private static View dataRow() {
                View row = new View();
                row.add(R.id.my_assistant_data_title, new TextView());
                TextView value = new TextView();
                value.setVisibility(View.GONE);
                row.add(R.id.my_assistant_data_value, value);
                row.add(R.id.my_assistant_data_arrow, new View());
                return row;
            }
            private final Context context;
            private LayoutInflater(Context context) { this.context = context; }
            public static LayoutInflater from(Context context) { return new LayoutInflater(context); }
            public View inflate(int id, View unused) {
                View view = new View();
                view.inflationContext = context;
                if (id == R.layout.my_assistant) {
                    view.add(R.id.my_assistant_screen_back, new View());
                    view.add(R.id.my_assistant_screen_scroll, new android.widget.ScrollView());
                    view.add(R.id.my_assistant_settings, dataRow());
                    view.add(R.id.my_assistant_profile_name, new TextView());
                    view.add(R.id.my_assistant_profile_level, new TextView());
                    view.add(R.id.my_assistant_guest_rewards, new View());
                    view.add(R.id.my_assistant_exchange, new View());
                    view.add(R.id.my_assistant_exchange_rules, new View());
                    for (int row : new int[] {R.id.my_assistant_role, R.id.my_assistant_outfit,
                            R.id.my_assistant_color, R.id.my_assistant_language, R.id.my_assistant_level,
                            R.id.my_assistant_salutation}) {
                        View entry = dataRow();
                        entry.setVisibility(View.GONE);
                        view.add(row, entry);
                    }
                }
                if (id == R.layout.my_assistant_voice || id == R.layout.my_assistant_settings_screen) {
                    view.add(R.id.my_assistant_screen_back, new View());
                    view.add(R.id.assistant_page_title, new TextView());
                    view.add(R.id.my_assistant_settings_body, new android.widget.ScrollView());
                    view.add(R.id.my_assistant_voice_master, new Switch());
                    view.add(R.id.my_assistant_touch_voice, new Switch());
                    view.add(R.id.my_assistant_dressup_voice, new Switch());
                    view.add(R.id.my_assistant_shake_voice, new Switch());
                    view.add(R.id.my_assistant_battery_voice, new Switch());
                    view.add(R.id.my_assistant_network_voice, new Switch());
                    view.add(R.id.my_assistant_app_voice, new Switch());
                    view.add(R.id.my_assistant_show_character, new Switch());
                    view.add(R.id.my_assistant_character_touch, new Switch());
                    view.add(R.id.my_assistant_position_lock, new Switch());
                    view.add(R.id.my_assistant_position_reset, new View());
                    view.add(R.id.my_assistant_random_notice, new TextView());
                    int[] controls = {R.id.my_assistant_voice_master, R.id.my_assistant_dressup_voice, R.id.my_assistant_shake_voice, R.id.my_assistant_touch_voice, R.id.my_assistant_battery_voice, R.id.my_assistant_network_voice, R.id.my_assistant_app_voice, R.id.my_assistant_show_character, R.id.my_assistant_character_touch, R.id.my_assistant_position_lock, R.id.my_assistant_random_notice};
                    int[] descriptions = {R.id.my_assistant_voice_master_description, R.id.my_assistant_dressup_voice_description, R.id.my_assistant_shake_voice_description, R.id.my_assistant_touch_voice_description, R.id.my_assistant_battery_voice_description, R.id.my_assistant_network_voice_description, R.id.my_assistant_app_voice_description, R.id.my_assistant_show_character_description, R.id.my_assistant_character_touch_description, R.id.my_assistant_position_lock_description, R.id.my_assistant_random_notice_description};
                    for (int i = 0; i < controls.length; i++) {
                        view.<TextView>findViewById(controls[i]).setText("Setting " + i);
                        TextView description = new TextView();
                        description.setText("Description " + i);
                        view.add(descriptions[i], description);
                    }
                }
                if (id == R.layout.my_assistant_random_notices || id == R.layout.my_assistant_reminder_screen) {
                    view.add(R.id.my_assistant_screen_back, new View());
                    view.add(R.id.assistant_page_title, new TextView());
                    view.add(R.id.random_notice_unreadable, new View());
                    view.add(R.id.my_assistant_reminder_body, new android.widget.ScrollView());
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
            public static boolean delayNextFocus;
            private final android.view.Window window = new android.view.Window();
            public android.view.Window getWindow() { return window; }
            public final View content;
            public final Context pageContext;
            public final int title, message;
            private Consumer<AlertDialog> onDismiss;
            private Consumer<AlertDialog> queuedDismiss;
            public boolean deferDismiss;
            private boolean showing;
            public AlertDialog(View content, int title, int message, Context pageContext) {
                this.content=content; this.title=title; this.message=message;
                this.pageContext=pageContext;
            }
            public void show() {
                showing = true;
                latest = this;
                if (delayNextFocus) {
                    delayNextFocus = false;
                    if (content != null) content.focused = false;
                }
            }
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
                private final Context context;
                public Builder(Context context) { this.context = context; }
                public Builder(Context context, int theme) { this.context = context.withTheme(theme); }
                public Context getContext() { return context; }
                public Builder setTitle(int value) { title=value; return this; }
                public Builder setMessage(int value) { message=value; return this; }
                public Builder setView(View value) { content=value; return this; }
                public Builder setNegativeButton(int id, Object listener) { return this; }
                public AlertDialog create() { return new AlertDialog(content, title, message, context); }
            }
        }
    """,
}

def daily_pager_methods():
    configured = os.environ.get("MIMIKKO_PINNED_DAILY_PAGER")
    if configured:
        native = Path(configured).read_text(encoding="utf-8")
        full_touch = method(native, "public boolean onTouchEvent(MotionEvent ev)")
        start = full_touch.index("case MotionEvent.ACTION_DOWN:")
        stop = full_touch.index("case MotionEvent.ACTION_MOVE:", start)
        down = "void handleTouchDown(MotionEvent ev) { switch (ev.getAction()) {\n"
        down += full_touch[start:stop] + "} }"
        markers = ("public int getCurrentPage()", "public int getNextPage()",
                   "public int getScrollForPage(int index)", "protected void pageBeginTransition()",
                   "protected void pageEndTransition()", "protected boolean isPageInTransition()",
                   "private void resetTouchState()", "private void abortScrollerAnimation(boolean resetNextPage)",
                   "private static int viewportScrollX(", "public boolean onInterceptTouchEvent(MotionEvent ev)",
                   "protected boolean computeScrollHelper(boolean shouldInvalidate)")
        return "\n".join(method(native, marker) for marker in markers) + "\n" + down

    # The regular CI host has no materialized upstream tree. Keep the same witnessed
    # states here; the opt-in native route above executes the actual patched methods.
    return """
        int getCurrentPage() { return mCurrentPage; }
        int getNextPage() { return mNextPage != INVALID_PAGE ? mNextPage : mCurrentPage; }
        int getScrollForPage(int index) { return mPageScrolls[index]; }
        void pageBeginTransition() { mIsPageInTransition = true; }
        void pageEndTransition() { mIsPageInTransition = false; }
        boolean isPageInTransition() { return mIsPageInTransition; }
        void resetTouchState() { mTouchState = TOUCH_STATE_REST; }
        boolean onInterceptTouchEvent(MotionEvent ev) {
            if (ev.getAction() == MotionEvent.ACTION_DOWN && !mScroller.isFinished()) {
                mTouchState = TOUCH_STATE_SCROLLING;
            }
            return mTouchState != TOUCH_STATE_REST;
        }
        void handleTouchDown(MotionEvent ev) {
            if (!mScroller.isFinished()) mScroller.abortAnimation();
        }
        boolean computeScrollHelper(boolean publish) {
            if (mScroller.computeScrollOffset() || mNextPage == INVALID_PAGE || !publish) return false;
            mCurrentPage = mNextPage;
            mNextPage = INVALID_PAGE;
            if (mTouchState == TOUCH_STATE_REST) pageEndTransition();
            return true;
        }
    """


class MyAssistantEntryTest(unittest.TestCase):
    def test_quick_card_open_animations_match_the_checked_in_donor(self):
        legacy = ROOT / "archived/decoded/res"
        ids = ElementTree.parse(legacy / "values/public.xml").getroot()
        route = ROOT / ("reference/source/com/mimikko/mimikkoui/launcher_info_assistant/"
                        "ui/quickmenu/QuickMenuCardProvider.java")
        self.assertIn("bh(bak.a.activity_open_enter, bak.a.activity_open_exit)",
                      route.read_text(encoding="utf-8"))

        def shape(node):
            return node.tag, node.attrib, [shape(child) for child in node]

        for resource, animation in (("0x7f01000f", "enter"), ("0x7f010010", "exit")):
            item = ids.find(f"public[@type='anim'][@id='{resource}']")
            self.assertIsNotNone(item)
            donor = legacy / "anim" / (item.get("name") + ".xml")
            current = ROOT / "app/src/main/res/anim" / f"service_quick_open_{animation}.xml"
            self.assertEqual(shape(ElementTree.parse(donor).getroot()),
                             shape(ElementTree.parse(current).getroot()))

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
             "applyAvatar", "applyPanelArt", "quickIcon", "openQuickTask", "quickOpenOptions",
             "editorOwnerReady", "stopEditor",
             "clearReturnFocus", "removeFocusObserver", "dispose"))
        tools = (ROOT / "app/src/main/java/com/android/launcher3/DesktopTools.java").read_text(encoding="utf-8")
        theme_key = re.search(r'(?m)^    private static final String SETTINGS_THEME = "[^"]+";', tools)
        self.assertIsNotNone(theme_key)
        theme_route = theme_key.group() + "\n" + method(tools, "openSettingsTheme")
        self.assertIn("getBooleanExtra(SETTINGS_THEME, false)", method(tools, "render"))
        self.assertIn("new SettingsThemePanel(", method(tools, "render"))
        self.assertIn("themePanel.back()", method(tools, "onBackPressed"))
        heading_methods = "\n\n".join(method(heading, name) for name in ("ownsWindow", "ready", "tap"))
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
        planner = (ASSISTANT.parent / "planner/PlannerActivity.java").read_text(encoding="utf-8")
        roster = re.findall(r"(?ms)^    public static void openRoster\(Context context.*?^    }", planner)
        self.assertTrue(roster)
        template = template.replace("$ROSTER_ROUTE", "\n".join(roster))
        peer = (ROOT / "tests/analysis/P9DailyPagerPeer.java.in").read_text(encoding="utf-8")
        template = template.replace("$P9_PAGER_PEER", peer.replace("$P9_NATIVE_PAGER", daily_pager_methods()))
        native_patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        settled = re.search(r"(?ms)^\+    public boolean isDailySharePageSettled\(\) \{.*?^\+    \}", native_patch)
        check = "\n".join(line[1:] for line in settled.group().splitlines()) if settled else ""
        installed_pager = os.environ.get("MIMIKKO_PINNED_DAILY_PAGER")
        if installed_pager and settled:
            workspace_source = Path(installed_pager).with_name("Workspace.java").read_text(encoding="utf-8")
            # The executable method must also be present in the strictly applied native patch.
            installed_check = extract_native_method(workspace_source, "public boolean isDailySharePageSettled()")
            self.assertEqual(installed_check.strip(), check.strip())
            check = installed_check
        template = template.replace("$P9_SETTLED", check)
        # Use the actual card, selected-text catalog and reader, not a route-only stub.
        daily = ASSISTANT.parent / "discover"
        sources = []
        for name in ("Catalog", "Edition", "Postcard", "DailyPostcardCard", "DailyPostcardActivity"):
            source = (daily / (name + ".java")).read_text(encoding="utf-8")
            body = re.sub(r"(?m)^(package|import) .*;\n", "", source)
            if name == "Edition":
                body = re.sub(r"\b(Item|Page)\b", lambda match: "Catalog." + match[0], body)
            sources.append(re.sub(r"(?m)^(public )?final class ", r"\1static final class ", body))
        template = template.replace("$DAILY_SOURCES", "\n".join(sources))
        resource_classes = []
        for kind in ("id", "string", "layout", "drawable", "anim"):
            names = sorted(set(re.findall(rf"R\.{kind}\.(\w+)", template + service_methods)))
            fields = " ".join(f"static final int {name} = {i + 1};" for i, name in enumerate(names))
            resource_classes.append(f"static final class {kind} {{ {fields} }}")
        code = template.replace("$SERVICE", service_methods).replace("$HOME", home_methods)
        # Reuse the real Holder fields, including Customize's independent bind owner.
        holder = re.search(r"(?ms)^    static final class Holder extends RecyclerView\.ViewHolder \{.*?^    }",
                           service)
        self.assertIsNotNone(holder)
        binding_fields = re.findall(
            r"(?m)^        private Object [a-zA-Z, ]+;$",
            holder.group())
        self.assertTrue(any("userBinding" in field for field in binding_fields))
        self.assertTrue(any("customBinding" in field for field in binding_fields))
        self.assertTrue(any("quickBinding" in field for field in binding_fields))
        code = code.replace("$HOLDER_BINDINGS", "\n".join(binding_fields))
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
        self.assertEqual(root.get(android_id), "@+id/my_assistant_settings_body")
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
            "@+id/my_assistant_network_voice",
            "@+id/my_assistant_app_voice",
        ])
        self.assertEqual([view.get(android_id) for view in sections[1].iter("Switch")], [
            "@+id/my_assistant_show_character",
            "@+id/my_assistant_character_touch",
            "@+id/my_assistant_position_lock",
        ])
        self.assertEqual(len(sections[2].findall("TextView")), 2)

        a = "{http://schemas.android.com/apk/res/android}"
        for group in sections[:2]:
            for i, view in enumerate(group):
                if view.tag not in ("Switch", "Button"):
                    continue
                description = group[i + 1]
                self.assertEqual(description.get(android_id), view.get(android_id) + "_description")
                self.assertEqual(description.get(a + "focusable"), "false")
                self.assertEqual(description.get(a + "importantForAccessibility"), "no")
        rows = [row.get(android_id) for row in sections[0]]
        self.assertGreater(rows.index("@+id/my_assistant_random_notice"),
                           rows.index("@+id/my_assistant_battery_voice"))

    def test_setting_activities_keep_toolbar_outside_the_scrollable_fragment(self):
        res = ROOT / "app/src/main/res/layout"
        a = "{http://schemas.android.com/apk/res/android}"
        for screen, donor, content in (
                ("my_assistant_settings_screen", "bm", "my_assistant_voice"),
                ("my_assistant_reminder_screen", "bk", "my_assistant_random_notices")):
            original = ElementTree.parse(ROOT / "archived/decoded/res/layout" / (donor + ".xml")).getroot()
            self.assertEqual(original[0].get("layout"), "@layout/db")
            shell = ElementTree.parse(res / (screen + ".xml")).getroot()
            self.assertEqual(shell.get(a + "orientation"), "vertical")
            self.assertEqual(shell.get(a + "layout_height"), "match_parent")
            self.assertEqual([v.get("layout") for v in shell], [
                "@layout/my_assistant_child_toolbar", "@layout/" + content])
            self.assertEqual(shell[1].get(a + "layout_weight"), "1")
        toolbar = ElementTree.parse(res / "my_assistant_child_toolbar.xml").getroot()
        self.assertEqual(toolbar[0].get(a + "contentDescription"), "@string/my_assistant_back")
        self.assertEqual(toolbar[1].get(a + "id"), "@+id/assistant_page_title")

    def test_donor_rules_belong_to_the_existing_profile_activity(self):
        folder = "com/mimikko/servant/function/myservant"
        source = (ROOT / "reference/source" / folder / "MyServantActivity.java").read_text(encoding="utf-8")
        smali = (ROOT / "archived/decoded/smali_classes2" / folder /
                 "MyServantActivity.smali").read_text(encoding="utf-8")
        self.assertIn("axT();", method(source, "void aZ(Object obj)"))
        rules = smali.split(".method private axT()V", 1)[1].split(".end method", 1)[0]
        self.assertIn("->servant_love_rule_label:I", rules)
        self.assertIn("->servant_love_rule:I", rules)
        self.assertIn("->know:I", rules)
        self.assertIn("->mDialog:Landroid/app/Dialog;", rules)
        self.assertNotIn("startActivity", rules)
        paused = re.search(r"^\.method .* on(?:Pause|Stop)\(\)V", smali, re.MULTILINE)
        self.assertIsNone(paused)
        resume = smali.split(".method protected onResume()V", 1)[1].split(".end method", 1)[0]
        self.assertIn("->onResume()V", resume)
        self.assertNotIn("->dismissDialog()V", resume)

    def test_donor_m124_uses_an_existing_roster_on_an_ordinary_cover(self):
        folder = Path("com/mimikko/servant/function/choose")
        donor = (ROOT / "reference/source" / folder / "ServantChooseActivity.java").read_text(encoding="utf-8")
        smali = (ROOT / "archived/decoded/smali_classes2" / folder /
                 "ServantChooseActivity.smali").read_text(encoding="utf-8")
        self.assertIn("this.mRecyclerView.setAdapter(this.dga);", method(donor, "void aca()"))
        self.assertIn("dismissDialog();", method(donor, "void onDestroy()"))
        self.assertNotRegex(smali, r"(?m)^\.method[^\n]+on(?:Pause|Stop)\(\)V")
        manifest = ElementTree.parse(ROOT / "archived/decoded/AndroidManifest.xml").getroot()
        ns = "{http://schemas.android.com/apk/res/android}"
        roster = next(item for item in manifest.findall("application/activity")
                      if item.get(ns + "name", "").endswith(".ServantChooseActivity"))
        self.assertEqual(roster.get(ns + "finishOnTaskLaunch"), "true")

    def test_donor_settings_list_preserves_hierarchy_and_layout_anchor(self):
        source = ROOT / "reference/source"
        for name in ("MyServantSettingActivity", "ServantNoticeSettingActivity"):
            activity = (source / "com/mimikko/servant/function/setting" / (name + ".java")).read_text()
            self.assertIn("if (bundle == null)", activity)
        layout = ElementTree.parse(ROOT / "archived/decoded/res/layout/ki.xml").getroot()
        android_id = "{http://schemas.android.com/apk/res/android}id"
        self.assertEqual(next(row for row in layout.iter() if row.tag.endswith("RecyclerView")).get(android_id), "@id/vk")
        fragment_manager = (source / "android/support/v4/app/FragmentManagerImpl.java").read_text()
        fragment = (source / "android/support/v4/app/Fragment.java").read_text()
        recycler = (source / "android/support/v7/widget/RecyclerView.java").read_text()
        manager = (source / "android/support/v7/widget/LinearLayoutManager.java").read_text()
        self.assertIn("fragment.mInnerView.saveHierarchyState(this.mStateArray)", fragment_manager)
        self.assertIn("this.mInnerView.restoreHierarchyState(this.mSavedViewState)", fragment)
        self.assertIn("this.mLayout.onSaveInstanceState()", recycler)
        self.assertIn("this.mLayout.onRestoreInstanceState(this.mPendingSavedState.mLayoutState)", recycler)
        self.assertIn("savedState.mAnchorPosition = getPosition(childClosestToStart)", manager)
        self.assertIn("savedState.mAnchorOffset = ", manager)
        self.assertIn("this.mPendingSavedState.mAnchorPosition", manager)
        self.assertIn("this.mPendingSavedState.mAnchorOffset", manager)

    def test_donor_m126_is_a_separate_assistant_settings_activity(self):
        a = "{http://schemas.android.com/apk/res/android}"
        manifest = ElementTree.parse(ROOT / "archived/decoded/AndroidManifest.xml").getroot()
        settings = ROOT / "reference/source/com/mimikko/servant/function/setting"
        m126 = manifest.find("./application/activity[@%s='com.mimikko.servant.function.setting.ServantNoticeSettingActivity']"
                             % (a + "name"))
        self.assertIsNotNone(m126)
        self.assertEqual(m126.get(a + "screenOrientation"), "portrait")
        self.assertNotEqual(m126.get(a + "noHistory"), "true")
        path = '"/servant/setting/random_notice"'
        self.assertIn("atr.XL().eA(" + path + ").cn(this.mContext)",
                      (settings / "MyServantSettingActivity.java").read_text(encoding="utf-8"))
        self.assertIn("@ff(path = " + path + ")",
                      (settings / "ServantNoticeSettingActivity.java").read_text(encoding="utf-8"))

    def test_random_notice_layout_preserves_master_and_original_categories(self):
        resources = ROOT / "app/src/main/res"
        path = resources / "layout/my_assistant_random_notices.xml"
        root = ElementTree.parse(path).getroot()
        android_id = "{http://schemas.android.com/apk/res/android}id"
        self.assertEqual(root.tag, "ScrollView")
        self.assertEqual(root.get(android_id), "@+id/my_assistant_reminder_body")
        self.assertEqual([v.get(android_id) for v in root.iter("Switch")], ["@+id/random_notice_" + x
                         for x in ("enabled", "identity", "official", "cute", "birthday", "daily")])
        labels = ElementTree.parse(resources / "values-zh-rCN/companion_random_notice.xml")
        self.assertEqual([v.text for v in labels.iter("string")][:7],
                         ["非定时提醒", "开启或者关闭助手非定时提醒语音", "身份提醒", "日常提醒(正式)",
                          "日常提醒(可爱)", "他人生日提醒", "不定时日常提醒"])

    def test_profile_and_data_subtrees_retain_original_order(self):
        res = ROOT / "app/src/main/res/layout"
        donor = ROOT / "archived/decoded/res/layout"
        android = "{http://schemas.android.com/apk/res/android}"
        screen = ElementTree.parse(res / "my_assistant.xml").getroot()
        ax = ElementTree.parse(donor / "ax.xml").getroot()
        h3 = ElementTree.parse(donor / "h3.xml").getroot()
        db = ElementTree.parse(donor / "db.xml").getroot()
        self.assertEqual(screen.tag, "LinearLayout", "M122 has no fixed toolbar above scroll content")
        self.assertEqual([v.tag for v in screen], ["FrameLayout", "ScrollView", "TextView"])
        toolbar, scroll, notice = screen
        self.assertEqual(toolbar.get(android + "minHeight"),
                         db.get(android + "minHeight").replace("?f", "?android:attr/actionBarSize"))
        self.assertEqual(toolbar[0].get(android + "id"), "@+id/my_assistant_screen_back")
        self.assertEqual(toolbar[0].get(android + "layout_gravity"), "start|center_vertical")
        self.assertEqual(toolbar[1].get(android + "text"), "@string/service_grid_mine")
        self.assertEqual(toolbar[1].get(android + "textSize"), "16sp")
        information, details = scroll.find("LinearLayout")
        self.assertEqual(information.get(android + "id"), "@+id/my_assistant_information")
        self.assertEqual(details.get(android + "id"), "@+id/my_assistant_data_group")
        self.assertEqual(notice.get(android + "text"), "@string/my_assistant_offline_notice")
        self.assertEqual(details.get(android + "layout_marginTop"),
                         ax[1].get(android + "layout_marginTop").replace(".0dip", "dp"))
        old_ids = [v.get(android + "id").split("/")[-1] for v in ax[1] if v.tag.endswith(".ListItem")]
        restored = {"ud": "role", "ue": "outfit", "uf": "color", "uk": "level",
                    "uj": "language", "ul": "salutation", "ui": "settings"}
        rows = details.findall("include")
        self.assertEqual([v.get(android + "id") for v in rows],
                         ["@+id/my_assistant_" + restored[i] for i in old_ids])
        self.assertEqual([v.get(android + "visibility") for v in rows], ["gone"] * 6 + ["visible"])
        self.assertTrue(all(v.get("layout") == "@layout/my_assistant_data_row" for v in rows))
        row = ElementTree.parse(res / "my_assistant_data_row.xml").getroot()
        self.assertEqual(row.get(android + "layout_height"), "wrap_content")
        self.assertEqual(row.get(android + "minHeight"), "48dp")
        self.assertEqual(row.get(android + "paddingEnd"), h3.get(android + "paddingEnd").replace(".0dip", "dp"))
        self.assertEqual([v.tag for v in row], ["TextView", "TextView", "ImageView"])
        self.assertEqual([v.get(android + "textSize") for v in row[:2]], ["14sp", "14sp"])
        self.assertEqual([v.get(android + "gravity") for v in row[:2]], ["start", "end"])
        self.assertEqual(row[1].get(android + "layout_marginEnd"), "11dp")
        self.assertEqual(row[2].get(android + "layout_width"), h3[-1].get(android + "layout_width").replace(
            ".0dip", "dp"))
        self.assertEqual([v.get(android + "progressDrawable") for v in information.iter("ProgressBar")],
                         ["@drawable/my_assistant_affection_bar", "@drawable/my_assistant_energy_bar"])
        self.assertEqual([v.get(android + "layout_height") for v in information.iter("ProgressBar")],
                         ["15dp", "15dp"])

    def test_offline_notice_stays_at_the_bottom_outside_the_profile_viewport(self):
        android = "{http://schemas.android.com/apk/res/android}"
        res = ROOT / "app/src/main/res"
        archive = ROOT / "archived/decoded/res"
        donor = ElementTree.parse(archive / "layout/ax.xml").getroot()
        original = next(v for v in donor if v.get(android + "id") == "@id/abu")
        self.assertEqual(original.get(android + "layout_alignParentBottom"), "true")
        self.assertEqual(original.get(android + "layout_width"), "fill_parent")
        self.assertEqual(original.get(android + "background"), "@drawable/q6")

        screen = ElementTree.parse(res / "layout/my_assistant.xml").getroot()
        notices = [v for v in screen.iter() if v.get(android + "text") == "@string/my_assistant_offline_notice"]
        self.assertEqual(len(notices), 1)
        notice, = notices
        self.assertIs(screen[-1], notice, "Scrolling the profile must not move its account notice")
        self.assertEqual(screen.get(android + "orientation"), "vertical")
        self.assertEqual(screen.get(android + "layout_height"), "match_parent")
        viewport = screen.find("ScrollView")
        self.assertEqual(viewport.get(android + "layout_height"), "0dp")
        self.assertEqual(viewport.get(android + "layout_weight"), "1")
        self.assertEqual(notice.get(android + "layout_width"), "match_parent")
        self.assertEqual(notice.get(android + "layout_height"), "wrap_content")
        self.assertEqual(notice.get(android + "padding"), "6dp")
        self.assertNotEqual(notice.get(android + "clickable"), "true")
        self.assertIsNone(notice.get(android + "maxLines"))
        self.assertIn("@+id/my_assistant_settings", [v.get(android + "id") for v in viewport.iter()])

        # Resolve both geometry and colors rather than accepting an arbitrary yellow background.
        self.assertEqual(notice.get(android + "background"), "@drawable/my_assistant_notice")
        old = ElementTree.parse(archive / "drawable/q6.xml").getroot()
        new = ElementTree.parse(res / "drawable/my_assistant_notice.xml").getroot()
        colors = {v.get("name"): v.text for v in ElementTree.parse(archive / "values/colors.xml").getroot()}
        self.assertEqual(new.find("corners").get(android + "radius"),
                         old.find("corners").get(android + "radius").replace(".0dip", "dp"))
        self.assertEqual(new.find("stroke").get(android + "width"),
                         old.find("stroke").get(android + "width").replace(".0px", "px"))
        for tag in ("solid", "stroke"):
            reference = old.find(tag).get(android + "color").split("/")[-1]
            self.assertEqual(new.find(tag).get(android + "color"), colors[reference])

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_native_flow_against_platform_signatures(self):
        actual = ASSISTANT / "MyAssistantRoute.java"
        workspace_entry = ASSISTANT / "MyAssistantWorkspaceEntry.java"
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
            home = (binding.parent / "HomeCompanion.java").read_text(encoding="utf-8")
            profile = home[home.index("    @Override public Profile currentProfile("):
                           home.index("    private boolean showClassicWardrobeChoices(")]
            methods = [method(home, "private boolean canPrepareClassic("),
                       method(home, "private boolean showCharacter("),
                       method(home, "public boolean hasClassicWardrobe(")]
            for signature in ("private boolean originalHomeOwner(",
                              "private ClassicReadiness.Snapshot admittedOriginalAttachment("):
                if signature in home:
                    methods.append(method(home, signature))
            home_peer = work / "HomeProfilePeer.java"
            template = ROOT / "tests/analysis/HomeProfilePeer.java.in"
            home_peer.write_text(template.read_text(encoding="utf-8").replace(
                "// EXACT_HOME_PROFILE", "\n".join(methods + [profile])), encoding="utf-8")
            files.append(home_peer)
            harness = work / "MyAssistantRouteProbe.java"
            harness.write_bytes(probe.read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"
            ]
            compiled = subprocess.run(
                compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                            "-d", work, actual, workspace_entry, binding, display, wardrobe,
                            binding.parent / "ClassicAppearance.java", harness] + random + files,
                capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(
                ["java", "-cp", work, "org.mimikko.launcher.assistant.MyAssistantRouteProbe"],
                capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertIn("29 Android-signature host assertions passed", result.stdout)
            self.assertIn("Assistant original-owner controls passed", result.stdout)
            self.assertIn("P9 ordinary passive profile: five same-row, other-axis and new-visit controls", result.stdout)
            self.assertIn("Assistant supported reminder controls passed", result.stdout)
            self.assertIn("Assistant M126 random-reminder controls passed", result.stdout)
            self.assertIn("Assistant Home settings ownership and position reset passed", result.stdout)
            self.assertIn("Assistant Switch checked transitions: 9/9", result.stdout)
            self.assertIn("M123 complete preference row controls passed", result.stdout)
            self.assertIn("M123 settings Switch live-window mutation passed 3/3", result.stdout)
            self.assertIn("Assistant profile and offline exchange lifecycle passed", result.stdout)
            self.assertIn("Assistant child callback order controls passed", result.stdout)
            self.assertIn("Assistant desktop-hidden committed profile controls passed", result.stdout)
            self.assertIn("Assistant M122 toolbar and return controls passed", result.stdout)
            self.assertIn("Assistant M123 and M126 inflation contexts passed", result.stdout)
            self.assertIn("Assistant M128 read-only profile and settings return passed", result.stdout)
            self.assertIn("Assistant M128 Current assistant entry passed", result.stdout)
            self.assertIn("M128 passive M124 roster cover return passed", result.stdout)
            self.assertIn("Assistant M122 Settings row preserves the covered outfit owner", result.stdout)
            self.assertIn("Assistant M128 exact voice row passed", result.stdout)
            self.assertIn("Assistant M128 Outfit entry passed", result.stdout)
            self.assertIn("Assistant M128 quiet successful outfit profile return passed", result.stdout)
            self.assertIn("Assistant M128 failed outfit profile return passed", result.stdout)
            self.assertIn("Assistant M128 Color entry passed", result.stdout)
            self.assertIn("Assistant M128 committed color return: 7 native route controls passed", result.stdout)
            self.assertIn("Assistant M128 failed voice return: 24 native route controls passed", result.stdout)
            self.assertIn("Assistant M128 voice return: 10 native route controls passed", result.stdout)
            self.assertIn("Assistant Home committed color return: 5 native route controls passed", result.stdout)
            self.assertIn("Assistant Home quiet outfit return: 5 native route controls passed", result.stdout)
            self.assertIn("Assistant Home failed outfit return: 5 native route controls passed", result.stdout)
            self.assertIn("Assistant Home failed voice return: 15 native route controls passed", result.stdout)
            self.assertEqual(result.stdout.count("M122_OUTFIT_WORKSPACE "), 12)
            for mode in ("same", "repeat-cover"):
                self.assertIn(f"M122_OUTFIT_WORKSPACE {mode} retained=true writes=0", result.stdout)
            for mode in ("cancel", "pending", "other-row", "other-surface", "manual", "recreation", "lost-frame", "changed-binding", "settings", "detach"):
                self.assertIn(f"M122_OUTFIT_WORKSPACE {mode} retained=false writes=0", result.stdout)
            self.assertEqual(result.stdout.count("M122_VOICE_WORKSPACE "), 39)
            for axis in ("LANGUAGE", "LEVEL", "SALUTATION"):
                for mode in ("same", "repeat-cover"):
                    self.assertIn(f"M122_VOICE_WORKSPACE {axis} {mode} retained=true writes=0", result.stdout)
                for cover in range(2):
                    self.assertIn(f"M122_VOICE_REPEAT {axis} cover={cover} destination=VOICE_DRAFT", result.stdout)
                    self.assertIn(f"M122_VOICE_REPEAT {axis} cover={cover} destination=PROFILE", result.stdout)
                for mode in ("cancel", "pending", "other-axis", "other-surface", "manual",
                             "recreation", "settings", "repeat-scope-lost", "lost-frame", "changed-binding", "detach"):
                    self.assertIn(f"M122_VOICE_WORKSPACE {axis} {mode} retained=false writes=0",
                                  result.stdout)
            self.assertIn("Home M124 role picker: five native profile/return owner paths", result.stdout)
            self.assertIn("M128 failed M124 roster: six native profile/return owner paths", result.stdout)
            self.assertIn("Home failed M124 roster: six native profile/return owner paths", result.stdout)
            self.assertIn("Assistant Home failed color return: 5 native route controls passed", result.stdout)
            self.assertIn("Assistant M128 background return: 16 assertions passed", result.stdout)
            self.assertIn("Assistant M128 Exchange rules return:", result.stdout)
            self.assertIn("Assistant M128 nested M126 return:", result.stdout)
            self.assertIn("Assistant M128 exact reset after cover: 30 assertions passed", result.stdout)
            self.assertIn("Assistant M128 Settings viewport controls passed", result.stdout)
            self.assertIn("M128 configuration reading position:", result.stdout)


if __name__ == "__main__":
    unittest.main()
