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
            public boolean selected, attached = true, parentBlocked, pressed;
            public float translation;
            public int clicks, cancels;
            public View(Context context) { this.context = context; }
            public android.content.res.Resources getResources() { return context.getResources(); }
            public void setTranslationX(float x) { translation = x; }
            public int getWidth() { return 248; }
            public int getHeight() { return 240; }
            public boolean canScrollVertically(int ignored) { return true; }
            public void getLocationOnScreen(int[] out) { out[0] = out[1] = 0; }
            public boolean isAttachedToWindow() { return attached; }
            public ViewParent getParent() { return blocked -> parentBlocked = blocked; }
            public void setSelected(boolean value) { selected = value; }
            public boolean dispatchTouchEvent(MotionEvent event) { return onTouchEvent(event); }
            public boolean onTouchEvent(MotionEvent event) {
                int action = event.getActionMasked();
                if (action == MotionEvent.ACTION_DOWN) pressed = true;
                if (action == MotionEvent.ACTION_CANCEL) {
                    if (pressed) cancels++;
                    pressed = false;
                }
                if (action == MotionEvent.ACTION_UP && pressed) { clicks++; pressed = false; }
                return true;
            }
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
                ACTION_CANCEL=3, ACTION_POINTER_DOWN=5, ACTION_POINTER_UP=6;
            private int action;
            private final int id, count;
            private final float x, y;
            public MotionEvent(int action, int id, float x, float y) {
                this(action, id, x, y, action == ACTION_POINTER_DOWN || action == ACTION_POINTER_UP ? 2 : 1);
            }
            public MotionEvent(int action, int id, float x, float y, int count) {
                this.action = action; this.id = id; this.x = x; this.y = y; this.count = count;
            }
            public static MotionEvent obtain(MotionEvent event) {
                return new MotionEvent(event.action, event.id, event.x, event.y, event.count);
            }
            public int getActionMasked() { return action; }
            public int getPointerCount() { return count; }
            public float getRawY() { return y; }
            public void setAction(int next) { action = next; }
            public void recycle() { }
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
            private View face, action, target;
            public void addView(View child, LayoutParams slot) {
                if (face == null) face = child;
                else action = child;
            }
            public boolean onInterceptTouchEvent(MotionEvent event) { return false; }
            @Override public boolean dispatchTouchEvent(MotionEvent event) {
                int code = event.getActionMasked();
                if (code == MotionEvent.ACTION_DOWN) {
                    onInterceptTouchEvent(event);
                    target = event.getX() >= 200 ? action : face;
                } else if (target != null && onInterceptTouchEvent(event)) {
                    // Native interception first sends CANCEL to the old child.
                    MotionEvent cancel = MotionEvent.obtain(event);
                    cancel.setAction(MotionEvent.ACTION_CANCEL);
                    target.dispatchTouchEvent(cancel);
                    target = null;
                    return true;
                }
                if (target == null) return onTouchEvent(event);
                boolean handled = target.dispatchTouchEvent(event);
                if (code == MotionEvent.ACTION_UP || code == MotionEvent.ACTION_CANCEL) target = null;
                return handled;
            }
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
            source = (SRC / "HomeMenuDialog.java").read_text(encoding="utf-8")

            def method(marker):
                at = source.index(marker)
                return source[at:source.index("\n    }", at) + len("\n    }")]

            template = (ROOT / "tests/analysis/OldQuickMenuRevealProbe.java.in").read_text(encoding="utf-8")
            dispatch = method("    @Override public boolean dispatchTouchEvent(")
            cancel = method("    private void cancelChildren(")
            probe.write_text(template.replace("$WINDOW_METHODS", dispatch + "\n" + cancel),
                             encoding="utf-8")
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            *files, SRC / "OldQuickMenuSlotView.java", SRC / "OldQuickMenuReveal.java",
                            probe], check=True, timeout=30)
            run = subprocess.run([java, "-cp", tmp, "com.android.launcher3.OldQuickMenuRevealProbe"],
                                 capture_output=True, text=True, check=True, timeout=30)
            self.assertIn("Six uncaptured late releases canceled; slop-boundary taps preserved", run.stdout)
            self.assertIn("zero abandoned taps; clean next taps and explicit replacement passed", run.stdout)
