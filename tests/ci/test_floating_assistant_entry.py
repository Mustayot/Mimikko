"""Verify the maintained M266 entry and isolation of its optional historical artwork."""
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
JAVA = APP / "java"
A = "{http://schemas.android.com/apk/res/android}"
PAGE = "org.mimikko.launcher.proxy.ServantProxyActivity"
PAGE_JAVA = JAVA / "org/mimikko/launcher/proxy/ServantProxyActivity.java"


DOUBLES = {
    "Activity.java": """package android.app;
        import android.content.Intent;
        import android.os.Bundle;
        import android.view.View;
        import java.util.HashMap;
        public class Activity {
            private final HashMap<Integer,View> views = new HashMap<>();
            public Intent launched;
            public boolean finishing, destroyed;
            public int layout, enter, leave, transitionCount;
            public final android.view.Window window = new android.view.Window();
            public boolean missingWindow;
            public android.view.Window getWindow() { return missingWindow ? null : window; }
            public static final int OVERRIDE_TRANSITION_OPEN=0, OVERRIDE_TRANSITION_CLOSE=1;
            public static int openedEnter, openedLeave, closedEnter, closedLeave;
            private Intent intent = new Intent(this, Object.class);
            public Intent getIntent() { return intent; }
            public void setIntent(Intent input) { intent=input; }
            public boolean changing;
            public int taskId = 7;
            public Object previousNonConfiguration;
            public boolean isChangingConfigurations() { return changing; }
            public int getTaskId() { return taskId; }
            public Object getLastNonConfigurationInstance() { return previousNonConfiguration; }
            public Object onRetainNonConfigurationInstance() { return null; }
            public void overrideActivityTransition(int type,int in,int out) {
                if (type==OVERRIDE_TRANSITION_OPEN) { openedEnter=in; openedLeave=out; }
                else { closedEnter=in; closedLeave=out; }
                transitionCount++;
            }
            public void overridePendingTransition(int in,int out) { enter=in; leave=out; transitionCount++; }
            protected void onCreate(Bundle state) {}
            protected void onStart() {}
            protected void onResume() {}
            protected void onPause() {}
            protected void onStop() {}
            protected void onDestroy() { destroyed = true; }
            private boolean windowFocused;
            public boolean hasWindowFocus() { return windowFocused; }
            public void onWindowFocusChanged(boolean focused) { windowFocused = focused; }
            public void setContentView(int resource) { layout = resource; window.installedContent = true; }
            @SuppressWarnings("unchecked")
            public <T extends View> T findViewById(int resource) {
                return (T) views.computeIfAbsent(resource, k -> {
                    if (k == com.android.launcher3.R.id.floating_assistant_character)
                        return new android.widget.FrameLayout();
                    View view = new View();
                    if (k == com.android.launcher3.R.id.floating_assistant_tabs)
                        view.getLayoutParams().bottomMargin = 24;
                    return view;
                });
            }
            public void startActivity(Intent intent) { launched = intent; }
            public String getString(int resource) { return Integer.toString(resource); }
            public boolean isDestroyed() { return destroyed; }
            public boolean isFinishing() { return finishing; }
            public void finish() { finishing = true; }
        }""",
    "ActivityNotFoundException.java": """package android.content;
        public class ActivityNotFoundException extends RuntimeException { }""",
    "Intent.java": """package android.content;
        public class Intent {
            public final Class<?> target;
            private final java.util.Map<String,String> extras = new java.util.HashMap<>();
            public Intent putExtra(String key,String value) { extras.put(key,value); return this; }
            public String getStringExtra(String key) { return extras.get(key); }
            public Intent(android.app.Activity activity, Class<?> target) { this.target = target; }
        }""",
    "ColorStateList.java": """package android.content.res;
        public class ColorStateList {
            public final int[] colors;
            public ColorStateList(int[][] states, int[] colors) { this.colors = colors; }
        }""",
    "FrameLayout.java": """package android.widget;
        public class FrameLayout extends android.view.View {
            public static class LayoutParams {
                public int leftMargin, topMargin, rightMargin, bottomMargin;
                public void setMargins(int left, int top, int right, int bottom) {
                    leftMargin = left; topMargin = top; rightMargin = right; bottomMargin = bottom;
                }
            }
        }""",
    "Color.java": "package android.graphics; public class Color { public static final int TRANSPARENT=0; }",
    "Insets.java": """package android.graphics;
        public final class Insets {
            public final int left, top, right, bottom;
            public Insets(int l, int t, int r, int b) { left=l; top=t; right=r; bottom=b; }
        }""",
    "DisplayCutout.java": """package android.view;
        public final class DisplayCutout {
            private final android.graphics.Insets safe;
            public DisplayCutout(android.graphics.Insets safe) { this.safe=safe; }
            public int getSafeInsetLeft() { return safe.left; }
            public int getSafeInsetTop() { return safe.top; }
            public int getSafeInsetRight() { return safe.right; }
            public int getSafeInsetBottom() { return safe.bottom; }
        }""",
    "WindowInsets.java": """package android.view;
        import android.graphics.Insets;
        import android.os.Build;
        public final class WindowInsets {
            private final Insets stable, shown, gestures, cutout;
            public WindowInsets(Insets bars, Insets gestures, Insets cutout) {
                this(bars, bars, gestures, cutout);
            }
            public WindowInsets(Insets stable, Insets shown, Insets gestures, Insets cutout) {
                this.stable=stable; this.shown=shown; this.gestures=gestures; this.cutout=cutout;
            }
            public static class Type {
                public static int systemBars() { return 1; }
                public static int displayCutout() { return 2; }
                public static int mandatorySystemGestures() { return 4; }
            }
            public Insets getInsetsIgnoringVisibility(int types) {
                if (Build.VERSION.SDK_INT < 30 || types != 7) throw new AssertionError("wrong insets types/API");
                return new Insets(Math.max(stable.left, Math.max(gestures.left, cutout.left)),
                        Math.max(stable.top, Math.max(gestures.top, cutout.top)),
                        Math.max(stable.right, Math.max(gestures.right, cutout.right)),
                        Math.max(stable.bottom, Math.max(gestures.bottom, cutout.bottom)));
            }
            public DisplayCutout getDisplayCutout() {
                if (Build.VERSION.SDK_INT < 28) throw new AssertionError("no cutout API");
                return new DisplayCutout(cutout);
            }
            public Insets getMandatorySystemGestureInsets() {
                if (Build.VERSION.SDK_INT < 29) throw new AssertionError("no gesture insets API");
                return gestures;
            }
            private Insets legacy(Insets channel) {
                if (Build.VERSION.SDK_INT >= 30) throw new AssertionError("used legacy insets on modern Android");
                return channel;
            }
            public int getStableInsetLeft() { return legacy(stable).left; }
            public int getStableInsetTop() { return legacy(stable).top; }
            public int getStableInsetRight() { return legacy(stable).right; }
            public int getStableInsetBottom() { return legacy(stable).bottom; }
            public int getSystemWindowInsetLeft() { return legacy(shown).left; }
            public int getSystemWindowInsetTop() { return legacy(shown).top; }
            public int getSystemWindowInsetRight() { return legacy(shown).right; }
            public int getSystemWindowInsetBottom() { return legacy(shown).bottom; }
        }""",
    "Build.java": """package android.os; public class Build {
        public static class VERSION { public static int SDK_INT = 35; }
    }""",
    "ClassicForeground.java": """package org.mimikko.launcher.companion;
        public class ClassicForeground {
            public static int started, resumed, stopped, paused, destroyed, focused;
            public static final String SAMPLE = "fixture-offer";
            public static String captured;
            public static final Object PROFILE = new Object();
            public static Object nextProfile = PROFILE;
            private final Object profile = nextProfile;
            public static String readingRole = "role-a";
            private final String role;
            public static boolean readingRoleOverridden;
            public static String readingRoleOverride;
            public String configurationReadingRole() {
                return readingRoleOverridden ? readingRoleOverride : role;
            }
            public Object profileEntry() { return profile; }
            public static final java.util.function.BooleanSupplier RESET = () -> true;
            public static boolean frameProved = true, frameUnavailable;
            public static Runnable rosterReady;
            public boolean awaitRosterWindow(Runnable ready) {
                if (frameProved || frameUnavailable) return false;
                rosterReady = ready;
                return true;
            }
            public java.util.function.BooleanSupplier positionResetAction() { return frameProved ? RESET : null; }
            public static String offer(android.app.Activity owner) { return SAMPLE; }
            public static void revoke(String value) {}
            public static Object retainedGrant, launchGrant;
            public Object retainForConfiguration() { return retainedGrant; }
            public ClassicForeground(android.app.Activity activity, android.widget.FrameLayout view,
                    android.view.View hint, String token, Object retained) {
                captured = token;
                role = token == null ? null : readingRole;
                launchGrant = retained;
            }
            public void start() { started++; }
            public void resume() { resumed++; }
            public void focus(boolean yes) { focused++; }
            public void pause() { paused++; rosterReady = null; }
            public void stop() { stopped++; }
            public void destroy() { destroyed++; }
        }""",
    "Bundle.java": """package android.os; public class Bundle { }""",
    "android/R.java": """package android; public final class R {
        public static class attr { public static final int state_pressed = 1; }
        public static class color { public static final int transparent = 0x0106000d; }
    }""",
    "WindowManager.java": """package android.view;
        public interface WindowManager {
            class LayoutParams {
                public static final int FLAG_SHOW_WALLPAPER = 0x00100000;
                public static final int FLAG_TRANSLUCENT_STATUS = 0x04000000;
                public static final int FLAG_TRANSLUCENT_NAVIGATION = 0x08000000;
                public static final int FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS = 0x80000000;
                public int flags = 0x00800000;
                public static boolean acceptsTouchOptOut = true;
                private boolean wallpaperTouch = true;
                public int copyFrom(LayoutParams current) {
                    flags = current.flags;
                    wallpaperTouch = current.wallpaperTouch;
                    return 0;
                }
                public void setWallpaperTouchEventsEnabled(boolean enable) {
                    if (android.os.Build.VERSION.SDK_INT < 34) throw new AssertionError("old API");
                    if (acceptsTouchOptOut) wallpaperTouch = enable;
                }
                public boolean areWallpaperTouchEventsEnabled() { return wallpaperTouch; }
            }
        }""",
    "Window.java": """package android.view;
        public class Window {
            private WindowManager.LayoutParams params = new WindowManager.LayoutParams();
            public boolean installedContent;
            public boolean decorFits = true;
            private final View decor = new View();
            public int statusColor = -1, navColor = -1;
            public int background, updates;
            public View getDecorView() { return decor; }
            public void setDecorFitsSystemWindows(boolean fit) {
                if (android.os.Build.VERSION.SDK_INT < 30 || installedContent)
                    throw new AssertionError("invalid edge layout call");
                decorFits = fit;
            }
            public void setStatusBarColor(int color) { statusColor = color; }
            public void setNavigationBarColor(int color) { navColor = color; }
            public void addFlags(int flags) { params.flags |= flags; }
            public void clearFlags(int flags) { params.flags &= ~flags; }
            public WindowManager.LayoutParams getAttributes() { return params; }
            public void setAttributes(WindowManager.LayoutParams input) {
                if (installedContent || input.areWallpaperTouchEventsEnabled())
                    throw new AssertionError("unsafe wallpaper/input publication");
                params = input;
                updates++;
            }
            public void setBackgroundDrawableResource(int resource) {
                if (installedContent || updates != 1) throw new AssertionError("unsafe transparent decor");
                background = resource;
            }
        }""",
    "View.java": """package android.view;
        import android.content.res.ColorStateList;
        import android.widget.FrameLayout;
        public class View {
            public interface Click { void click(View source); }
            public boolean attached = true, shown = true, focus = true, enabled = true;
            public int normal, pressed, background;
            public static final int SYSTEM_UI_FLAG_LAYOUT_STABLE = 0x100;
            public static final int SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION = 0x200;
            public static final int SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN = 0x400;
            private int systemUi = 0x2000;
            public int layoutWrites, insetRequests;
            private FrameLayout.LayoutParams layout = new FrameLayout.LayoutParams();
            public interface OnApplyWindowInsetsListener { WindowInsets apply(View view, WindowInsets insets); }
            private OnApplyWindowInsetsListener whenInsets;
            public void setOnApplyWindowInsetsListener(OnApplyWindowInsetsListener listener) { whenInsets=listener; }
            public void requestApplyInsets() { insetRequests++; }
            public WindowInsets dispatchInsets(WindowInsets insets) {
                return whenInsets == null ? null : whenInsets.apply(this, insets);
            }
            public FrameLayout.LayoutParams getLayoutParams() { return layout; }
            public void setLayoutParams(FrameLayout.LayoutParams next) { layout=next; layoutWrites++; }
            public int getSystemUiVisibility() { return systemUi; }
            public void setSystemUiVisibility(int visibility) { systemUi = visibility; }
            public void setBackgroundResource(int resource) { background = resource; }
            public CharSequence description;
            private Click click;
            public boolean isAttachedToWindow() {return attached;}
            public boolean isShown() {return shown;}
            public boolean hasWindowFocus() {return focus;}
            public void setEnabled(boolean enabled) {this.enabled = enabled;}
            public void setContentDescription(CharSequence text) {description = text;}
            public void setBackgroundTintList(ColorStateList tint) {
                pressed = tint.colors[0]; normal = tint.colors[1];
            }
            public void setOnClickListener(Click click) {this.click = click;}
            public void dispatch() {if (click != null) click.click(this);}
        }""",
    "Toast.java": """package android.widget;
        public class Toast {
            public static int count;
            public static final int LENGTH_SHORT=1;
            public static Toast makeText(android.app.Activity owner, int message, int duration) {
                return new Toast();
            }
            public void show() { count++; }
        }""",
    "MyAssistantWorkspaceEntry.java": """package org.mimikko.launcher.assistant;
        public final class MyAssistantWorkspaceEntry {
            public enum ReturnPage { PROFILE, SETTINGS, REMINDERS, ROSTER, VOICE_DRAFT, OUTFIT_DRAFT }
            public static int opened, disposed, reopened, effectiveDisposals;
            public static ReturnPage active, restored;
            public static boolean canOpen = true;
            public static int settingsOffset, reminderOffset, restoredSettingsOffset, restoredReminderOffset;
            public static final class ReadingPosition {
                final int settings, reminders;
                ReadingPosition(int settings, int reminders) {
                    this.settings=settings; this.reminders=reminders;
                }
            }
            private ReadingPosition savedReading;
            private android.view.View readingSurface;
            public ReadingPosition configurationReadingPosition(ReturnPage page) {
                if (page == ReturnPage.SETTINGS || page == ReturnPage.REMINDERS) return savedReading;
                return null;
            }
            public void restoreConfigurationReadingPosition(android.view.View view, ReturnPage page, ReadingPosition value) {
                if (page == ReturnPage.SETTINGS || page == ReturnPage.REMINDERS) {
                    savedReading=value; readingSurface=view;
                }
            }
            public static android.view.View source;
            public static Object profile;
            public static java.util.function.BooleanSupplier reset;
            public MyAssistantWorkspaceEntry(android.app.Activity owner) {}
            public boolean openForeground(android.view.View view, Object entry, java.util.function.BooleanSupplier action) {
                opened++; source = view; profile = entry; reset = action;
                active = canOpen ? ReturnPage.PROFILE : null;
                return canOpen;
            }
            public boolean reopenForeground(android.view.View view, Object entry, java.util.function.BooleanSupplier action, ReturnPage saved) {
                reopened++;
                source = view; profile = entry; reset = action; restored = saved;
                restoredSettingsOffset = savedReading != null && readingSurface == view ? savedReading.settings : 0;
                restoredReminderOffset = savedReading != null && readingSurface == view ? savedReading.reminders : 0;
                savedReading = null; readingSurface = null;
                active = canOpen ? saved : null;
                return canOpen;
            }
            public ReturnPage pauseForReturn() {
                ReturnPage saved = active;
                dispose();
                if (saved == ReturnPage.SETTINGS || saved == ReturnPage.REMINDERS) {
                    savedReading = new ReadingPosition(settingsOffset, saved == ReturnPage.REMINDERS ? reminderOffset : 0);
                }
                settingsOffset = reminderOffset = 0;
                return saved;
            }
            public void dispose() {
                disposed++;
                if (active != null) effectiveDisposals++;
                active = null;
                savedReading = null; readingSurface = null;
            }
        }""",
    "BangumiCenterActivity.java": """package org.mimikko.launcher.bangumi;
        public final class BangumiCenterActivity { }""",
    "PlannerActivity.java": """package org.mimikko.launcher.planner;
        public final class PlannerActivity {
            public static int opened;
            public static boolean available = true;
            public static void openRoster(android.app.Activity owner) {
                if (!available) throw new android.content.ActivityNotFoundException();
                opened++;
            }
        }""",
}


