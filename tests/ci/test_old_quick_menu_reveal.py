"""Old P6 swipe-to-replace controls; only synthetic UI and local fixture geometry."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"

STUBS = {
    "SuppressLint.java": 'package android.annotation; public @interface SuppressLint { String[] value(); }',
    "Context.java": """package android.content;
        public class Context {
            public android.content.res.Resources getResources() { return new android.content.res.Resources(); }
        }""",
    "Resources.java": """package android.content.res;
        public class Resources {
            public static class Metrics { public float density = 1; }
            public static class Config { public float fontScale = 1; }
            public Metrics getDisplayMetrics() { return new Metrics(); }
            public Config getConfiguration() { return new Config(); }
        }""",
    "Color.java": "package android.graphics; public class Color { public static final int WHITE = -1; }",
    "Gravity.java": "package android.view; public class Gravity { public static final int RIGHT = 5; }",
    "ViewConfiguration.java": """package android.view;
        public class ViewConfiguration {
            public static ViewConfiguration get(android.content.Context ctx) { return new ViewConfiguration(); }
            public int getScaledTouchSlop() { return 8; }
        }""",
    "ViewParent.java": """package android.view;
        public interface ViewParent { void requestDisallowInterceptTouchEvent(boolean value); }""",
    "View.java": """package android.view;
        import android.content.Context;
        public class View {
            private final Context context;
            public boolean selected, attached = true, parentBlocked;
            public float translation;
            public View(Context context) { this.context = context; }
            public android.content.res.Resources getResources() { return context.getResources(); }
            public void setTranslationX(float x) { translation = x; }
            public int getWidth() { return 248; }
            public boolean isAttachedToWindow() { return attached; }
            public ViewParent getParent() { return blocked -> parentBlocked = blocked; }
            public void setSelected(boolean value) { selected = value; }
            public boolean onTouchEvent(MotionEvent event) { return false; }
            protected void onDetachedFromWindow() { attached = false; }
            protected void onMeasure(int w, int h) {}
            public static class MeasureSpec {
                public static final int EXACTLY = 1024, UNSPECIFIED = 0;
                public static int getMode(int value) { return value & EXACTLY; }
                public static int getSize(int value) { return value & ~EXACTLY; }
                public static int makeMeasureSpec(int size, int mode) { return size | mode; }
            }
        }""",
    "MotionEvent.java": """package android.view;
        public class MotionEvent {
            public static final int ACTION_DOWN=0, ACTION_UP=1, ACTION_MOVE=2,
                ACTION_CANCEL=3, ACTION_POINTER_DOWN=5;
            private final int action, id;
            private final float x, y;
            public MotionEvent(int action, int id, float x, float y) {
                this.action = action; this.id = id; this.x = x; this.y = y;
            }
            public int getActionMasked() { return action; }
            public float getX() { return x; }
            public float getY() { return y; }
            public float getX(int i) { return x; }
            public float getY(int i) { return y; }
            public int getPointerId(int i) { return id; }
            public int findPointerIndex(int pointer) { return id == pointer ? 0 : -1; }
        }""",
    "FrameLayout.java": """package android.widget;
        import android.content.Context;
        import android.view.MotionEvent;
        import android.view.View;
        public class FrameLayout extends View {
            public FrameLayout(Context context) { super(context); }
            public void setClipChildren(boolean clip) { }
            public void setMinimumHeight(int value) { }
            public void addView(View child, LayoutParams slot) { }
            public boolean onInterceptTouchEvent(MotionEvent event) { return false; }
            public static class LayoutParams {
                public static final int MATCH_PARENT = -1, WRAP_CONTENT = -2;
                public int rightMargin;
                public LayoutParams(int w, int h) { }
                public LayoutParams(int w, int h, int gravity) { }
            }
        }""",
    "TextView.java": """package android.widget;
        public class TextView extends android.view.View {
            public TextView(android.content.Context context) { super(context); }
        }""",
    "Button.java": """package android.widget;
        public class Button extends TextView {
            public Button(android.content.Context context) { super(context); }
            public void setAllCaps(boolean value) { }
            public void setTextSize(int size) { }
            public void setTextColor(int color) { }
            public void setMinWidth(int width) { }
            public void setMinimumWidth(int width) { }
            public void setMinHeight(int height) { }
            public void setPadding(int l, int t, int r, int b) { }
        }""",
}


class OldQuickMenuRevealTest(unittest.TestCase):
    def test_donor_layout_and_owned_explicit_replace(self):
        ns = "{http://schemas.android.com/apk/res/android}"
        layout = ROOT / "archived/decoded/res/layout"
        row = ET.parse(layout / "gm.xml").getroot()
        self.assertEqual(row.get(ns + "layout_width"), "200.0dip")
        self.assertEqual(row[0].get(ns + "layout_width"), "@dimen/od")
        pool = ET.parse(layout / "gn.xml").getroot()
        self.assertEqual(pool[0].get(ns + "layout_width"), "56.0dip")
        dialog = (SRC / "HomeMenuDialog.java").read_text(encoding="utf-8")
        self.assertIn("replace.setOnClickListener(view -> openOldExchange(slot, view))", dialog)
        self.assertIn("if (dialog != exchange || !oldMenuOwns(anchor)) return", dialog)
        self.assertIn("if (oldMenu.exchange(offer, offer.options.get(index))) bindOldRows()", dialog)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_native_row_against_touch_peer(self):
        java = shutil.which("java")
        with tempfile.TemporaryDirectory(prefix="old-p6-row-") as tmp:
            folder = Path(tmp)
            files = []
            for name, content in STUBS.items():
                path = folder / name
                path.write_text(content, encoding="utf-8")
                files.append(path)
            probe = folder / "OldQuickMenuRevealProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/OldQuickMenuRevealProbe.java.in").read_bytes())
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            *files, SRC / "OldQuickMenuSlotView.java", SRC / "OldQuickMenuReveal.java",
                            probe], check=True, timeout=30)
            run = subprocess.run([java, "-cp", tmp, "com.android.launcher3.OldQuickMenuRevealProbe"],
                                 capture_output=True, text=True, check=True, timeout=30)
            self.assertIn("accepted reveal without activating replacement", run.stdout)
