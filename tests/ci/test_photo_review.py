"""Compile and exercise the production photo selection/editor route with Java host doubles."""

import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
SOURCES = ("PhotoActivity", "PhotoReviewDialog", "PhotoReviewSelection", "PhotoFilter",
           "PhotoOrientation")
DOUBLES = {
    "Context": """package android.content;
        public class Context {
            public Context getApplicationContext() { return this; }
            public String getString(int id, Object... values) { return Integer.toString(id); }
            public CharSequence getText(int id) { return getString(id); }
            public Resources getResources() { return new Resources(); }
            public static class Resources {
                public float density = 1;
                public Resources getDisplayMetrics() { return this; }
            }
        }""",
    "Activity": """package android.app;
        import android.content.*;
        import android.os.Bundle;
        import android.view.*;
        import java.util.concurrent.*;
        public class Activity extends Context {
            public static final int RESULT_OK = -1, RESULT_CANCELED = 0;
            public View content;
            public Intent sent;
            public int request;
            public boolean finished, destroyed;
            public final ContentResolver resolver = new ContentResolver();
            public final Window window = new Window();
            private final LinkedBlockingQueue<Runnable> ui = new LinkedBlockingQueue<>();
            protected void onCreate(Bundle state) {}
            protected void onDestroy() { destroyed = true; }
            protected void onSaveInstanceState(Bundle state) {}
            protected void onActivityResult(int code, int result, Intent intent) {}
            public void setContentView(View view) { content = view; }
            public void startActivityForResult(Intent value, int code) { sent = value; request = code; }
            public void runOnUiThread(Runnable event) { ui.add(event); }
            public void drain() throws Exception {
                Runnable event = ui.poll(5, TimeUnit.SECONDS);
                if (event == null) throw new AssertionError("missing UI completion");
                event.run();
            }
            public void finish() { finished = true; }
            public boolean isDestroyed() { return destroyed; }
            public boolean isFinishing() { return finished; }
            public Window getWindow() { return window; }
            public ContentResolver getContentResolver() { return resolver; }
            public java.io.File getCacheDir() { return new java.io.File("."); }
        }""",
    "ContentResolver": """package android.content;
        import android.net.Uri;
        import java.io.*;
        import java.util.*;
        import java.util.concurrent.*;
        public class ContentResolver {
            public final List<Uri> reads = new CopyOnWriteArrayList<>();
            public final List<Uri> writes = new CopyOnWriteArrayList<>();
            public Uri slow, failed;
            public final CountDownLatch entered = new CountDownLatch(1), release = new CountDownLatch(1);
            public InputStream openInputStream(Uri uri) throws IOException {
                reads.add(uri);
                if (uri.equals(slow)) {
                    entered.countDown();
                    for (;;) {
                        try {
                            if (!release.await(5, TimeUnit.SECONDS)) throw new IOException();
                            break;
                        } catch (InterruptedException ignored) { /* uncooperative test provider */ }
                    }
                }
                if (uri.equals(failed)) throw new IOException();
                return new ByteArrayInputStream(new byte[] {(byte) uri.hashCode()});
            }
            public OutputStream openOutputStream(Uri uri, String mode) {
                writes.add(uri); return new ByteArrayOutputStream();
            }
        }""",
    "Intent": """package android.content;
        import android.net.Uri;
        import java.util.*;
        public class Intent {
            public static final String ACTION_OPEN_DOCUMENT = "open", ACTION_CREATE_DOCUMENT = "copy",
                CATEGORY_OPENABLE = "openable", EXTRA_LOCAL_ONLY = "local", EXTRA_TITLE = "title",
                EXTRA_ALLOW_MULTIPLE = "multiple";
            public String action, type;
            public final Map<String,Object> extras = new HashMap<>();
            private Uri data;
            private ClipData clip;
            public Intent() {}
            public Intent(String action) { this.action = action; }
            public Intent setType(String value) { type = value; return this; }
            public Intent addCategory(String value) { return this; }
            public Intent putExtra(String name, Object value) { extras.put(name,value); return this; }
            public Uri getData() { return data; }
            public ClipData getClipData() { return clip; }
            public Intent setData(Uri value) { data = value; return this; }
            public Intent setClipData(ClipData value) { clip = value; return this; }
        }""",
    "ClipData": """package android.content;
        public class ClipData {
            private final android.net.Uri[] uris;
            public ClipData(android.net.Uri... uris) { this.uris = uris; }
            public int getItemCount() { return uris.length; }
            public Item getItemAt(int i) { return new Item(uris[i]); }
            public static class Item {
                private final android.net.Uri uri;
                public Item(android.net.Uri uri) { this.uri = uri; }
                public android.net.Uri getUri() { return uri; }
            }
        }""",
    "Uri": """package android.net;
        public class Uri {
            private final java.net.URI value;
            public Uri(String text) { value = java.net.URI.create(text); }
            public String getScheme() { return value.getScheme(); }
            public String getAuthority() { return value.getAuthority(); }
            @Override public int hashCode() { return value.hashCode(); }
            @Override public boolean equals(Object other) {
                return other instanceof Uri && value.equals(((Uri) other).value);
            }
        }""",
    "Bundle": """package android.os;
        public class Bundle {
            private final java.util.Map<String,Object> values = new java.util.HashMap<>();
            public void putString(String k,String v) { values.put(k,v); }
            public String getString(String k) { return (String) values.get(k); }
            public void putBoolean(String k,boolean v) { values.put(k,v); }
            public boolean getBoolean(String k) { return Boolean.TRUE.equals(values.get(k)); }
        }""",
    "Build": """package android.os;
        public class Build { public static class VERSION { public static int SDK_INT = 35; } }""",
    "MediaStore": """package android.provider;
        public class MediaStore {
            public static final String ACTION_PICK_IMAGES = "pick", EXTRA_PICK_IMAGES_MAX = "max";
        }""",
    "R": """package android;
        public class R { public static class string { public static final int cancel = 1; } }""",
    "WindowManager": """package android.view;
        public class WindowManager { public static class LayoutParams {
            public static final int FLAG_SECURE = 8192;
        } }""",
    "Window": """package android.view;
        public class Window { public int flags; public void addFlags(int value) { flags |= value; } }""",
    "View": """package android.view;
        import android.content.Context;
        import java.util.*;
        import java.util.function.Consumer;
        public class View {
            private final Context context;
            public final List<View> children = new ArrayList<>();
            public boolean enabled = true;
            public Consumer<View> click;
            public View(Context context) { this.context = context; }
            public Context getContext() { return context; }
            public void setPadding(int a, int b, int c, int d) {}
            public void setFitsSystemWindows(boolean fits) {}
            public void setContentDescription(CharSequence name) {}
            public void addView(View child, Object... params) { children.add(child); }
            public void setEnabled(boolean value) { enabled = value; }
            public void setOnClickListener(Consumer<View> value) { click = value; }
            public void tap() { if (enabled) click.accept(this); }
        }""",
    "TextView": """package android.widget;
        public class TextView extends android.view.View {
            public int id;
            public TextView(android.content.Context context) { super(context); }
            public void setText(int value) { id = value; }
            public void setText(CharSequence value) {}
        }""",
    "Button": """package android.widget;
        public class Button extends TextView { public Button(android.content.Context c) { super(c); } }""",
    "ImageView": """package android.widget;
        public class ImageView extends android.view.View {
            public android.graphics.Bitmap image;
            public ImageView(android.content.Context c) { super(c); }
            public enum ScaleType { FIT_CENTER }
            public void setScaleType(ScaleType style) {}
            public void setImageBitmap(android.graphics.Bitmap bitmap) { image = bitmap; }
            public void setAdjustViewBounds(boolean value) {}
            public void setMaxHeight(int value) {}
        }""",
    "LinearLayout": """package android.widget;
        public class LinearLayout extends android.view.View {
            public static final int VERTICAL = 1;
            public LinearLayout(android.content.Context c) { super(c); }
            public void setOrientation(int mode) {}
            public static class LayoutParams {
                public static final int MATCH_PARENT = -1, WRAP_CONTENT = -2;
                public LayoutParams(int width, int height, float weight) {}
            }
        }""",
    "ScrollView": """package android.widget;
        public class ScrollView extends android.view.View {
            public ScrollView(android.content.Context c) { super(c); }
        }""",
    "Toast": """package android.widget;
        public class Toast {
            public static final int LENGTH_LONG = 1;
            public static Toast makeText(android.content.Context c, int id, int length) {
                return new Toast();
            }
            public void show() {}
        }""",
    "AlertDialog": """package android.app;
        import android.content.Context;
        import android.view.*;
        import android.widget.Button;
        import java.util.function.*;
        public class AlertDialog {
            public static final int BUTTON_POSITIVE = -1;
            public static AlertDialog latest;
            public final Window window = new Window();
            public final Button positive;
            public View root;
            private Consumer<AlertDialog> dismissed;
            private boolean shown;
            AlertDialog(Context c) { positive = new Button(c); }
            public Button getButton(int which) { return positive; }
            public Window getWindow() { return window; }
            public void show() { latest = this; shown = true; }
            public boolean isShowing() { return shown; }
            public void dismiss() {
                if (!shown) return;
                shown = false;
                if (dismissed != null) dismissed.accept(this);
            }
            public static class Builder {
                private final Context context;
                private final AlertDialog dialog;
                public Builder(Context context) {
                    this.context = context;
                    dialog = new AlertDialog(context);
                }
                public Context getContext() { return context; }
                public Builder setTitle(int title) { return this; }
                public Builder setView(View view) { dialog.root = view; return this; }
                public Builder setPositiveButton(int id, BiConsumer<AlertDialog,Integer> ignored) {
                    return this;
                }
                public Builder setNegativeButton(int id, BiConsumer<AlertDialog,Integer> ignored) {
                    return this;
                }
                public Builder setOnDismissListener(Consumer<AlertDialog> value) {
                    dialog.dismissed = value; return this;
                }
                public AlertDialog create() { return dialog; }
            }
        }""",
    "Bitmap": """package android.graphics;
        public class Bitmap {
            public final int pixel;
            public Bitmap(int pixel) { this.pixel = pixel; }
            public enum Config { ARGB_8888 }
            public enum CompressFormat { PNG }
            public int getWidth() { return 1; }
            public int getHeight() { return 1; }
            public void getPixels(int[] out,int start,int stride,int x,int y,int w,int h) {
                out[0] = pixel;
            }
            public static Bitmap createBitmap(int[] pixels,int w,int h,Config config) {
                return new Bitmap(pixels[0]);
            }
            public static Bitmap createBitmap(Bitmap src,int x,int y,int w,int h,Matrix m,boolean f) {
                return src;
            }
            public boolean compress(CompressFormat type,int quality,java.io.OutputStream out) {
                return true;
            }
        }""",
    "BitmapFactory": """package android.graphics;
        public class BitmapFactory {
            public static class Options {
                public int outWidth,outHeight,inSampleSize;
                public boolean inJustDecodeBounds;
            }
            public static Bitmap decodeByteArray(byte[] data,int start,int size,Options opts) {
                opts.outWidth = opts.outHeight = 1;
                return opts.inJustDecodeBounds ? null : new Bitmap(0xffCC2000 | (data[0]&255));
            }
        }""",
    "Matrix": """package android.graphics;
        public class Matrix {
            public void preRotate(float angle) {}
            public void postScale(float x,float y) {}
        }""",
    "ExifInterface": """package android.media;
        public class ExifInterface {
            public static final String TAG_ORIENTATION = "Orientation";
            public ExifInterface(java.io.InputStream in) throws java.io.IOException {}
            public int getAttributeInt(String tag,int fallback) { return fallback; }
        }""",
    "DesktopTools": """package com.android.launcher3;
        final class DesktopTools {
            static boolean external(android.net.Uri uri) {
                return uri != null && "content".equals(uri.getScheme()) && uri.getAuthority() != null
                    && !uri.getAuthority().contains("@") && !"private".equals(uri.getAuthority())
                    && !"camera".equals(uri.getAuthority());
            }
        }""",
    "CameraProvider": """package com.android.launcher3;
        final class CameraProvider {
            static void discard(android.content.Context c, java.io.File f) {}
            static void reap(android.content.Context c, java.io.File f) {}
            static boolean revoke(android.content.Context c, String s) { return true; }
            static android.content.Intent request(android.app.Activity a,java.io.File f) {
                return new android.content.Intent();
            }
        }""",
    "CaptureFile": """package com.android.launcher3;
        final class CaptureFile {
            static java.io.File find(java.io.File dir,String s) throws java.io.IOException {
                return null;
            }
            static java.io.File create(java.io.File dir) throws java.io.IOException { return null; }
        }""",
    "SquareCropView": """package com.android.launcher3;
        final class SquareCropView {
            static android.app.AlertDialog open(android.app.Activity a,android.graphics.Bitmap b,
                    java.util.function.Consumer<android.graphics.Bitmap> apply,
                    java.util.function.Consumer<android.app.AlertDialog> dismissed) {
                return null;
            }
        }""",
}


