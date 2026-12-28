"""Exercise the actual XML-selected M128 rail with stock ScrollView host seams."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
ANDROID = "{http://schemas.android.com/apk/res/android}"

SOURCES = {
    "Context.java": "package android.content; public class Context {}",
    "AttributeSet.java": "package android.util; public interface AttributeSet {}",
    "MotionEvent.java": """package android.view;
        public class MotionEvent {
            public static final int ACTION_DOWN=0, ACTION_UP=1, ACTION_MOVE=2, ACTION_CANCEL=3;
            private final int action;
            public MotionEvent(int action) { this.action = action; }
            public int getActionMasked() { return action; }
        }""",
    "View.java": """package android.view;
        public class View {
            private final int height;
            public View(int height) { this.height = height; }
            public int getHeight() { return height; }
        }""",
    "ScrollView.java": """package android.widget;
        import android.content.Context;
        import android.util.AttributeSet;
        import android.view.MotionEvent;
        import android.view.View;
        public class ScrollView extends View {
            int height, top, bottom;
            View content;
            public int nativeOwn, nativeIntercept;
            public ScrollView(Context context, AttributeSet attributes) { super(0); }
            public void layout(int outer, int inner) { layout(outer, inner, 0, 0); }
            public void layout(int outer, int inner, int t, int b) {
                height=outer; content=new View(inner); top=t; bottom=b;
            }
            @Override public int getHeight() { return height; }
            public int getPaddingTop() { return top; }
            public int getPaddingBottom() { return bottom; }
            public View getChildAt(int index) { return index == 0 ? content : null; }
            public boolean onInterceptTouchEvent(MotionEvent event) {
                nativeIntercept++; return event.getActionMasked() == MotionEvent.ACTION_MOVE;
            }
            public boolean onTouchEvent(MotionEvent event) {
                // Android 9 and 15 both claim an empty-area DOWN when their content
                // child exists, even at zero scroll range. This is not a device.
                nativeOwn++; return content != null;
            }
        }""",
    "RailProbe.java": """import android.content.Context;
        import android.util.AttributeSet;
        import android.view.MotionEvent;
        import android.widget.ScrollView;
        public class RailProbe {
            static void expect(boolean good, String why) {
                if (!good) throw new AssertionError(why);
            }
            public static void main(String[] args) throws Exception {
                ScrollView rail=(ScrollView) Class.forName(args[0])
                    .getConstructor(Context.class, AttributeSet.class).newInstance(new Context(), null);
                MotionEvent down=new MotionEvent(MotionEvent.ACTION_DOWN);
                MotionEvent move=new MotionEvent(MotionEvent.ACTION_MOVE);
                MotionEvent cancel=new MotionEvent(MotionEvent.ACTION_CANCEL);
                rail.layout(232, 232); // Four tabs and their spacing fit.
                expect(!rail.onInterceptTouchEvent(down), "ordinary initial tab DOWN was intercepted");
                expect(!rail.onTouchEvent(down), "fitting M128 rail took a blank DOWN from the role");
                expect(rail.nativeOwn == 0 && rail.nativeIntercept == 0, "fitting rail started native scrolling");
                rail.layout(231, 232);
                expect(!rail.onInterceptTouchEvent(move), "fitting child stroke was intercepted after layout");
                expect(!rail.onTouchEvent(move), "rail captured a MOVE without a new DOWN");
                expect(!rail.onInterceptTouchEvent(down), "short rail did not offer DOWN to its buttons");
                expect(rail.onTouchEvent(down), "short rail lost the native scroll target in a blank gap");
                rail.layout(232, 232);
                expect(rail.onInterceptTouchEvent(move) && rail.onTouchEvent(move) && rail.onTouchEvent(cancel),
                    "short-window stroke lost native handling before its terminal event");
                rail.layout(240, 232, 4, 4);
                rail.onInterceptTouchEvent(down);
                expect(!rail.onTouchEvent(down), "exact fit plus padding blocked the role");
                rail.layout(239, 232, 4, 4);
                rail.onInterceptTouchEvent(down);
                expect(rail.onTouchEvent(down), "padding overflow lost scrolling");
                System.out.println("M128 native rail accepts clipped input and yields fitting gaps");
            }
        }""",
}


class AssistantTabRailTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_layout_leaves_fitting_gaps_to_the_native_role_and_keeps_scroll(self):
        layout = ElementTree.parse(APP / "res/layout/floating_assistant_page.xml").getroot()
        self.assertEqual(layout[0].get(ANDROID + "id"), "@+id/floating_assistant_character")
        rail = list(layout)[-1]
        self.assertEqual(rail.get(ANDROID + "id"), "@+id/floating_assistant_tabs")
        self.assertEqual(len(rail.findall("./LinearLayout/Button")), 4)
        selected = "android.widget.ScrollView" if rail.tag == "ScrollView" else rail.tag
        with tempfile.TemporaryDirectory(prefix="m128-touch-rail-") as scratch:
            out = Path(scratch)
            files = []
            for name, data in SOURCES.items():
                file = out / name
                file.write_text(data, encoding="utf-8")
                files.append(file)
            if selected != "android.widget.ScrollView":
                files.append(APP / "java" / (selected.replace(".", "/") + ".java"))
            compiled = subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                                       "-d", str(out), *map(str, files)],
                                      capture_output=True, text=True, timeout=30)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            ran = subprocess.run(["java", "-cp", str(out), "RailProbe", selected],
                                 capture_output=True, text=True, timeout=30)
        self.assertEqual(ran.returncode, 0, ran.stderr)
        self.assertIn("M128 native rail accepts clipped input and yields fitting gaps", ran.stdout)
