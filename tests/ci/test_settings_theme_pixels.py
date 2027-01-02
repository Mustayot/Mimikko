"""Exercise actual M202 image algorithms, with deterministic Android drawing signatures."""
from pathlib import Path
import shutil
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3"

PEERS = {
    "android/graphics/Bitmap.java": """package android.graphics;
        public class Bitmap {
            public enum Config { ARGB_8888 }
            public enum CompressFormat { JPEG }
            public final int w,h; public final int[] pixels;
            public static int[] lastRaster; public static float lastScale, lastX, lastY;
            public Bitmap(int w,int h,int[] data) { this.w=w; this.h=h; pixels=data.clone(); }
            public int getWidth(){return w;} public int getHeight(){return h;}
            public static Bitmap createBitmap(int w,int h,Config c){return new Bitmap(w,h,new int[w*h]);}
            public static Bitmap createBitmap(int[] p,int w,int h,Config c){return new Bitmap(w,h,p);}
            public boolean compress(CompressFormat f,int q,java.io.OutputStream out){return true;}
            public void getPixels(int[] p,int off,int stride,int x,int y,int w,int h) {
                for(int row=0;row<h;row++) System.arraycopy(pixels,(row+y)*this.w+x,p,off+row*stride,w);
            }
            public static Bitmap createScaledBitmap(Bitmap b,int w,int h,boolean filter) {
                int[] p=new int[w*h];
                for(int y=0;y<h;y++) for(int x=0;x<w;x++) p[y*w+x]=b.pixels[(y*b.h/h)*b.w+x*b.w/w];
                lastRaster=p.clone(); lastScale=(float)w/b.w; lastX=lastY=0;
                return new Bitmap(w,h,p);
            }
        }""",
    "android/graphics/BitmapFactory.java": """package android.graphics;
        public class BitmapFactory {
            public static class Options {public boolean inJustDecodeBounds; public int outWidth,outHeight; public String outMimeType;}
            // A synthetic already-selected encoded input maps to known test pixels;
            // this deliberately does not model JPEG codec behavior.
            public static final java.util.Map<Integer,Bitmap> samples=new java.util.HashMap<>();
            public static Bitmap decodeByteArray(byte[] b,int o,int n,Options p){
                Bitmap image=samples.get((int)b[o]); if(image==null)return null;
                p.outWidth=image.w;p.outHeight=image.h;p.outMimeType="image/jpeg"; return null;
            }
            public static Bitmap decodeByteArray(byte[] b,int o,int n){
                Bitmap image=samples.get((int)b[o]);
                return image==null?null:new Bitmap(image.w,image.h,image.pixels);
            }
        }""",
    "android/graphics/Paint.java": """package android.graphics;
        public class Paint {
            public static final int FILTER_BITMAP_FLAG=2;
            public int color=0xff000000; public int flags;
            public Paint(){} public Paint(int flags){this.flags=flags;}
            public void setColor(int c){color=c;}
            public void setAlpha(int a){color=(color&0x00ffffff)|(a<<24);}
            public void setFlags(int f){flags=f;}
        }""",
    "android/graphics/Rect.java": """package android.graphics;
        public class Rect {
            public int left,top,right,bottom;
            public Rect(){} public Rect(int l,int t,int r,int b){set(l,t,r,b);}
            public void set(int l,int t,int r,int b){left=l;top=t;right=r;bottom=b;}
            public int width(){return right-left;} public int height(){return bottom-top;}
            public boolean isEmpty(){return width()<=0||height()<=0;}
            public float exactCenterX(){return (left+right)*0.5f;}
            public float exactCenterY(){return (top+bottom)*0.5f;}
        }""",
    "android/graphics/RectF.java": """package android.graphics;
        public class RectF {public float left,top,right,bottom;
            public void set(float l,float t,float r,float b){left=l;top=t;right=r;bottom=b;}}""",
    "android/graphics/Canvas.java": """package android.graphics;
        import java.util.*;
        public class Canvas {
            public static class Draw {
                public final String kind; public final int color; public final float[] bounds;
                Draw(String kind,int color,float... bounds){this.kind=kind;this.color=color;this.bounds=bounds;}
            }
            public final List<Draw> draws=new ArrayList<>();
            private final Bitmap target; private float sx=1,sy=1,tx,ty;
            public Canvas(){target=null;} public Canvas(Bitmap b){target=b;}
            public void scale(float x,float y){sx*=x;sy*=y;}
            public void translate(float x,float y){tx+=x;ty+=y;}
            public void drawRect(Rect r,Paint p){draws.add(new Draw("rect",p.color,r.left,r.top,r.right,r.bottom));}
            public void drawBitmap(Bitmap b,Rect src,RectF dst,Paint p){
                draws.add(new Draw("bitmap",p.color,dst.left,dst.top,dst.right,dst.bottom));
            }
            public void drawBitmap(Bitmap b,Rect src,Rect dst,Paint p){
                draws.add(new Draw("bitmap",p.color,dst.left,dst.top,dst.right,dst.bottom));
            }
            // Deterministic nearest-sample stand-in; the tests verify actual transform
            // and feed those samples to an independent convolution. Never claim Skia pixels.
            public void drawBitmap(Bitmap b,float x,float y,Paint p){
                if(target==null)throw new AssertionError("no raster target");
                for(int row=0;row<target.h;row++) for(int col=0;col<target.w;col++){
                    int ax=Math.max(0,Math.min(b.w-1,(int)((col-tx)/sx-x)));
                    int ay=Math.max(0,Math.min(b.h-1,(int)((row-ty)/sy-y)));
                    target.pixels[row*target.w+col]=b.pixels[ay*b.w+ax];
                }
                Bitmap.lastRaster=target.pixels.clone(); Bitmap.lastScale=sx; Bitmap.lastX=tx; Bitmap.lastY=ty;
                if (p.flags != Paint.FILTER_BITMAP_FLAG) throw new AssertionError("original filtered scale lost");
            }
        }""",
    "android/graphics/ColorFilter.java": "package android.graphics; public class ColorFilter {}",
    "android/graphics/PixelFormat.java": "package android.graphics; public class PixelFormat {public static final int OPAQUE=-1;}",
    "android/graphics/drawable/Drawable.java": """package android.graphics.drawable;
        import android.graphics.*;
        public abstract class Drawable {
            private final Rect bounds=new Rect();
            public Rect getBounds(){return bounds;}
            public void setBounds(int l,int t,int r,int b){bounds.set(l,t,r,b);}
            public abstract void draw(Canvas c); public abstract void setAlpha(int a);
            public abstract void setColorFilter(ColorFilter f); public abstract int getOpacity();
        }""",
    "com/android/launcher3/ImagePeers.java": """package com.android.launcher3;
        import android.graphics.Bitmap;
        class SquareCrop {}
        class SquareCropView {static Bitmap copy(Bitmap b,SquareCrop c,int side){return b;}}
        class R { static class string {
            static final int settings_theme_preview_failed=1, settings_theme_forget_failed=2,
              settings_theme_apply_failed=3, settings_theme_image_failed=4;
        }}
    """,
}


