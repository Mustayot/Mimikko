#!/usr/bin/env python3
"""Exercise the real M166 binder with local in-memory prefs and API-shaped controls."""
from pathlib import Path
import shutil
import subprocess
import tempfile

STUBS = {
    "android/content/SharedPreferences.java": """
        package android.content;
        public interface SharedPreferences {
            boolean getBoolean(String key, boolean fallback);
            Editor edit();
            interface Editor { Editor putBoolean(String key, boolean value); void apply(); }
        }
    """,
    "android/content/Context.java": """
        package android.content;
        public class Context {
            public final SharedPreferences prefs;
            public Context(SharedPreferences prefs){ this.prefs = prefs; }
            public Resources getResources(){ return new Resources(); }
            public static class Resources {
                public Metrics getDisplayMetrics(){ return new Metrics(); }
            }
            public static class Metrics { public final float density = 1; }
        }
    """,
    "android/os/Build.java": """
        package android.os;
        public class Build { public static class VERSION { public static int SDK_INT = 35; } }
    """,
    "android/widget/LinearLayout.java": """
        package android.widget;
        import java.util.ArrayList;
        public class LinearLayout {
            public final ArrayList<TextView> children = new ArrayList<>();
            public static class LayoutParams { public LayoutParams(int w,int h){} }
            public void addView(TextView v, LayoutParams params){ children.add(v); }
        }
    """,
    "android/widget/TextView.java": """
        package android.widget;
        import android.content.Context;
        public class TextView {
            public int label;
            public TextView(Context c){}
            public void setText(int id){ label = id; }
        }
    """,
    "android/widget/Switch.java": """
        package android.widget;
        import android.content.Context;
        public class Switch extends TextView {
            public interface Listener { void changed(Switch control,boolean checked); }
            public int id;
            public boolean enabled, checked, attached = true, focused = true, save = true;
            private Listener listener;
            public Switch(Context context){ super(context); }
            public void setId(int id){ this.id = id; }
            public void setSaveEnabled(boolean enable){ save = enable; }
            public void setEnabled(boolean enable){ enabled = enable; }
            public void setChecked(boolean value){
                if (checked != value){
                    checked = value;
                    if (listener != null) listener.changed(this,value);
                }
            }
            public void setMinHeight(int h){}
            public void setOnCheckedChangeListener(Listener next){ listener = next; }
            public boolean isAttachedToWindow(){ return attached; }
            public boolean hasWindowFocus(){ return focused; }
        }
    """,
    "com/android/launcher3/DesktopStore.java": """
        package com.android.launcher3;
        import android.content.Context;
        import com.android.launcher3.DesktopSnapshot.Options;
        final class DesktopStore {
            private static String key(int field) {
                if (field == Options.WALLPAPER_SCROLL) return "settings_key_enable_scroll_wallpaper";
                if (field == Options.LIGHT_WALLPAPER) return "settings_key_enable_adaptation_light_wallpaper";
                throw new AssertionError("unexpected Lab field");
            }
            static int option(Context context, int field, int fallback) {
                try { return context.prefs.getBoolean(key(field), fallback != 0) ? 1 : 0; }
                catch (ClassCastException invalid) { return fallback; }
            }
            static void setOptions(Context context, Options options) {
                if (options.mask != Options.WALLPAPER_SCROLL && options.mask != Options.LIGHT_WALLPAPER)
                    throw new AssertionError("Lab edited more than one field");
                context.prefs.edit().putBoolean(key(options.mask), options.value(options.mask, -1) == 1).apply();
            }
        }
    """,
    "com/android/launcher3/R.java": """
        package com.android.launcher3;
        public class R {
            public static final class id {
                public static final int desktop_wallpaper_scroll=1, desktop_wallpaper_adapt=2;
            }
            public static final class string {
                public static final int desktop_wallpaper_scroll=3, desktop_wallpaper_adapt=4,
                    desktop_wallpaper_adapt_limit=5;
            }
        }
    """,
}

