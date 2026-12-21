"""Host exercise of the exact production P8 family projection, not installed Launcher."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PRODUCTION = ROOT / "app/src/main/java/com/android/launcher3/widget/ClassicWidgetFamilies.java"


class BuiltInWidgetFamiliesTest(unittest.TestCase):
    def test_native_items_are_grouped_without_identity_or_profile_changes(self):
        stubs = {
            "android/content/Context.java": (
                'package android.content; public class Context {'
                ' public String getPackageName(){return "local";}'
                ' public CharSequence getText(int id){return "Mimikko Weather";} }'),
            "android/content/ComponentName.java": (
                'package android.content; public final class ComponentName {'
                ' private final String pkg, name;'
                ' public ComponentName(Context c,Class<?> t){this(c.getPackageName(),t.getName());}'
                ' public ComponentName(String p,String n){pkg=p;name=n;}'
                ' public boolean equals(Object o){return o instanceof ComponentName'
                ' && pkg.equals(((ComponentName)o).pkg) && name.equals(((ComponentName)o).name);}'
                ' public int hashCode(){return 31*pkg.hashCode()+name.hashCode();} }'),
            "android/os/UserHandle.java": (
                'package android.os; public final class UserHandle {}'),
            "android/os/Process.java": (
                'package android.os; public final class Process {'
                ' private static final UserHandle SELF=new UserHandle();'
                ' public static UserHandle myUserHandle(){return SELF;} }'),
            "com/android/launcher3/R.java": (
                'package com.android.launcher3; public class R {'
                ' public static class string { public static final int classic_widget_weather_family=1; } }'),
            "com/android/launcher3/model/PackageItemInfo.java": (
                'package com.android.launcher3.model; import android.os.*;'
                ' public class PackageItemInfo { public final String packageName; public UserHandle user;'
                ' public Object iconBitmap; public CharSequence title,contentDescription;'
                ' public boolean usingLowResIcon; public PackageItemInfo(String p){packageName=p;} }'),
            "com/android/launcher3/widget/WidgetListRowEntry.java": (
                'package com.android.launcher3.widget; import com.android.launcher3.model.*;'
                ' import java.util.*; public class WidgetListRowEntry {'
                ' public PackageItemInfo pkgItem; public java.util.List<WidgetItem> widgets; }'),
            "com/android/launcher3/model/WidgetItem.java": (
                'package com.android.launcher3.model;'
                ' import android.content.ComponentName; import android.os.UserHandle;'
                ' public class WidgetItem {'
                ' public static final class Info {public final ComponentName provider;'
                ' Info(ComponentName p){provider=p;} }'
                ' public final Info widgetInfo; public final UserHandle user;'
                ' public WidgetItem(ComponentName p,UserHandle u){'
                ' widgetInfo=p==null?null:new Info(p);user=u;} }'),
        }
        for name in ("BottleInWeather", "BottleOutWeather", "TallWeatherClock", "WeatherClock"):
            stubs[f"org/mimikko/launcher/assistant/{name}.java"] = (
                "package org.mimikko.launcher.assistant; public class " + name + " {}"
            )
        stubs["com/android/launcher3/widget/FamilyProbe.java"] = r"""
package com.android.launcher3.widget;

import android.content.ComponentName;
import android.content.Context;
import android.os.Process;
import android.os.UserHandle;
import com.android.launcher3.model.WidgetItem;
import org.mimikko.launcher.assistant.*;
import java.util.List;

final class FamilyProbe {
    static void same(List<WidgetItem> actual, WidgetItem... expected) {
        if (!actual.equals(List.of(expected))) throw new AssertionError("unexpected items");
    }

    public static void main(String[] args) {
        Context c = new Context();
        UserHandle user = Process.myUserHandle();
        WidgetItem tall = new WidgetItem(new ComponentName(c, TallWeatherClock.class), user);
        WidgetItem wide = new WidgetItem(new ComponentName(c, WeatherClock.class), user);
        WidgetItem in = new WidgetItem(new ComponentName(c, BottleInWeather.class), user);
        WidgetItem out = new WidgetItem(new ComponentName(c, BottleOutWeather.class), user);
        WidgetItem duplicate = new WidgetItem(new ComponentName(c, BottleOutWeather.class), user);
        WidgetItem work = new WidgetItem(new ComponentName(c, WeatherClock.class), new UserHandle());
        WidgetItem wrongPackage = new WidgetItem(
                new ComponentName("foreign", WeatherClock.class.getName()), user);
        WidgetItem shortcut = new WidgetItem(null, user);
        WidgetItem unknown = new WidgetItem(new ComponentName("local", "new.Provider"), user);
        List<WidgetItem> mixed = List.of(out, shortcut, work, wrongPackage, wide, duplicate,
                unknown, in, tall);

        ClassicWidgetFamilies.Rows grouped = ClassicWidgetFamilies.take(c, mixed);
        same(grouped.family(ClassicWidgetFamilies.Family.TIME), tall, wide);
        same(grouped.family(ClassicWidgetFamilies.Family.BOTTLES), in, out);
        same(grouped.others, shortcut, work, wrongPackage, unknown);
        same(mixed, out, shortcut, work, wrongPackage, wide, duplicate, unknown, in, tall);

        grouped = ClassicWidgetFamilies.take(c, List.of(unknown, out));
        same(grouped.family(ClassicWidgetFamilies.Family.TIME));
        same(grouped.family(ClassicWidgetFamilies.Family.BOTTLES), out);
        same(grouped.others, unknown);

        grouped = ClassicWidgetFamilies.take(c, List.of());
        same(grouped.family(ClassicWidgetFamilies.Family.TIME));
        same(grouped.family(ClassicWidgetFamilies.Family.BOTTLES));
        same(grouped.others);
    }
}
"""
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            for rel, contents in stubs.items():
                path = root / rel
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(contents, encoding="utf-8")
            classes = root / "classes"
            classes.mkdir()
            subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", str(classes),
                 str(PRODUCTION), *map(str, root.rglob("*.java"))], check=True,
            )
            subprocess.run(
                ["java", "-cp", str(classes), "com.android.launcher3.widget.FamilyProbe"],
                check=True,
            )