@unittest.skipUnless(shutil.which("java"), "JDK required")
class SettingsThemePixelsTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.folder = tempfile.TemporaryDirectory()
        cls.work = Path(cls.folder.name)
        files = []
        for name, data in PEERS.items():
            path = cls.work / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(data, encoding="utf-8")
            files.append(path)
        probe = cls.work / "SettingsThemePixelsProbe.java"
        code = (ROOT / "tests/analysis/SettingsThemePixelsProbe.java.in").read_text(encoding="utf-8")
        panel = (SOURCE / "SettingsThemePanel.java").read_text(encoding="utf-8")
        def method(name):
            start = re.search(r"^    private (?:boolean|void) " + name + r"\(", panel, re.M)
            if not start:
                raise AssertionError(name)
            end = panel.index("\n    }", start.end()) + len("\n    }")
            return panel[start.start():end]
        code = code.replace("$PANEL_PIXEL_METHODS", "\n".join(method(name) for name in
            ("requestBlur", "drawPreview", "canApply", "updateApply", "applyCustom", "commit", "work")))
        probe.write_text(code, encoding="utf-8")
        run = subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                              "-source", "8", "-target", "8", "-Xlint:-options",
                              "-d", cls.work, SOURCE / "SettingsThemeImage.java", SOURCE / "SettingsTheme.java", probe, *files],
                             capture_output=True, text=True)
        if run.returncode:
            cls.folder.cleanup()
            raise AssertionError(run.stderr)

    @classmethod
    def tearDownClass(cls):
        cls.folder.cleanup()

    def run_probe(self, mode):
        run = subprocess.run(["java", "-cp", self.work, "com.android.launcher3.SettingsThemePixelsProbe", mode, str(self.work)],
                             capture_output=True, text=True, timeout=30)
        self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
        print(run.stdout.strip())

    def test_archived_shader_and_filter_contract(self):
        archive = ROOT / "archived/decoded"
        colors = (archive / "res/values/colors.xml").read_text()
        ids = (archive / "res/values/public.xml").read_text()
        toolkit = (archive / "smali_classes3/def/bic$f.smali").read_text()
        self.assertIn('<color name="jw">#ff191919</color>', colors)
        self.assertIn('<public type="color" name="jw" id="0x7f060189" />', ids)
        self.assertRegex(toolkit, r"skin_bg_shader_color:I = 0x7f060189")
        donor = ROOT / "reference/source"
        view = (donor / "com/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView.java").read_text()
        activity = (donor / "com/mimikko/user/function/skin/CustomSkinActivity.java").read_text()
        manager = (donor / "def/SkinManager.java").read_text()
        helper = (donor / "def/SkinProcessHelper.java").read_text()
        self.assertIn("this.dtg.setBackgroundAlpha(i + 51);", activity)
        self.assertIn("canvas.drawRect(rect, this.mPaint);", view)
        self.assertIn("paint.setAlpha(i);", helper)
        self.assertIn("skin_bg_shader_color", helper)
        self.assertIn("getSkinAlpha() + 51", helper)
        for expression in ("i <= 6", "i <= 12", "i <= 18", "i > 21",
                           "return 0.8f;", "return 0.6f;", "return 0.4f;", "0.2f"):
            self.assertIn(expression, manager)
        blur = (archive / "smali_classes3/def/bhx.smali").read_text()
        self.assertIn("float-to-int p2, p2", blur)
        self.assertIn("Paint;->setFlags(I)V", blur)
        self.assertIn("Canvas;->scale(FF)V", blur)
        self.assertIn("Ldef/bhz;->a", blur)
        self.assertIn("Ldef/bhy;->a", blur)
        stack = (archive / "smali_classes3/def/bhy.smali").read_text()
        self.assertIn("Math;->abs(I)I", stack)
        self.assertIn("div-int v18, v1, v10", stack)
        self.assertIn("const/high16 v28, -0x1000000", stack)

    def test_actual_editor_shader_direction(self):
        self.run_probe("shader")

    def test_actual_donor_scale_and_stack_kernel(self):
        self.run_probe("blur")

    def test_actual_pixel_preview_apply_reopen_and_retired_work(self):
        self.run_probe("journey")