PROBE = """
package com.android.launcher3;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.widget.LinearLayout;
import android.widget.Switch;
import java.util.HashMap;

final class P7SettingsProbe {
    static final class Store implements SharedPreferences, SharedPreferences.Editor {
        final HashMap<String,Object> contents = new HashMap<>();
        String key;
        boolean value;
        int writes;
        boolean failed;
        public boolean getBoolean(String k, boolean d){ return (Boolean) contents.getOrDefault(k,d); }
        public Editor edit(){ return this; }
        public Editor putBoolean(String k, boolean v){ key=k; value=v; return this; }
        public void apply(){
            if (failed) throw new IllegalStateException("write refused");
            contents.put(key,value); writes++;
        }
    }

    static void assertThat(boolean value,String label){
        if (!value) throw new AssertionError(label);
    }
    // Compiled directly from the corresponding DesktopTools Lab and lifecycle branches below.
    static final class LabOwner {
        final Context owner;
        final LinearLayout body = new LinearLayout();
        LayoutPreference.PanelVisit layoutChoices;
        LabOwner(Store store){ owner = new Context(store); render(); }
        void render(){ /* LAB_BIND */ }
        void resume(){ /* LAB_RESUME */ }
        void pause(){ /* LAB_PAUSE */ }
    }
    static LinearLayout bind(Store store){
        LabOwner visit = new LabOwner(store);
        visit.resume();
        return visit.body;
    }
    static Switch row(LinearLayout layout,int n){ return (Switch) layout.children.get(n); }
    public static void main(String[] args){
        Store liveStore = new Store();
        LabOwner live = new LabOwner(liveStore);
        live.resume();
        Switch heldScroll = row(live.body,0), heldAdapt = row(live.body,1);
        live.pause();
        // Another owner restores saved Lab settings, without recreating this Activity.
        liveStore.contents.put("settings_key_enable_scroll_wallpaper", true);
        liveStore.contents.put("settings_key_enable_adaptation_light_wallpaper", true);
        live.resume();
        assertThat(heldScroll.checked && heldAdapt.checked && liveStore.writes == 0,
                "return to same Lab did not display both restored options without writing");
        heldScroll.setChecked(false);
        assertThat(liveStore.writes == 1 && !WallpaperBehaviorSettings.scroll(live.owner)
                && WallpaperBehaviorSettings.adapt(live.owner), "first tap acted on stale mark");
        live.pause();
        heldAdapt.setChecked(false); // still attached and window-focus callback not delivered
        assertThat(liveStore.writes == 1 && heldAdapt.checked, "paused owner changed wallpaper");
        live.resume();
        assertThat(liveStore.writes == 1, "repeat resume wrote choices");
        Store store = new Store();
        LinearLayout first=bind(store);
        Switch scroll=row(first,0), adapt=row(first,1);
        assertThat(scroll.id == 1 && adapt.id == 2 && first.children.get(2).label == 5, "original order");
        assertThat(!scroll.checked && !adapt.checked && store.writes==0 && !scroll.save && !adapt.save,
                "both default off; binding must not write");
        scroll.setChecked(true);
        assertThat(store.writes==1 && WallpaperBehaviorSettings.scroll(new Context(store))
                && !WallpaperBehaviorSettings.adapt(new Context(store)), "K31 independent");
        adapt.attached=false;
        adapt.setChecked(true);
        assertThat(!adapt.checked && store.writes==1, "detached control cannot write");
        LinearLayout returned=bind(store);
        assertThat(row(returned,0).checked && !row(returned,1).checked && store.writes==1,
                "recreated UI loaded private persisted choices");
        adapt=row(returned,1);
        adapt.focused=false;
        adapt.setChecked(true);
        assertThat(!adapt.checked && store.writes==1, "background control cannot write");
        adapt=row(bind(store),1);
        adapt.setChecked(true);
        assertThat(store.writes==2 && WallpaperBehaviorSettings.adapt(new Context(store)),
                "K35 writes independently");
        store.failed = true;
        adapt.setChecked(false);
        assertThat(adapt.checked && store.writes==2, "failed Lab write restores the prior value without retry");
        store.failed = false;
        for (int mask=0;mask<8;mask++){
            assertThat(WallpaperBehaviorSettings.useDarkMarks((mask&1)!=0,(mask&2)!=0,(mask&4)!=0)
                    == (mask==7), "dark mark hint test " + mask);
        }
        Build.VERSION.SDK_INT=28;
        LinearLayout old=bind(store);
        assertThat(row(old,0).enabled && !row(old,1).enabled && row(old,1).checked, "old API honest");
        row(old,1).setChecked(false);
        assertThat(store.writes==2, "unsupported K35 does not write");
        store.contents.put("settings_key_enable_scroll_wallpaper","not boolean");
        assertThat(!row(bind(store),0).checked && store.writes==2, "malformed pref fallback");
        System.out.println("Wallpaper Lab: defaults, order, owned writes, covered return, reopen and hint controls passed");
    }
}
"""


def main():
    with tempfile.TemporaryDirectory(prefix="mimikko-p7-settings-") as d:
        root = Path(d)
        for filename, source in STUBS.items():
            path = root / filename
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(source)
        package = root / "com/android/launcher3"
        shutil.copyfile("app/src/main/java/com/android/launcher3/WallpaperBehaviorSettings.java",
                        package / "WallpaperBehaviorSettings.java")
        shutil.copyfile("app/src/main/java/com/android/launcher3/DesktopSnapshot.java",
                        package / "DesktopSnapshot.java")
        shutil.copyfile("app/src/main/java/com/android/launcher3/WallpaperImageFormat.java",
                        package / "WallpaperImageFormat.java")
        java = Path("app/src/main/java/com/android/launcher3")
        tools = (java / "DesktopTools.java").read_text()
        lab = tools.split("if (wallpaper) {", 1)[1].split("return;", 1)[0]
        def lifecycle(call):
            method = tools.split("void on" + call.capitalize() + "() {", 1)[1].split("\n    }", 1)[0]
            return next(line.strip() for line in method.splitlines()
                        if line.strip() == "if (layoutChoices != null) layoutChoices." + call + "();")

        policy = (java / "LayoutPreference.java").read_text()
        visit = policy.split("public static final class PanelVisit {", 1)[1].split("\n    }", 1)[0]
        (package / "LayoutPreference.java").write_text(
            "package com.android.launcher3; import java.util.*; final class LayoutPreference {"
            + "public static final class PanelVisit {" + visit + "\n}}")
        (package / "P7SettingsProbe.java").write_text(PROBE.replace("/* LAB_BIND */", lab.replace(
            "bind(this, body", "bind(owner, body")).replace("/* LAB_RESUME */", lifecycle("resume"))
            .replace("/* LAB_PAUSE */", lifecycle("pause")))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                        *map(str, root.rglob("*.java"))], check=True)
        subprocess.run(["java", "-cp", str(root), "com.android.launcher3.P7SettingsProbe"], check=True)


if __name__ == "__main__":
    main()
