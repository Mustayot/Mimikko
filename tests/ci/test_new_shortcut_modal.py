"""Donor chrome, responsive bounds and scoped New/Old owner transitions."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"
A = "{http://schemas.android.com/apk/res/android}"


class NewShortcutModalTest(unittest.TestCase):
    def test_original_geometry_and_only_new_uses_owned_modal(self):
        window = ET.parse(ROOT / "archived/decoded/res/layout/i9.xml").getroot()
        board = next(el for el in window if el.get(A+"id") == "@id/a2i")
        self.assertEqual(board.get(A+"layout_width"), "308.0dip")
        self.assertEqual(board.get(A+"layout_height"), "308.0dip")
        self.assertEqual(board.get(A+"layout_centerInParent"), "true")
        self.assertEqual(window[0].get(A+"background"), "@color/ah")
        colors = ET.parse(ROOT / "archived/decoded/res/values/colors.xml").getroot()
        self.assertEqual(colors.find("./color[@name='ah']").text, "#99000000")
        host = (SRC / "HomeMenuDialog.java").read_text()
        chrome = (SRC / "NewShortcutModal.java").read_text()
        self.assertIn("version == HomeMenuVersion.SHORTCUT && !closing && editor == null", host)
        self.assertIn("newModal.showEditor(getWindow(),", host)
        self.assertIn("editor == current && !closing ? current.captureBackdrop()", host)
        self.assertIn("newModal.hide();\n        stopWaitingForLayout();", host)
        self.assertIn("&& view.isAttachedToWindow() && view.isShown() && view.hasWindowFocus()", host)
        self.assertIn("target.setDimAmount(.6f)", chrome)
        self.assertIn("source.isAttachedToWindow() && source.isShown() && source.hasWindowFocus()", chrome)
        self.assertIn("previous.setLayout(oldWidth, oldHeight)", chrome)
        self.assertIn("alertBody.setVisibility(oldVisibility)", chrome)
        self.assertNotIn("WallpaperManager", chrome)
        self.assertNotIn("Bitmap", chrome)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_original_square_and_responsive_clickable_bounds(self):
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp) / "NewShortcutBoundsProbe.java"
            probe.write_text((ROOT / "tests/analysis/NewShortcutBoundsProbe.java.in").read_text())
            java = shutil.which("java")
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            SRC / "NewShortcutBounds.java", probe], check=True, timeout=30)
            subprocess.run([java, "-cp", tmp, "com.android.launcher3.NewShortcutBoundsProbe"],
                           check=True, timeout=20)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_real_modal_against_window_and_view_owner_doubles(self):
        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            sources = {
                "R.java": """package android; public final class R {
                    public static class id { public static final int content = 1; }
                    public static class attr { public static final int borderlessButtonStyle = 2; }
                }""",
                "StringR.java": """package com.android.launcher3; final class R {
                    static class string { static final int shortcut_pool_edit = 3, shortcut_pool_enter_hint = 4; }
                }""",
                "Context.java": """package android.content; public class Context {}""",
                "Resources.java": """package android.content.res;
                    public class Resources {
                        public Resources getDisplayMetrics() { return this; }
                        public float density = 1f;
                    }""",
                "Drawable.java": """package android.graphics.drawable;
                    import android.content.res.Resources;
                    public class Drawable {
                        public static class ConstantState {
                            public Drawable newDrawable(Resources resources){ return new Drawable(); }
                        }
                        public ConstantState getConstantState(){ return new ConstantState(); }
                        public Drawable mutate(){ return this; }
                    }""",
                "ColorDrawable.java": """package android.graphics.drawable;
                    public class ColorDrawable extends Drawable { public ColorDrawable(int color) {} }""",
                "Color.java": """package android.graphics; public class Color {
                    public static final int TRANSPARENT=0, WHITE=-1;
                }""",
                "Gravity.java": """package android.view; public class Gravity { public static final int CENTER=17; }""",
                "MotionEvent.java": """package android.view;
                    public class MotionEvent {
                        public static final int ACTION_DOWN=0,ACTION_UP=1,ACTION_MOVE=2,
                            ACTION_CANCEL=3,ACTION_POINTER_DOWN=5;
                        final int action,count,finger; final float x,y;
                        public MotionEvent(int a,float x,float y,int c,int f){
                            action=a;this.x=x;this.y=y;count=c;finger=f;
                        }
                        public int getActionMasked(){return action;}
                        public int getPointerId(int i){return finger;}
                        public int getPointerCount(){return count;}
                        public float getX(){return x;}
                        public float getY(){return y;}
                    }""",
                "ViewConfiguration.java": """package android.view;
                    public class ViewConfiguration {
                        public static ViewConfiguration get(android.content.Context context) {
                            return new ViewConfiguration();
                        }
                        public int getScaledTouchSlop(){return 6;}
                    }""",
                "View.java": """package android.view;
                    import android.content.Context;
                    import android.content.res.Resources;
                    import android.graphics.drawable.Drawable;
                    import java.util.function.Consumer;
                    public class View {
                        public static final int INVISIBLE=4, GONE=8, VISIBLE=0, OVER_SCROLL_NEVER=2,
                                IMPORTANT_FOR_ACCESSIBILITY_NO=2;
                        final Context context;
                        ViewGroup parent;
                        ViewGroup.LayoutParams params;
                        private int left, top, right, bottom;
                        public boolean focus=true, requested, canceled;
                        public Consumer<View> click;
                        private int visibility=VISIBLE, width, height;
                        public Drawable background;
                        public View(Context c) { context=c; }
                        public Context getContext() { return context; }
                        public Resources getResources() { return new Resources(); }
                        public Drawable getBackground(){ return background; }
                        public void setBackground(Drawable drawable){ background=drawable; }
                        public ViewGroup getParent(){return parent;}
                        public ViewGroup.LayoutParams getLayoutParams(){return params;}
                        public boolean dispatchTouchEvent(MotionEvent event){return false;}
                        public int getLeft(){return left;}
                        public int getTop(){return top;}
                        public int getRight(){return right;}
                        public int getBottom(){return bottom;}
                        public boolean requestFocus() { requested=true; return true; }
                        public boolean isInTouchMode() { return false; }
                        public void setImportantForAccessibility(int mode) {}
                        public boolean isAttachedToWindow() { return parent != null; }
                        public boolean isShown() { return visibility == VISIBLE; }
                        public boolean hasWindowFocus() { return focus; }
                        public void onWindowFocusChanged(boolean value) { focus=value; }
                        public void setOnClickListener(Consumer<View> action) { click=action; }
                        public void setFocusable(boolean value) {}
                        public void setClickable(boolean value) {}
                        public void setVisibility(int value) { visibility=value; }
                        public int getVisibility() { return visibility; }
                        public void cancelPendingInputEvents() { canceled=true; }
                        public void measure(int w, int h) { onMeasure(w,h); }
                        protected void onMeasure(int w,int h) { setMeasuredDimension(w,h); }
                        public void setMeasuredDimension(int w,int h){ width=w;height=h; }
                        public int getMeasuredWidth(){ return width; }
                        public int getMeasuredHeight(){ return height; }
                        public void layout(int l,int t,int r,int b) {
                            left=l;top=t;right=r;bottom=b;onLayout(true,l,t,r,b);
                        }
                        protected void onLayout(boolean changed,int l,int t,int r,int b) {}
                        public static class MeasureSpec {
                            public static final int EXACTLY=1, AT_MOST=2;
                            public static int getSize(int spec) { return spec; }
                            public static int makeMeasureSpec(int n,int mode) { return n; }
                        }
                    }""",
                "ViewGroup.java": """package android.view;
                    import java.util.ArrayList;
                    import android.content.Context;
                    public class ViewGroup extends View {
                        private final ArrayList<View> children = new ArrayList<>();
                        public ViewGroup(Context c) { super(c); }
                        public static class LayoutParams {
                            public static final int MATCH_PARENT=-1;
                            public LayoutParams(int w,int h) {}
                        }
                        public int getChildCount(){ return children.size(); }
                        public View getChildAt(int i){ return children.get(i); }
                        public int indexOfChild(View view){return children.indexOf(view);}
                        public void addView(View v,int w,int h){ addView(v,new LayoutParams(w,h)); }
                        public void addView(View v,LayoutParams lp){
                            if(v.parent!=null) throw new AssertionError("already parented");
                            children.add(v);v.parent=this;v.params=lp;
                        }
                        public void removeView(View v){ if(children.remove(v))v.parent=null; }
                        protected void onLayout(boolean changed,int l,int t,int r,int b) {}
                    }""",
                "WindowManager.java": """package android.view; public class WindowManager {
                    public static class LayoutParams {
                        public static final int FLAG_DIM_BEHIND=2;
                        public int width=319,height=371,flags=0;
                        public float dimAmount=.30f;
                    }
                }""",
                "Window.java": """package android.view;
                    import android.graphics.drawable.Drawable;
                    public class Window {
                        public ViewGroup content;
                        public Window(ViewGroup content){ this.content=content; }
                        private final WindowManager.LayoutParams params=new WindowManager.LayoutParams();
                        public ViewGroup getDecorView() { return content; }
                        public View findViewById(int id){ return content; }
                        public WindowManager.LayoutParams getAttributes(){ return params; }
                        public void setBackgroundDrawable(Drawable bg){ content.background=bg; }
                        public void addFlags(int bits){ params.flags|=bits; }
                        public void clearFlags(int bits){ params.flags&=~bits; }
                        public void setDimAmount(float amount){ params.dimAmount=amount; }
                        public void setLayout(int w,int h){ params.width=w;params.height=h; }
                    }""",
                "FrameLayout.java": """package android.widget;
                    public class FrameLayout extends android.view.ViewGroup {
                        public FrameLayout(android.content.Context c){ super(c); }
                        public static class LayoutParams extends android.view.ViewGroup.LayoutParams {
                            public LayoutParams(int w,int h){ super(w,h); }
                            public LayoutParams(int w,int h,int gravity){ super(w,h); }
                        }
                    }""",
                "GridView.java": """package android.widget; public class GridView extends android.view.View {
                    public GridView(android.content.Context c){ super(c); }
                    public int columns;
                    public void setNumColumns(int n){ columns=n; }
                    public int getNumColumns(){ return columns; }
                    public void setVerticalSpacing(int n){}
                    public void setHorizontalSpacing(int n){}
                    public void setPadding(int l,int t,int r,int b){}
                    public void setOverScrollMode(int mode){}
                }""",
                "TextView.java": """package android.widget; public class TextView extends android.view.View {
                    public TextView(android.content.Context c){ super(c); }
                    protected void onMeasure(int w,int h){ setMeasuredDimension(Math.min(w,150), Math.min(h,18)); }
                    public void setTextColor(int color){}
                    public void setText(int id){}
                    public void setTextSize(float sp){}
                    public void setGravity(int gravity){}
                }""",
                "Button.java": """package android.widget; public class Button extends TextView {
                    public Button(android.content.Context c,Object attrs,int style){ super(c); }
                    protected void onMeasure(int w,int h){ setMeasuredDimension(Math.min(w,100), Math.min(h,48)); }
                    public void setText(int id){}
                    public void setMinHeight(int n){}
                }""",
            }
            paths = []
            for name, source in sources.items():
                p = folder / name
                p.write_text(source)
                paths.append(p)
            probe = folder / "NewShortcutModalProbe.java"
            probe.write_text((ROOT / "tests/analysis/NewShortcutModalProbe.java.in").read_text())
            java = shutil.which("java")
            subprocess.run([java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            SRC / "NewShortcutBounds.java", SRC / "NewShortcutModal.java",
                            *paths, probe], check=True, timeout=30)
            subprocess.run([java, "-cp", tmp, "com.android.launcher3.NewShortcutModalProbe"],
                           check=True, timeout=20)