class FloatingAssistantEntryTest(unittest.TestCase):
    def test_donor_action_order_is_local_and_scrollable(self):
        scene = ElementTree.parse(APP / "res/layout/floating_assistant_page.xml").getroot()
        scroller = next(view for view in scene
                        if view.get(A + "id") == "@+id/floating_assistant_tabs")
        self.assertEqual(scroller.attrib[A + "layout_gravity"], "bottom|end")
        self.assertEqual(scroller.attrib[A + "layout_marginBottom"], "24dp")
        actual = [button.attrib[A + "id"].split("/")[-1] for button in scroller.findall("./LinearLayout/Button")]
        self.assertEqual(actual, ["floating_assistant_" + label
                                  for label in ("mine", "bangumi", "schedule", "exit")])
        style = ElementTree.parse(APP / "res/values/floating_assistant_page.xml").getroot()
        items = {entry.attrib["name"]: entry.text for entry in style.findall("./style/item")}
        self.assertEqual(items["android:textSize"], "11sp")
        self.assertEqual(items["android:minWidth"], "48dp")
        self.assertEqual(items["android:minHeight"], "48dp")

    def test_original_tab_art_is_pinned_only_in_the_private_classic_set(self):
        donor = ROOT / "archived/decoded/res"
        tab_ids = ("mine", "bangumi", "schedule", "exit")
        original = ElementTree.parse(donor / "layout/bl.xml").find("LinearLayout")
        inputs = [button.get("{http://schemas.android.com/apk/res-auto}g1").split("/")[-1]
                  for button in original]
        self.assertEqual(inputs, ["la", "l8", "l_", "l9"])
        tabs = ElementTree.parse(APP / "res/layout/floating_assistant_page.xml").findall(".//Button")
        self.assertEqual(
            [button.get(A + "drawableTop") for button in tabs],
            ["@drawable/floating_assistant_" + tab + "_mark" for tab in tab_ids],
            "the live Assistant page does not select the original tab marks in private Classic")
        styles = ElementTree.parse(donor / "values/styles.xml")
        original_back = styles.find("./style[@name='hu']/item[@name='android:background']").text
        self.assertEqual(original_back, "@drawable/bt")
        self.assertEqual(ElementTree.parse(donor / "drawable/bt.xml").find("item").get(A + "drawable"),
                         "@drawable/bs")

        gradle = (ROOT / "app/local-classic.gradle").read_text()
        staged = re.search(r"def assistantTabs = \[\n(.*?)^\]", gradle, re.M | re.S)
        self.assertIsNotNone(staged)
        entries = {name: (asset, digest) for name, asset, digest in
                   re.findall(r"^\s*(floating_assistant_\w+): \['(\w+)', '([0-9a-f]{64})'\],$", staged[1], re.M)}
        expected = {"floating_assistant_" + tab + "_mark": asset for tab, asset in zip(tab_ids, inputs)}
        expected["floating_assistant_tab"] = "bs"
        self.assertEqual({k: v[0] for k, v in entries.items()}, expected)
        for key, (asset, digest) in entries.items():
            source = donor / "drawable" / (asset + ".xml")
            self.assertEqual(hashlib.sha256(source.read_bytes()).hexdigest(), digest)
            vector = ElementTree.parse(source).getroot()
            self.assertEqual(vector.tag, "vector")
            size = "48.0dip" if key == "floating_assistant_tab" else "28.0dip"
            self.assertEqual((vector.get(A + "width"), vector.get(A + "height")), (size, size))
        settings = ElementTree.parse(APP / "res/values/floating_assistant_page.xml")
        self.assertEqual({row.get("name"): row.text for row in settings.findall("./item[@type='drawable']")},
                         {"floating_assistant_" + tab + "_mark": "@android:drawable/ic_menu_" + fallback
                          for tab, fallback in zip(tab_ids, ("myplaces", "slideshow", "agenda", "close_clear_cancel"))})
        self.assertIn("android.sourceSets.debug.res.srcDir(res)", gradle)
        self.assertNotIn("sourceSets.main", gradle)
        self.assertNotIn("sourceSets.release", gradle)

    def test_donor_wallpaper_and_no_content_acquisition(self):
        donor_manifest = ElementTree.parse(ROOT / "archived/decoded/AndroidManifest.xml").getroot()
        donor_page = next(node for node in donor_manifest.findall("./application/activity")
                          if node.attrib[A + "name"].endswith(".ServantPageActivity"))
        donor_styles = ElementTree.parse(ROOT / "archived/decoded/res/values/styles.xml").getroot()
        donor_theme = donor_styles.find(f"./style[@name='{donor_page.attrib[A + 'theme'].split('/')[-1]}']")
        self.assertEqual(donor_theme.find("./item[@name='android:windowShowWallpaper']").text, "true")
        self.assertEqual(donor_theme.find("./item[@name='android:windowBackground']").text,
                         "@android:color/transparent")
        manifest = APP / "AndroidManifest.xml"
        self.assert_single_same_task_page(manifest)
        self.assertEqual(self.page_manifest(manifest)[0].attrib[A + "theme"],
                         "@android:style/Theme.Material.Light.NoActionBar")
        source = PAGE_JAVA.read_text()
        for path in ("WallpaperManager", "getWallpaperFile", "Bitmap", "ContentResolver",
                     "FLAG_NOT_TOUCHABLE", "FLAG_NOT_FOCUSABLE", "FLAG_NOT_TOUCH_MODAL"):
            self.assertNotIn(path, source)

    def test_donor_foreground_surface_and_transition_pairs(self):
        scene = ElementTree.parse(APP / "res/layout/floating_assistant_page.xml").getroot()
        self.assertEqual(scene[0].attrib[A + "id"], "@+id/floating_assistant_character")
        self.assertEqual(scene[1].attrib[A + "id"], "@+id/floating_assistant_unavailable")
        for name, entering, z, curve, detach in (
            ("open_enter", True, "top", "decelerate_cubic", True),
            ("open_exit", False, "normal", None, False),
            ("close_enter", True, "normal", None, True),
            ("close_exit", False, "top", "accelerate_cubic", True),
        ):
            root = ElementTree.parse(APP / "res" / "anim" / ("servant_page_" + name + ".xml")).getroot()
            alpha = root.find("alpha").attrib
            self.assertEqual(root.get(A + "zAdjustment"), z)
            self.assertEqual(root.get(A + "detachWallpaper") == "true", detach)
            self.assertEqual(alpha.get(A + "interpolator"), "@android:interpolator/" + curve if curve else None)
            self.assertEqual((alpha[A + "duration"], alpha[A + "fromAlpha"], alpha[A + "toAlpha"]),
                             ("280", str(int(not entering)), str(int(entering))))

    def test_role_stage_has_its_full_donor_viewport(self):
        donor = ROOT / "archived/decoded/res/layout/bl.xml"
        original = ElementTree.parse(donor).getroot()
        self.assertEqual(original[0].get(A + "layout_height"), "fill_parent")
        self.assertEqual(original[0].get(A + "layout_width"), "fill_parent")
        page = (ROOT / "reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java").read_text()
        self.assertIn("bhm.ac(this);\n        bhm.ad(this);", page)
        chrome = (ROOT / "archived/decoded/smali_classes3/def/bhm.smali").read_text()
        status = chrome.split(" ac(Landroid/app/Activity;)V", 1)[1].split(".end method", 1)[0]
        nav = chrome.split(" e(Landroid/view/Window;)V", 1)[1].split(".end method", 1)[0]
        self.assertIn("->setStatusBarColor(I)V", status)
        self.assertIn("or-int/lit16 v0, v0, 0x400", status)
        self.assertIn("->setNavigationBarColor(I)V", nav)
        self.assertIn("or-int/lit16 v0, v0, 0x200", nav)
        ui = ElementTree.parse(APP / "res/layout/floating_assistant_page.xml").getroot()
        self.assertNotEqual(ui.get(A + "fitsSystemWindows"), "true",
                            "system-bar padding removed part of the model and hit-test viewport")
        for dimension in ("layout_width", "layout_height"):
            self.assertEqual(ui[0].get(A + dimension), "match_parent")

    def test_my_assistant_button_forwards_the_admitted_profile_without_a_selector(self):
        donor = ROOT / "reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java"
        self.assertIn('eA("/servant/my").cn(this)', donor.read_text())
        self.assertIn("assistant.openForeground(surface, foreground.profileEntry(), foreground.positionResetAction())", PAGE_JAVA.read_text())

    def test_m128_my_assistant_carries_its_exact_position_reset(self):
        manager = ROOT / "reference/source/def/ServantManager.java"
        self.assertIn("bkx.this.ayo()", manager.read_text())
        self.assertIn("foreground.positionResetAction()", PAGE_JAVA.read_text())

    def test_enabled_bangumi_label_contrast_over_both_donor_fills(self):
        scene = ElementTree.parse(APP / "res/layout/floating_assistant_page.xml")
        buttons = scene.findall(".//Button")
        ink = {b.get(A+"id"): b.get(A+"textColor") for b in buttons if b.get(A+"textColor")}
        self.assertEqual(ink, {"@+id/floating_assistant_bangumi": "#333333"})
        # Flat text color is not replaced on focus or disability. The background tint has
        # only pressed and default states; the enabled action does not fake a disabled state.
        code = PAGE_JAVA.read_text()
        tint = int(re.search(r"action\(R\.id\.floating_assistant_bangumi, 0x([0-9a-f]+),", code)[1], 16)
        self.assertIn("new int[][]{{android.R.attr.state_pressed}, new int[0]}", code)
        self.assertIn("new int[]{tint - 0x141e00, tint}", code)

        def luminance(rgb):
            def linear(value):
                s = value / 255
                return s / 12.92 if s <= 0.04045 else ((s + .055) / 1.055) ** 2.4
            return sum(weight * linear((rgb >> shift) & 255) for weight, shift in
                       ((.2126, 16), (.7152, 8), (.0722, 0)))

        foreground = luminance(int(next(iter(ink.values()))[1:], 16))
        for bg in (tint, tint - 0x141e00):
            self.assertGreaterEqual((luminance(bg) + .05) / (foreground + .05), 4.5)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_live_routes_reject_stale_and_repeated_events(self):
        java = shutil.which("java")
        activity = PAGE_JAVA.read_text(encoding="utf-8")
        resources = {}
        for category, name in re.findall(r"(?<!android\.)R\.(\w+)\.(\w+)", activity):
            resources.setdefault(category, set()).add(name)
        r = "package com.android.launcher3; public final class R {"
        index = 0
        for category, names in sorted(resources.items()):
            r += f"public static final class {category} {{"
            for name in sorted(names):
                index += 1
                r += f"public static final int {name} = {index};"
            r += "}"
        r += "}"
        probe = ROOT / "tests/analysis/FloatingAssistantPageProbe.java.in"
        sources = DOUBLES | {
            "com/android/launcher3/R.java": r, "ServantProxyActivity.java": activity,
            "FloatingAssistantPageProbe.java": probe.read_text(encoding="utf-8"),
        }
        with tempfile.TemporaryDirectory(prefix="m266-page-") as directory:
            classes = Path(directory) / "classes"
            classes.mkdir()
            for file, code in sources.items():
                work = Path(directory) / file
                work.parent.mkdir(parents=True, exist_ok=True)
                work.write_text(code, encoding="utf-8")
            compiled = subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main",
                                       "-source", "8", "-target", "8", "-Xlint:-options", "-proc:none", "-encoding", "UTF-8",
                                       "-d", str(classes), *sources],
                                      cwd=directory, capture_output=True, timeout=30)
            self.assertEqual(compiled.returncode, 0, compiled.stderr.decode())
            manifest = os.environ.get("MIMIKKO_M266_MERGED_MANIFEST")
            activities = self.page_manifest(Path(manifest) if manifest else APP / "AndroidManifest.xml")
            mode = activities[0].attrib.get(A + "launchMode", "standard")
            result = subprocess.run([java, "-cp", ".", "org.mimikko.launcher.proxy.FloatingAssistantPageProbe",
                                     mode], cwd=classes, capture_output=True, timeout=15)
            self.assertEqual(result.returncode, 0, result.stdout.decode() + result.stderr.decode())
            self.assertIn("page, lifecycle, return and offline controls passed", result.stdout.decode())
            self.assertIn("M128 same-task configuration return controls passed", result.stdout.decode())
            self.assertIn("M123/M126 configuration reading scope controls passed", result.stdout.decode())
            self.assertIn("M123/M126 interrupted configuration reading scopes passed", result.stdout.decode())
            self.assertIn("M128 same-Activity passive roster return passed", result.stdout.decode())
            self.assertIn("M128 same-Activity passive voice route passed", result.stdout.decode())
            self.assertIn("M128 same-Activity passive outfit route passed", result.stdout.decode())
            for api in (27, 28, 29, 30, 33, 34, 35):
                self.assertIn(f"M128_VIEWPORT API{api} full=true status=0 navigation=0",
                              result.stdout.decode())
            for api in (27, 28, 29):
                self.assertIn(f"M128_VISIBLE_INSETS API{api} margins=13/22/36/48",
                              result.stdout.decode())

    @staticmethod
    def page_manifest(path):
        manifest = ElementTree.parse(path).getroot()
        return [activity for activity in manifest.findall("./application/activity")
                if activity.attrib.get(A + "name") == PAGE]

    def assert_single_same_task_page(self, path):
        activities = self.page_manifest(path)
        self.assertEqual(len(activities), 1, str(path))
        attrs = activities[0].attrib
        self.assertEqual(attrs.get(A + "launchMode"), "singleTop",
                         "repeat Home callbacks must not stack a second top Assistant")
        self.assertEqual(attrs.get(A + "exported"), "false")
        for attribute in ("taskAffinity", "process", "documentLaunchMode", "noHistory", "clearTaskOnLaunch"):
            self.assertNotIn(A + attribute, attrs, str(path))
        self.assertIsNone(activities[0].find("intent-filter"))

    def test_dedicated_page_requests_the_original_portrait_orientation(self):
        original = ElementTree.parse(ROOT / "archived/decoded/AndroidManifest.xml").getroot()
        donor = next(activity for activity in original.findall("./application/activity")
                     if activity.attrib.get(A + "name") ==
                     "com.mimikko.servant.function.servant.ServantPageActivity")
        self.assertEqual(donor.attrib.get(A + "screenOrientation"), "portrait")
        paths = [APP / "AndroidManifest.xml"]
        if merged := os.environ.get("MIMIKKO_M266_MERGED_MANIFEST"):
            paths.append(Path(merged))
        for path in paths:
            with self.subTest(manifest=str(path)):
                self.assert_single_same_task_page(path)
                attrs = self.page_manifest(path)[0].attrib
                self.assertEqual(attrs.get(A + "screenOrientation"), "portrait")
                for attribute in ("permission", "configChanges", "finishOnTaskLaunch"):
                    self.assertNotIn(A + attribute, attrs, str(path))

    def test_page_is_single_top_in_the_same_task(self):
        self.assert_single_same_task_page(APP / "AndroidManifest.xml")
        merged = os.environ.get("MIMIKKO_M266_MERGED_MANIFEST")
        if merged:
            self.assert_single_same_task_page(Path(merged))
        source = PAGE_JAVA.read_text(encoding="utf-8")
        self.assertIn("home.startActivity(new Intent(home, ServantProxyActivity.class).putExtra(FOREGROUND, offer));", source)
        self.assertNotIn("onNewIntent", source, "repeat dispatch must not reset the visible page")

    def test_ordinary_entry_and_opt_in_keep_distinct_destinations(self):
        manifest = ElementTree.parse(APP / "AndroidManifest.xml").getroot()
        activities = [activity for activity in manifest.findall("./application/activity")
                      if activity.attrib.get(A + "name") == PAGE]
        self.assertEqual(len(activities), 1, "ordinary install must include the original Assistant page")
        self.assertEqual(activities[0].attrib[A + "exported"], "false")
        self.assertIsNone(activities[0].find("intent-filter"))
        self.assertTrue(PAGE_JAVA.is_file())
        home = (JAVA / "com/android/launcher3/HomeFloatingButton.java").read_text()
        self.assertIn("ServantProxyActivity.open(home)", home)
        self.assertIn("DesktopTools.open(home)", home)
        self.assertIn("FloatingControlAppearance.assistantActions(appearance)", home)
        self.assertIn("CompanionVoicePreference.toggle(companionVoice)", home)
        style = (JAVA / "com/android/launcher3/FloatingControlAppearance.java").read_text()
        self.assertIn("prefs.getBoolean(ASSISTANT_ACTIONS, false)", style)
        settings = (JAVA / "com/android/launcher3/FloatingControlSettings.java").read_text()
        self.assertIn("FloatingControlAppearance.selectActions(prefs, checked)", settings)
        overlay = (ROOT / "app/local-servant-proxy.gradle").read_text()
        self.assertNotIn("sourceSets.debug.java.srcDir", overlay)
        self.assertNotIn("sourceSets.debug.manifest", overlay)
        self.assertIn("sourceSets.debug.assets.srcDir", overlay)


if __name__ == "__main__":
    unittest.main()
