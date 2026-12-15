"""Focused host checks for the Classic wardrobe color chooser."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
COMPANION = ROOT / "app/src/main/java/org/mimikko/launcher/companion"


# Android signatures only: exercise the actual adapter and click callback.
DOUBLES = {
    "AppR": """package com.android.launcher3;
        public final class R {
            public static final class string { public static final int classic_wardrobe_color = 5; }
        }
    """,
    "PlatformR": """package android;
        public final class R {
            public static final class layout { public static final int simple_list_item_single_choice = 8; }
            public static final class string { public static final int cancel = 9; }
        }
    """,
    "Context": """package android.content;
        public final class Context {
            public Resources getResources() { return new Resources(); }
            public static final class Resources {
                public Metrics getDisplayMetrics() { return new Metrics(); }
            }
            public static final class Metrics { public float density = 2; }
        }
    """,
    "DialogInterface": """package android.content;
        public interface DialogInterface {
            void dismiss();
            interface OnClickListener { void onClick(DialogInterface dialog, int index); }
        }
    """,
    "Color": """package android.graphics;
        public final class Color { public static final int TRANSPARENT = 0; }
    """,
    "GradientDrawable": """package android.graphics.drawable;
        public final class GradientDrawable {
            public static final int OVAL = 1;
            public int shape, fill, stroke, width;
            public void setShape(int value) { shape = value; }
            public void setColor(int value) { fill = value; }
            public void setStroke(int width, int color) { stroke = color; }
            public void setBounds(int x, int y, int w, int h) { width = w - x; }
        }
    """,
    "View": "package android.view; public class View {}",
    "ViewGroup": "package android.view; public class ViewGroup extends View {}",
    "TextView": """package android.widget;
        public final class TextView extends android.view.View {
            public android.graphics.drawable.GradientDrawable start;
            public String text;
            public int getCurrentTextColor() { return 0xff010101; }
            public void setCompoundDrawablePadding(int padding) {}
            public void setCompoundDrawablesRelative(android.graphics.drawable.GradientDrawable start,
                    Object top, Object end, Object bottom) { this.start = start; }
        }
    """,
    "ArrayAdapter": """package android.widget;
        import java.util.List;
        import android.content.Context;
        import android.view.View;
        import android.view.ViewGroup;
        public class ArrayAdapter<T> {
            private final List<T> items;
            public ArrayAdapter(Context context, int layout, List<T> items) {
                if (layout != android.R.layout.simple_list_item_single_choice) throw new AssertionError();
                this.items = items;
            }
            public View getView(int position, View reusable, ViewGroup parent) {
                TextView text = reusable == null ? new TextView() : (TextView) reusable;
                text.text = items.get(position).toString();
                return text;
            }
        }
    """,
    "AlertDialog": """package android.app;
        import android.content.Context;
        import android.content.DialogInterface;
        import android.view.View;
        import android.view.ViewGroup;
        import android.widget.ArrayAdapter;
        import android.widget.TextView;
        public final class AlertDialog implements DialogInterface {
            private boolean shown;
            public int checked;
            private OnClickListener click;
            private ArrayAdapter<?> adapter;
            public void show() { shown = true; }
            public boolean isShowing() { return shown; }
            @Override public void dismiss() { shown = false; }
            public void click(int i) { click.onClick(this, i); }
            public TextView row(int i, View reusable) {
                return (TextView) adapter.getView(i, reusable, new ViewGroup());
            }
            public static final class Builder {
                private final AlertDialog dialog = new AlertDialog();
                public Builder(Context context) {}
                public Builder setTitle(int title) { return this; }
                public Builder setNegativeButton(int text, OnClickListener cancel) { return this; }
                public Builder setSingleChoiceItems(ArrayAdapter<?> adapter, int checked, OnClickListener click) {
                    dialog.adapter = adapter; dialog.checked = checked; dialog.click = click; return this;
                }
                public AlertDialog create() { return dialog; }
            }
        }
    """,
}


class ClassicWardrobeColorSheetTest(unittest.TestCase):
    def test_home_uses_the_swatch_sheet_instead_of_applying_a_staged_item_button(self):
        source = (COMPANION / "HomeCompanion.java").read_text(encoding="utf-8")
        chooser = source.split("private void openColors(", 1)[1].split("private void showWardrobeDialog(", 1)[0]
        self.assertNotIn("setPositiveButton", chooser)
        self.assertIn("ClassicWardrobeColorSheet.create", chooser)
        self.assertIn("if (!ownsWardrobeDialog(shown)) return false", chooser)
        self.assertIn("base == classic.snapshot", chooser)
        self.assertIn("selectClassic(base, choice)", chooser)
        self.assertIn("ClassicReadiness.selectFromColorSheet(base, option", source)


    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_tracked_l3_swatch_and_choice_lifecycle(self):
        # This is the readable patched L3 fallback only, not an approved playback catalog.
        archive = ROOT / "archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali"
        candidates = [line for line in archive.read_text(encoding="utf-8").splitlines()
                      if line.strip().startswith("const-string") and line.count("ColourValue") == 8]
        self.assertEqual(len(candidates), 1)
        values = re.findall(r'ColourValue\\"[:]\\"(#[0-9a-fA-F]{6})\\"', candidates[0])
        self.assertEqual(values, ["#ff80aa"] * 8)
        argb = f"{0xFF000000 | int(values[0][1:], 16):08x}"
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            doubles = []
            for name, contents in DOUBLES.items():
                file_name = "R" if name in ("AppR", "PlatformR") else name
                directory = root / name
                directory.mkdir()
                java = directory / (file_name + ".java")
                java.write_text(contents, encoding="utf-8")
                doubles.append(java)
            probe = root / "ClassicWardrobeColorSheetProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/ClassicWardrobeColorSheetProbe.java.in").read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"
            ]
            build = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                "-d", root, COMPANION / "ClassicWardrobeColorSheet.java", probe] + doubles,
                capture_output=True, text=True)
            self.assertEqual(build.returncode, 0, build.stderr)
            result = subprocess.run(["java", "-cp", root,
                "org.mimikko.launcher.companion.ClassicWardrobeColorSheetProbe", argb],
                capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("9 host assertions passed", result.stdout)


if __name__ == "__main__":
    unittest.main()