class PhotoReview(unittest.TestCase):
    def test_picker_review_ownership(self):
        java = shutil.which("java")
        if java is None:
            self.skipTest("Photo review probe NOT_RUN: install a JDK 17+")
        sources = {name: (APP / f"{name}.java").read_text(encoding="utf-8") for name in SOURCES}
        refs = r"(?<!android\.)R\.string\.(\w+)"
        names = sorted(set(re.findall(refs, "\n".join(sources.values()))))
        ids = "package com.android.launcher3; public final class R { public static class string {"
        ids += "".join(f"public static final int {name} = {i};" for i, name in enumerate(names, 2))
        ids += "}}"
        probe = ROOT / "tests/analysis/PhotoReviewProbe.java.in"
        with tempfile.TemporaryDirectory(prefix="mimikko-photo-review-") as tmp:
            work = Path(tmp)
            files = {**sources, **DOUBLES}
            files["PhotoReviewProbe"] = probe.read_text(encoding="utf-8")
            for name, source in files.items():
                (work / f"{name}.java").write_text(source, encoding="utf-8")
            (work / "launcher").mkdir()
            (work / "launcher/R.java").write_text(ids, encoding="utf-8")
            for command in (
                [java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-encoding", "UTF-8",
                 "-d", ".", *sorted(str(p.relative_to(work)) for p in work.rglob("*.java"))],
                [java, "-cp", ".", "com.android.launcher3.PhotoReviewProbe"],
            ):
                result = subprocess.run(command, cwd=work, capture_output=True, text=True, timeout=45)
                self.assertEqual(result.returncode, 0, result.stderr)
