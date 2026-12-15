"""M266 native rail source controls; never stage private resources on CI."""

import hashlib
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
PROXY = ROOT / "experiments/servant-proxy"
ACTIVITY = PROXY / "android/java/org/mimikko/launcher/proxy/ServantProxyActivity.java"
ARCHIVE = ROOT / "archived/decoded/res"
A = "{http://schemas.android.com/apk/res/android}"

DOUBLES = {
    "Bundle.java": "package android.os; public final class Bundle {}",
    "Build.java": """package android.os; public final class Build {
        public static class VERSION { public static int SDK_INT; }
    }""",
    "ColorStateList.java": """package android.content.res;
        public final class ColorStateList {
            public final int[] colors;
            public ColorStateList(int[][] states, int[] colors) { this.colors = colors; }
        }
    """,
    "TextView.java": """package android.widget;
        import android.content.res.ColorStateList;
        import java.util.function.Consumer;
        public class TextView {
            public ColorStateList tint;
            public boolean enabled, focusable;
            public Consumer<TextView> click;
            public void setBackgroundTintList(ColorStateList value) { tint = value; }
            public void setContentDescription(CharSequence value) {}
            public void setEnabled(boolean value) { enabled = value; }
            public void setFocusable(boolean value) { focusable = value; }
            public void setOnClickListener(Consumer<TextView> value) { click = value; }
            public void setAlpha(float value) {}
            public void performClick() { if (enabled && click != null) click.accept(this); }
        }
    """,
    "Activity.java": """package android.app;
        import android.os.Bundle;
        import android.widget.TextView;
        import java.util.*;
        public class Activity {
            public static final int OVERRIDE_TRANSITION_OPEN = 0, OVERRIDE_TRANSITION_CLOSE = 1;
            public final List<String> transitions = new ArrayList<>();
            public final Map<Integer, TextView> controls = new HashMap<>();
            public int finishes, layout;
            protected void onCreate(Bundle state) {}
            public void finish() { finishes++; }
            public void setContentView(int value) { layout = value; }
            public TextView findViewById(int id) { return controls.computeIfAbsent(id, n -> new TextView()); }
            public int getColor(int id) { return id; }
            public String getString(int id) { return Integer.toString(id); }
            public void overrideActivityTransition(int kind, int in, int out) {
                transitions.add(kind + ":" + in + "/" + out);
            }
            public void overridePendingTransition(int in, int out) {
                transitions.add("legacy:" + in + "/" + out);
            }
        }
    """,
    "PlannerActivity.java": """package org.mimikko.launcher.planner;
        import android.app.Activity;
        public final class PlannerActivity {
            public static Activity owner;
            public static int visits;
            public static void openRoster(Activity activity) { owner = activity; visits++; }
        }
    """,
    "R.java": """package com.android.launcher3;
        public final class R {
            public static class layout { public static final int m266_action_rail = 12; }
            public static class id {
                public static final int m266_rail_mine = 20, m266_rail_bangumi = 21,
                        m266_rail_schedule = 22, m266_rail_exit = 23;
            }
            public static class color {
                public static final int m266_rail_mine = 0xffff8194, m266_rail_bangumi = 0xffffb22f,
                        m266_rail_schedule = 0xffa68cf2, m266_rail_exit = 0xff7ed321;
            }
            public static class string {
                public static final int floating_servant_my_unavailable = 1,
                        floating_servant_bangumi_unavailable = 2,
                        service_grid_schedule = 3, floating_servant_exit = 4;
            }
            public static class anim {
                public static final int m266_rail_open_enter = 30, m266_rail_open_exit = 31,
                        m266_rail_close_enter = 32, m266_rail_close_exit = 33;
            }
        }
    """,
}


class M266ActionRailTest(unittest.TestCase):
    def test_m266_uses_the_bottom_end_rail_and_real_local_actions(self):
        source = ACTIVITY.read_text(encoding="utf-8")
        self.assertIn("setContentView(R.layout.m266_action_rail);", source)
        self.assertIn("() -> PlannerActivity.openRoster(this)", source)
        self.assertIn("this::finish", source)
        layout = ET.parse(PROXY / "android/res/layout/m266_action_rail.xml").getroot()
        rail = layout.find("LinearLayout")
        source_rail = ET.parse(ARCHIVE / "layout/bl.xml").getroot().find("LinearLayout")
        self.assertEqual(rail.attrib[A + "layout_gravity"], "end|bottom")
        self.assertEqual(rail.attrib[A + "layout_marginBottom"], "24dp")
        self.assertEqual(source_rail.attrib[A + "layout_marginBottom"], "24.0dip")
        self.assertEqual(
            [row.attrib[A + "id"] for row in rail],
            ["@+id/m266_rail_" + key for key in ("mine", "bangumi", "schedule", "exit")],
        )
        style = ET.parse(PROXY / "android/res/values/m266_action_rail.xml").find("style")
        items = {child.attrib["name"]: child.text for child in style}
        self.assertEqual({name: items["android:" + name] for name in (
            "layout_width", "layout_height", "layout_marginTop", "drawablePadding", "textSize")
        }, {"layout_width": "48dp", "layout_height": "48dp", "layout_marginTop": "10dp",
            "drawablePadding": "-8dp", "textSize": "11sp"})

    def test_exact_rail_sources_stay_behind_the_private_build_gate(self):
        app = (ROOT / "app/build.gradle").read_text(encoding="utf-8")
        self.assertRegex(app, r"if \(previewProperties\.containsKey\('localServantProxy'\)\)"
                              r"\s*\{\s*apply from: 'local-servant-proxy\.gradle'")
        guard = (ROOT / "app/local-servant-proxy.gradle").read_text(encoding="utf-8")
        self.assertLess(guard.index("Unexpected original M266 animation output"),
                        guard.index("stage-action-rail.gradle"))
        stage = (PROXY / "stage-action-rail.gradle").read_text(encoding="utf-8")
        self.assertIn("build/private-servant-proxy-preview/generated/m266-action-rail/res", stage)
        self.assertIn("android.sourceSets.debug.res.srcDir(generated)", stage)
        pins = re.findall(r"'((?:drawable|anim)/[^']+\.xml)': "
                          r"\['([^']+)', (\d+), '([0-9a-f]{64})'\]", stage)
        self.assertEqual(len(pins), 9)
        self.assertEqual(len({target for target, _, _, _ in pins}), 9)
        for _, origin, size, digest in pins:
            data = (ARCHIVE / origin).read_bytes()
            self.assertEqual(len(data), int(size))
            self.assertEqual(hashlib.sha256(data).hexdigest(), digest)
            ET.fromstring(data)

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_exact_activity_actions_against_platform_signatures(self):
        with tempfile.TemporaryDirectory() as folder:
            work = Path(folder)
            files = []
            for name, source in DOUBLES.items():
                path = work / name
                path.write_text(source, encoding="utf-8")
                files.append(path)
            r_parent = work / "android"
            r_parent.mkdir()
            android_r = r_parent / "R.java"
            android_r.write_text("package android; public final class R { public static class attr "
                                 "{ public static final int state_pressed = 1; } }", encoding="utf-8")
            probe = work / "M266ActionRailProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/M266ActionRailProbe.java.in").read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"
            ]
            compiled = subprocess.run(
                compiler + ["-source", "8", "-target", "8", "-Xlint:-options", "-d",
                            work, ACTIVITY, probe, android_r] + files,
                capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(
                ["java", "-cp", work, "org.mimikko.launcher.proxy.M266ActionRailProbe"],
                capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("16 Android-signature assertions passed", result.stdout)


if __name__ == "__main__":
    unittest.main()
