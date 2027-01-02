"""Compile and exercise the production photo selection/editor route with Java host doubles."""

import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
SOURCES = ("PhotoActivity", "PhotoSession", "PhotoReviewDialog", "PhotoReviewLoad",
           "PhotoAlbumPager", "PhotoReviewPager", "PhotoReviewSelection", "PhotoReviewImage", "PhotoReviewViewport", "PhotoFilter", "PhotoOrientation",
           "PhotoAlbumSelection", "CameraProvider", "CaptureFile", "FeedbackMediaReview", "FeedbackAlbumVisit", "FeedbackAlbumDialog")
DOUBLES = {
    "MotionEvent": """package android.view;
        public class MotionEvent {
            public static final int ACTION_DOWN=0, ACTION_UP=1, ACTION_MOVE=2, ACTION_CANCEL=3;
            public static final int ACTION_POINTER_DOWN=5, ACTION_POINTER_UP=6;
            private int action;
            private final int x, y, fingers, secondX, secondY, index;
            public MotionEvent(int action, int x, int y, int fingers) {
                this(action,x,y,fingers,0,x,y);
            }
            public MotionEvent(int action,int x,int y,int fingers,int index,int secondX,int secondY) {
                this.action=action; this.x=x; this.y=y; this.fingers=fingers;
                this.index=index; this.secondX=secondX; this.secondY=secondY;
            }
            public static MotionEvent obtain(MotionEvent e){ return new MotionEvent(e.action,e.x,e.y,e.fingers,e.index,e.secondX,e.secondY); }
            public void setAction(int a){ action=a; }
            public void recycle(){}
            public int getActionMasked(){ return action; }
            public int getPointerCount(){ return fingers; }
            public int getActionIndex(){ return index; }
            public float getX(int i){ return i==0 ? x : secondX; }
            public float getY(int i){ return i==0 ? y : secondY; }
            public float getX(){ return x; }
            public float getY(){ return y; }
        }""",
    "OverScroller": """package android.widget;
        // Two deterministic frames, not an Android physics model.
        public final class OverScroller {
            public static int starts;
            private int x, y, targetX, targetY, frame=2;
            public OverScroller(android.content.Context c) {}
            public void fling(int startX,int startY,int vx,int vy,int minX,int maxX,int minY,int maxY) {
                starts++; x=startX; y=startY; frame=0;
                targetX=Math.max(minX,Math.min(maxX,x+vx));
                targetY=Math.max(minY,Math.min(maxY,y+vy));
            }
            public boolean computeScrollOffset() {
                if(frame>=2) return false;
                if(frame++==0){ x=(x+targetX)/2; y=(y+targetY)/2; }
                else { x=targetX; y=targetY; }
                return true;
            }
            public int getCurrX(){return x;} public int getCurrY(){return y;}
            public void forceFinished(boolean b){if(b) frame=2;}
        }""",
    "ViewConfiguration": """package android.view;
        public class ViewConfiguration {
            public static ViewConfiguration get(android.content.Context c){ return new ViewConfiguration(); }
            public int getScaledPagingTouchSlop(){ return 18; }
        }""",
    "GestureDetector": """package android.view;
        public class GestureDetector {
            public static class SimpleOnGestureListener {
                public boolean onDown(MotionEvent e){ return false; }
                public boolean onDoubleTap(MotionEvent e){ return false; }
                public boolean onFling(MotionEvent down, MotionEvent up, float vx, float vy){return false;}
            }
            public static int nextVX, nextVY;
            private final SimpleOnGestureListener listener;
            public GestureDetector(android.content.Context c, SimpleOnGestureListener l) {listener=l;}
            public void setIsLongpressEnabled(boolean b) {}
            public boolean onTouchEvent(MotionEvent e){
                if(e.getActionMasked()!=MotionEvent.ACTION_UP) return false;
                int x=nextVX, y=nextVY; nextVX=nextVY=0;
                return (x!=0 || y!=0) && listener.onFling(null,e,x,y);
            }
        }""",
    "ScaleGestureDetector": """package android.view;
        public class ScaleGestureDetector {
            public static class SimpleOnScaleGestureListener {
                public boolean onScale(ScaleGestureDetector d){ return false; }
            }
            private final SimpleOnScaleGestureListener listener;
            public ScaleGestureDetector(android.content.Context c, SimpleOnScaleGestureListener l){ listener=l; }
            public void setQuickScaleEnabled(boolean b) {}
            public static float nextFactor = 2;
            public float getScaleFactor(){ float factor=nextFactor; nextFactor=2; return factor; }
            public float getFocusX(){ return 150; }
            public float getFocusY(){ return 100; }
            public boolean onTouchEvent(MotionEvent e){ return e.getActionMasked()==MotionEvent.ACTION_MOVE && e.getPointerCount()>1 && listener.onScale(this); }
        }""",
    "ValueAnimator": """package android.animation;
        public class ValueAnimator {
            private float from, to, value;
            public long duration;
            public static boolean holdNext;
            public static ValueAnimator started;
            private java.util.function.Consumer<ValueAnimator> listener;
            public static ValueAnimator ofFloat(float from, float to) {
                ValueAnimator v = new ValueAnimator(); v.from=from; v.to=to; return v;
            }
            public ValueAnimator setDuration(long ms){ duration=ms; return this; }
            public void addUpdateListener(java.util.function.Consumer<ValueAnimator> l){ listener=l; }
            public void cancel() {}
            public void start(){
                started=this;
                boolean hold=holdNext;
                holdNext=false;
                step(hold ? 0f : 1f);
            }
            public void step(float fraction){ value=from+(to-from)*fraction; listener.accept(this); }
            public Object getAnimatedValue(){ return value; }
        }""",
    "ColorDrawable": """package android.graphics.drawable;
        public class ColorDrawable extends Drawable {
            public final int color;
            public ColorDrawable(int value) { color = value; }
        }""",
    "Drawable": """package android.graphics.drawable;
        public class Drawable {
            public int getIntrinsicWidth(){ return 100; }
            public int getIntrinsicHeight(){ return 100; }
        }""",
    "Context": """package android.content;
        public class Context {
            public Context getApplicationContext() { return this; }
            public java.io.File getCacheDir() { return new java.io.File("."); }
            public final java.util.List<android.net.Uri> revoked = new java.util.ArrayList<>();
            public boolean denyRevocation;
            public void revokeUriPermission(android.net.Uri uri,int flags) {
                if (flags!=3) throw new AssertionError("camera widened grant");
                if (denyRevocation) throw new SecurityException("synthetic");
                revoked.add(uri);
            }
            public String getPackageName() { return "example.editor"; }
            public String getString(int id, Object... values) {
                return id + (values.length == 0 ? "" : java.util.Arrays.toString(values));
            }
            public int getColor(int id) { return id; }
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
            protected void onPause() {}
            protected void onResume() {}
            protected void onDestroy() { destroyed = true; }
            protected void onSaveInstanceState(Bundle state) {}
            protected void onActivityResult(int code, int result, Intent intent) {}
            public void setContentView(View view) { content = view; }
            public void startActivityForResult(Intent value, int code) { sent = value; request = code; }
            public void runOnUiThread(Runnable event) { ui.add(event); }
            public void drainUntil(java.util.function.BooleanSupplier ready) throws Exception {
                long end=System.nanoTime()+TimeUnit.SECONDS.toNanos(5);
                while(!ready.getAsBoolean()) {
                    Runnable event=ui.poll(Math.max(0,end-System.nanoTime()), TimeUnit.NANOSECONDS);
                    if(event==null) throw new AssertionError("missing selected UI completion");
                    event.run();
                }
            }
            public Runnable takeUi() throws Exception {
                Runnable event = ui.poll(5, TimeUnit.SECONDS);
                if (event == null) throw new AssertionError("missing UI completion");
                return event;
            }
            public void drain() throws Exception { takeUi().run(); }
            public void finish() { finished = true; }
            public boolean isDestroyed() { return destroyed; }
            public boolean isFinishing() { return finished; }
            public Window getWindow() { return window; }
            public ContentResolver getContentResolver() { return resolver; }
            public java.io.File getCacheDir() { return new java.io.File("."); }
        }""",
    "CancellationSignal": """package android.os;
        public class CancellationSignal {
            private boolean canceled;
            private Runnable listener;
            public synchronized void setOnCancelListener(Runnable value) {
                listener = value;
                if (canceled && value != null) value.run();
            }
            public synchronized void cancel() {
                if (canceled) return;
                canceled = true;
                if (listener != null) listener.run();
            }
        }""",
    "AssetFileDescriptor": """package android.content.res;
        import java.io.*;
        public class AssetFileDescriptor implements AutoCloseable {
            private final InputStream source;
            public AssetFileDescriptor(InputStream source) { this.source = source; }
            public InputStream createInputStream() { return source; }
            public void close() throws IOException { source.close(); }
        }""",
    "ContentResolver": """package android.content;
        import android.content.res.AssetFileDescriptor;
        import android.net.Uri;
        import android.os.CancellationSignal;
        import java.io.*;
        import java.util.*;
        import java.util.concurrent.*;
        public class ContentResolver {
            public final List<Uri> reads = new CopyOnWriteArrayList<>();
            public final List<Uri> writes = new CopyOnWriteArrayList<>();
            public final List<Integer> writtenPixels = new CopyOnWriteArrayList<>();
            public Uri slow, failed;
            public boolean slowOpen;
            public final CountDownLatch entered = new CountDownLatch(1);
            public final CountDownLatch cancelledOpen = new CountDownLatch(1);
            public final CountDownLatch closedStream = new CountDownLatch(1);
            private static void await(CountDownLatch latch) throws IOException {
                long deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(6);
                for (;;) {
                    try {
                        if (!latch.await(deadline - System.nanoTime(), TimeUnit.NANOSECONDS)) {
                            throw new AssertionError("fixture was not released by cancellation");
                        }
                        return;
                    } catch (InterruptedException ignored) {
                        // A thread interrupt alone must not pass the supported abort controls.
                    }
                }
            }
            public AssetFileDescriptor openAssetFileDescriptor(Uri uri, String mode,
                    CancellationSignal signal) throws IOException {
                if (!"r".equals(mode) || signal == null) throw new AssertionError("open contract");
                reads.add(uri);
                if (uri.equals(failed)) throw new IOException();
                if (uri.equals(slow) && slowOpen) {
                    signal.setOnCancelListener(cancelledOpen::countDown);
                    entered.countDown();
                    await(cancelledOpen);
                    throw new IOException("synthetic provider canceled open");
                }
                if (uri.equals(slow)) {
                    return new AssetFileDescriptor(new InputStream() {
                        @Override public int read() throws IOException {
                            entered.countDown();
                            await(closedStream);
                            throw new IOException("synthetic provider closed stream");
                        }
                        @Override public void close() { closedStream.countDown(); }
                    });
                }
                return new AssetFileDescriptor(
                        new ByteArrayInputStream(new byte[] {(byte) uri.hashCode()}));
            }
            public OutputStream openOutputStream(Uri uri, String mode) {
                writes.add(uri);
                return new OutputStream() {
                    public void write(int value) { writtenPixels.add(value); }
                };
            }
        }""",
    "Intent": """package android.content;
        import android.net.Uri;
        import java.util.*;
        public class Intent {
            public static final String ACTION_OPEN_DOCUMENT = "open", ACTION_CREATE_DOCUMENT = "copy",
                CATEGORY_OPENABLE = "openable", EXTRA_LOCAL_ONLY = "local", EXTRA_TITLE = "title",
                EXTRA_ALLOW_MULTIPLE = "multiple";
            public static final int FLAG_GRANT_READ_URI_PERMISSION=1, FLAG_GRANT_WRITE_URI_PERMISSION=2;
            public int flags;
            public Intent addFlags(int value) { flags|=value;return this; }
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
            public static ClipData newRawUri(String label,android.net.Uri uri) {return new ClipData(uri);}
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
            private final String text;
            public Uri(String text) { this.text = text; value = java.net.URI.create(text); }
            public String getScheme() { return value.getScheme(); }
            public static final class Builder {
                String s,a; final java.util.List<String> paths=new java.util.ArrayList<>();
                public Builder scheme(String value){s=value;return this;}
                public Builder authority(String value){a=value;return this;}
                public Builder appendPath(String value){paths.add(value);return this;}
                public Uri build(){return new Uri(s+"://"+a+"/"+String.join("/",paths));}
            }
            public String getAuthority() {
                return text.startsWith("content:///") ? "" : value.getAuthority();
            }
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
            public void putInt(String k,int v) { values.put(k,v); }
            public int getInt(String k) { return (Integer) values.getOrDefault(k,0); }
        }""",
    "Build": """package android.os;
        public class Build { public static class VERSION { public static int SDK_INT = 35; } }""",
    "MediaStore": """package android.provider;
        public class MediaStore {
            public static final String ACTION_PICK_IMAGES = "pick", EXTRA_PICK_IMAGES_MAX = "max",
                    ACTION_IMAGE_CAPTURE="capture", EXTRA_OUTPUT="output", ACTION_VIDEO_CAPTURE="video", EXTRA_SIZE_LIMIT="size", EXTRA_DURATION_LIMIT="duration";
        }""",
    "R": """package android;
        public class R { public static class string { public static final int cancel = 1; } }""",
    "WindowManager": """package android.view;
        public class WindowManager { public static class LayoutParams {
            public static final int FLAG_SECURE = 8192;
        } }""",
    "Window": """package android.view;
        public class Window {
            public int flags, width, height;
            public android.graphics.drawable.ColorDrawable background;
            public void setBackgroundDrawable(android.graphics.drawable.ColorDrawable value) { background = value; }
            public void setLayout(int w, int h) { width = w; height = h; }
            public final View decor = new View(new android.content.Context());
            public View getDecorView() { return decor; }
            public void addFlags(int value) { flags |= value; }
        }""",
    "ViewTreeObserver": """package android.view;
        public class ViewTreeObserver {
            public java.util.function.Consumer<Boolean> focus;
            public void addOnWindowFocusChangeListener(java.util.function.Consumer<Boolean> l) { focus = l; }
        }""",
    "View": """package android.view;
        import android.content.Context;
        import java.util.*;
        import java.util.function.Consumer;
        public class View {
            private final Context context;
            public final List<View> children = new ArrayList<>();
            public View parent;
            public View getParent(){ return parent==null ? this : parent; }
            public void requestDisallowInterceptTouchEvent(boolean b){ if(parent!=null)parent.requestDisallowInterceptTouchEvent(b); }
            public static final int VISIBLE = 0, GONE = 8;
            public int viewId, visibility = VISIBLE;
            public int top, bottom;
            public int desiredHeight() { return 0; }
            public void layoutHeight(int start, int height) { top = start; bottom = start + height; }
            public boolean enabled = true, focused = true, attached = true;
            public void setVisibility(int value) { visibility = value; }
            public boolean isAttachedToWindow() { return attached; }
            public boolean isEnabled() { return enabled; }
            public final ViewTreeObserver tree = new ViewTreeObserver();
            public ViewTreeObserver getViewTreeObserver() { return tree; }
            public boolean hasWindowFocus() { return focused; }
            public Consumer<View> click;
            private boolean pendingTap;
            public void postTap() { pendingTap = true; }
            public void deliverPostedTap() { if (pendingTap) { pendingTap = false; tap(); } }
            public void cancelPendingInputEvents() { pendingTap = false; }
            public void setPressed(boolean pressed) {}
            public boolean post(Runnable event){ ((android.app.Activity)context).runOnUiThread(event); return true; }
            public View(Context context) { this.context = context; }
            public static View inflate(Context context, int id, ViewGroup parent) {
                return com.android.launcher3.PhotoReviewProbe.inflate(context, id);
            }
            @SuppressWarnings("unchecked")
            public <T extends View> T findViewById(int id) {
                if (viewId == id) return (T)this;
                for (View child : children) {
                    T found = child.findViewById(id);
                    if (found != null) return found;
                }
                return null;
            }
            public Context getContext() { return context; }
            public void setPadding(int a, int b, int c, int d) {}
            public void setFitsSystemWindows(boolean fits) {}
            public void setContentDescription(CharSequence name) {}
            public void addView(View child, Object... params) { children.add(child); child.parent=this; }
            public void removeView(View child) { children.remove(child); child.parent=null; }
            public void removeAllViews(){for(View child:children)child.parent=null;children.clear();}
            public void setFocusable(boolean b){}
            public void setBackgroundColor(int color){}
            public void setEnabled(boolean value) { enabled = value; }
            public void setOnClickListener(Consumer<View> value) { click = value; }
            public void tap() { if (enabled) click.accept(this); }
        }""",
    "Canvas": "package android.graphics; public class Canvas {}",
    "ViewGroup": """package android.view;
        public class ViewGroup extends View {
            public ViewGroup(android.content.Context c) { super(c); }
            protected void dispatchDraw(android.graphics.Canvas canvas) {}
            public void redraw(){dispatchDraw(new android.graphics.Canvas());}
            public static class LayoutParams {
                public static final int MATCH_PARENT = -1, WRAP_CONTENT = -2;
                public final int width, height;
                public LayoutParams(int width, int height) { this.width = width; this.height = height; }
            }
        }""",
    "PagerAdapter": """package android.support.v4.view;
        import android.view.*;
        public abstract class PagerAdapter {
            public abstract int getCount();
            public abstract boolean isViewFromObject(View v,Object o);
            public abstract Object instantiateItem(ViewGroup parent,int pos);
            public abstract void destroyItem(ViewGroup parent,int pos,Object o);
        }""",
    "ViewPager": """package android.support.v4.view;
        import android.content.Context;
        import android.graphics.Canvas;
        import android.view.*;
        import java.util.*;
        public class ViewPager extends ViewGroup {
            private PagerAdapter adapter;
            private final Map<Integer,Object> pages=new TreeMap<>();
            private SimpleOnPageChangeListener listener;
            private int current, limit=1;
            private float down;
            public boolean disallowed, dragging;
            public int offset;
            public ViewPager(Context c){super(c);}
            public static class SimpleOnPageChangeListener {
                public void onPageSelected(int position){}
                public void onPageScrolled(int position,float fraction,int pixels){}
            }
            public void addOnPageChangeListener(SimpleOnPageChangeListener l){listener=l;}
            public void setOffscreenPageLimit(int n){limit=n;}
            public void setAdapter(PagerAdapter value){
                if(adapter!=null)for(Map.Entry<Integer,Object> p:pages.entrySet())
                    adapter.destroyItem(this,p.getKey(),p.getValue());
                pages.clear(); adapter=value;current=0;
                if(adapter!=null)populate();
            }
            private void populate(){
                for(int i=Math.max(0,current-limit);i<Math.min(adapter.getCount(),current+limit+1);i++)
                    if(!pages.containsKey(i))pages.put(i,adapter.instantiateItem(this,i));
                for(Iterator<Map.Entry<Integer,Object>> it=pages.entrySet().iterator();it.hasNext();){
                    Map.Entry<Integer,Object> p=it.next();
                    if(Math.abs(p.getKey()-current)>limit){adapter.destroyItem(this,p.getKey(),p.getValue());it.remove();}
                }
            }
            public void onWindowFocusChanged(boolean focused){this.focused=focused;}
            public int getCurrentItem(){return current;}
            public void setCurrentItem(int index,boolean smooth){
                if(adapter==null||index<0||index>=adapter.getCount()||index==current)return;
                current=index;populate();offset=0;
                if(listener!=null)listener.onPageSelected(index);
            }
            public View selectedView(){return viewAt(current);}
            public View viewAt(int index){
                for(View child:children) if(adapter.isViewFromObject(child,pages.get(index)))return child;
                throw new AssertionError("no mounted selected page");
            }
            public int desiredHeight(){return children.stream().mapToInt(View::desiredHeight).max().orElse(0);}
            public void layoutHeight(int top,int height){super.layoutHeight(top,height);for(View child:children)child.layoutHeight(top,height);}
            @Override public void requestDisallowInterceptTouchEvent(boolean b){disallowed=b;}
            public boolean onInterceptTouchEvent(MotionEvent e){
                if(e.getActionMasked()==MotionEvent.ACTION_DOWN){down=e.getX();dragging=false;disallowed=false;}
                return e.getActionMasked()==MotionEvent.ACTION_MOVE && !disallowed && Math.abs(e.getX()-down)>18;
            }
            public boolean onTouchEvent(MotionEvent e){
                switch(e.getActionMasked()){
                    case MotionEvent.ACTION_DOWN:down=e.getX();break;
                    case MotionEvent.ACTION_MOVE:dragging=true;offset=(int)(down-e.getX());
                        if(listener!=null)listener.onPageScrolled(current,Math.abs(offset)/300f,Math.abs(offset));break;
                    case MotionEvent.ACTION_UP:
                        if(dragging&&Math.abs(offset)>50)setCurrentItem(current+(offset>0?1:-1),true);
                        offset=0;dragging=false;break;
                    case MotionEvent.ACTION_CANCEL:offset=0;dragging=false;break;
                }
                return true;
            }
            public void redraw(){dispatchDraw(new Canvas());}
        }""",
    "FrameLayout": """package android.widget;
        public class FrameLayout extends android.view.ViewGroup {
            public FrameLayout(android.content.Context c) { super(c); }
            public static class LayoutParams extends android.view.ViewGroup.LayoutParams {
                public LayoutParams(int w,int h){super(w,h);}
                public LayoutParams(int w,int h,int gravity){super(w,h);}
            }
        }""",
    "TextView": """package android.widget;
        public class TextView extends android.view.View {
            public int id;
            public CharSequence text;
            public TextView(android.content.Context context) { super(context); }
            public void setText(int value) { id = value; text = getContext().getText(value); }
            public void setText(CharSequence value) { text = value; }
            public void setGravity(int value){}
            public void setTextColor(int value){}
        }""",
    "Button": """package android.widget;
        public class Button extends TextView { public Button(android.content.Context c) { super(c); } public void setAllCaps(boolean b){} }""",
    "CheckBox": """package android.widget;
        public class CheckBox extends Button {
            public boolean checked;
            public CheckBox(android.content.Context c) { super(c); }
            public void setChecked(boolean value) { checked = value; }
            @Override public void tap() {
                if (!enabled) return;
                checked = !checked;
                super.tap();
            }
        }""",
    "ImageView": """package android.widget;
        public class ImageView extends android.view.View {
            public android.graphics.Bitmap image;
            public int imageHeight = 1;
            @Override public int desiredHeight() { return image == null ? 0 : imageHeight; }
            public ImageView(android.content.Context c) { super(c); }
            public enum ScaleType { FIT_CENTER, MATRIX, CENTER_CROP }
            public int getWidth(){ return 300; }
            public int getHeight(){ return 200; }

            public boolean onTouchEvent(android.view.MotionEvent event){ return false; }
            public float renderScale;
            public void setImageMatrix(android.graphics.Matrix m) { renderScale=m.scaleX; }
            public void computeScroll() {}
            public void postInvalidateOnAnimation() {}
            protected void onDetachedFromWindow() {}
            protected void onSizeChanged(int w,int h,int oldw,int oldh) {}
            public android.graphics.drawable.Drawable getDrawable(){
                return image == null ? null : new android.graphics.drawable.Drawable();
            }
            public void setScaleType(ScaleType style) {}
            public void setImageBitmap(android.graphics.Bitmap bitmap) { image = bitmap; }
            public void setAdjustViewBounds(boolean value) {}
            public void setMaxHeight(int value) {}
        }""",
    "LinearLayout": """package android.widget;
        public class LinearLayout extends android.view.ViewGroup {
            public static final int VERTICAL = 1;
            public LinearLayout(android.content.Context c) { super(c); }
            public void setOrientation(int mode) {}
            public static class LayoutParams {
                public static final int MATCH_PARENT = -1, WRAP_CONTENT = -2;
                public LayoutParams(int width, int height, float weight) {}
                public LayoutParams(int width, int height) {}
            }
        }""",
    "ScrollView": """package android.widget;
        public class ScrollView extends android.view.View {
            public ScrollView(android.content.Context c) { super(c); }
        }""",
    "Gravity": "package android.view; public final class Gravity { public static final int CENTER=1,BOTTOM=2,END=4; }",
    "PopupMenu": """package android.widget;
        import android.content.Context;
        import android.view.View;
        import java.util.*;
        public class PopupMenu {
            public static PopupMenu latest;
            public boolean showing;
            private final Menu menu=new Menu();
            private java.util.function.Consumer<PopupMenu> dismissed;
            private java.util.function.Predicate<Item> clicked;
            public PopupMenu(Context context, View anchor){}
            public Menu getMenu(){return menu;}
            public static class Item {final int id;Item(int id){this.id=id;}public int getItemId(){return id;}}
            public static class Menu {
                final Map<Integer,Item> values=new LinkedHashMap<>();
                public void add(int group,int id,int order,int label){values.put(id,new Item(id));}
            }
            public void setOnDismissListener(java.util.function.Consumer<PopupMenu> value){dismissed=value;}
            public void setOnMenuItemClickListener(java.util.function.Predicate<Item> value){clicked=value;}
            public void show(){showing=true;latest=this;}
            public void dismiss(){if(showing){showing=false;if(dismissed!=null)dismissed.accept(this);}}
            public boolean choose(int id){boolean result=showing&&clicked.test(menu.values.get(id));dismiss();return result;}
        }""",
    "Toast": """package android.widget;
        public class Toast {
            public static final int LENGTH_LONG = 1, LENGTH_SHORT = 0;
            public static CharSequence lastText;
            public static Toast makeText(android.content.Context c, int id, int length) {
                return makeText(c, c.getText(id), length);
            }
            public static Toast makeText(android.content.Context c, CharSequence text, int length) {
                lastText = text;
                return new Toast();
            }
            public void show() {}
        }""",
    "Dialog": """package android.app;
        import android.content.Context;
        import android.view.*;
        import java.util.function.Consumer;
        public class Dialog {
            public static Dialog latest;
            public final Window window = new Window();
            public final int theme;
            private final Context context;
            public View root;
            public boolean cancelOutside = true, secureAtShow;
            public int heightAtShow;
            public ViewGroup.LayoutParams contentParams;
            private Consumer<Dialog> dismissed;
            private boolean shown;
            public Dialog(Context c, int theme) { this.context = c; this.theme = theme; }
            public Context getContext() { return context; }
            public void setCanceledOnTouchOutside(boolean value) { cancelOutside = value; }
            public Window getWindow() { return window; }
            public void setContentView(int layout) {
                if ((window.flags & WindowManager.LayoutParams.FLAG_SECURE) == 0) throw new AssertionError("private review inflated before FLAG_SECURE");
                setContentView(View.inflate(context, layout, null), new ViewGroup.LayoutParams(-1,-1));
            }
            public <T extends View> T findViewById(int id) { return root.findViewById(id); }
            public void setContentView(View content, ViewGroup.LayoutParams params) {
                root = content;
                contentParams = params;
            }
            public void show() {
                secureAtShow = (window.flags & WindowManager.LayoutParams.FLAG_SECURE) != 0;
                heightAtShow = window.height;
                latest = this;
                shown = true;
            }
            public void layoutContent(int usableHeight) {
                // Stock custom panel propagates AT_MOST; direct MATCH_PARENT gets EXACTLY.
                int height = contentParams != null && contentParams.height == ViewGroup.LayoutParams.MATCH_PARENT
                        && window.height == ViewGroup.LayoutParams.MATCH_PARENT
                        ? usableHeight : Math.min(root.desiredHeight(), usableHeight);
                root.layoutHeight(0, height);
            }
            public void setOnDismissListener(Consumer<Dialog> value) { dismissed = value; }
            public boolean isShowing() { return shown; }
            public void onBackPressed() { dismiss(); }
            public void dismiss() {
                if (!shown) return;
                shown = false;
                if (dismissed != null) dismissed.accept(this);
            }
        }""",
    "AlertDialog": """package android.app;
        import android.content.Context;
        import android.view.*;
        import android.widget.Button;
        import java.util.function.*;
        public class AlertDialog extends Dialog {
            public static final int BUTTON_POSITIVE = -1;
            public static AlertDialog latest;
            public final Button positive;
            AlertDialog(Context c) { super(c, 0); positive = new Button(c); }
            public Button getButton(int which) { return positive; }
            @Override public void show() { super.show(); latest = this; }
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
                public Builder setPositiveButton(int id, BiConsumer<AlertDialog,Integer> click) {
                    if (click != null) dialog.positive.setOnClickListener(v -> {
                        click.accept(dialog, BUTTON_POSITIVE);
                        dialog.dismiss();
                    });
                    return this;
                }
                public Builder setNegativeButton(int id, BiConsumer<AlertDialog,Integer> ignored) {
                    return this;
                }
                public Builder setOnDismissListener(Consumer<Dialog> value) {
                    dialog.setOnDismissListener(value); return this;
                }
                public AlertDialog create() { return dialog; }
            }
        }""",
    "Bitmap": """package android.graphics;
        public class Bitmap {
            public final int pixel;
            private boolean recycled;
            public Bitmap(int pixel) { this.pixel = pixel; }
            public void recycle() { recycled = true; }
            public enum Config { ARGB_8888 }
            public enum CompressFormat { PNG }
            public int getWidth() { return 1; }
            public int getHeight() { return 1; }
            public void getPixels(int[] out,int start,int stride,int x,int y,int w,int h) {
                if (recycled) throw new IllegalStateException("recycled image reused");
                out[0] = pixel;
            }
            public static Bitmap createBitmap(int[] pixels,int w,int h,Config config) {
                return new Bitmap(pixels[0]);
            }
            public static Bitmap createBitmap(Bitmap src,int x,int y,int w,int h,Matrix m,boolean f) {
                return src;
            }
            public boolean compress(CompressFormat type,int quality,java.io.OutputStream out) {
                try { out.write(pixel); return true; }
                catch (java.io.IOException failed) { return false; }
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
            public float scaleX;
            public void setScale(float x,float y) { scaleX=x; }
            public void postTranslate(float x,float y) {}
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
    "BuildConfig": """package com.android.launcher3;
        final class BuildConfig { static final String APPLICATION_ID="example.editor"; }""",
    "FileProvider": """package android.support.v4.content;
        public class FileProvider {
            public static android.net.Uri getUriForFile(android.content.Context context,String authority,
                                                        java.io.File file) {
                return new android.net.Uri.Builder().scheme("content").authority(authority)
                        .appendPath("shot").appendPath(file.getName()).build();
            }
        }""",
    "SystemClock": """package android.os;
        public final class SystemClock {
            public static volatile long now=1000;
            public static long elapsedRealtime() { return now; }
        }""",
    "PhotoAlbumInfo": """package com.android.launcher3;
        final class PhotoAlbumInfo {
            static android.net.Uri revoked;
            static boolean granted(android.app.Activity owner, android.net.Uri item) {
                return !item.equals(revoked);
            }
        }""",
    "FeedbackDraftActivity": """package com.android.launcher3;
        import android.app.Activity;
        import android.net.Uri;
        final class FeedbackDraftActivity extends Activity {
            FeedbackMediaReview active;
            FeedbackAlbumDialog album;
            FeedbackAlbumVisit.Source requested;
            Uri previewTarget;
            int previews, finishes, cancellations, denials;
            Uri revoked, offeredCapture;
            boolean ownsAlbum(FeedbackAlbumDialog sender){return sender==album&&sender.window.isShowing();}
            boolean albumGrants(FeedbackAlbumVisit visit){return album!=null&&album.visit==visit&&visit.allGranted(this::attachmentAvailable);}
            void albumDenied(FeedbackAlbumDialog sender){if(ownsAlbum(sender)){denials++;retireAlbum(sender);}}
            void albumCancel(FeedbackAlbumDialog sender){if(ownsAlbum(sender)){cancellations++;retireAlbum(sender);}}
            void albumSource(FeedbackAlbumDialog sender,FeedbackAlbumVisit.Source source){if(ownsAlbum(sender)){requested=source;retireAlbum(sender);}}
            void albumPreview(FeedbackAlbumDialog sender,Uri item){if(ownsAlbum(sender)){previewTarget=item;previews++;}}
            void albumFinish(FeedbackAlbumDialog sender){if(ownsAlbum(sender))finishes++;}
            void retireAlbum(FeedbackAlbumDialog sender){if(album==sender){album=null;sender.release();sender.window.dismiss();}}
            boolean ownsReview(FeedbackMediaReview review) {
                return review==active && !isFinishing() && !isDestroyed();
            }
            boolean wholeVisitDenied;
            boolean reviewAlbumGranted(FeedbackMediaReview review) {return ownsReview(review)&&!wholeVisitDenied;}
            boolean attachmentAvailable(Uri item) {
                return item!=null && (item.equals(offeredCapture) || (album!=null && album.visit.captured(item))
                        || ("content".equals(item.getScheme()) && !item.equals(revoked)));
            }
        }""",
    "PhotoAlbumDialog": """package com.android.launcher3;
        final class PhotoAlbumDialog {
            final java.util.List<android.net.Uri> items;
            final java.util.function.Consumer<java.util.List<android.net.Uri>> review;
            final java.util.function.Consumer<PhotoAlbumDialog> dismissed;
            boolean visible, closed;
            int returns;
            PhotoAlbumDialog(android.app.Activity owner, java.util.List<android.net.Uri> items,
                    java.util.function.Consumer<java.util.List<android.net.Uri>> review,
                    java.util.function.Consumer<PhotoAlbumDialog> dismissed) {
                this.items = items;
                this.review = review;
                this.dismissed = dismissed;
            }
            void show() { if (!closed) visible = true; }
            void finish() {
                if (!visible || closed) return;
                visible = false;
                review.accept(items);
            }
            void resume() { if (!closed) { visible = true; returns++; } }
            void setOwnerForeground(boolean active) {}
            void close() {
                if (closed) return;
                closed = true; visible = false; dismissed.accept(this);
            }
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
    def test_album_stage_follows_original_fixed_preview_hierarchy(self):
        a = "{http://schemas.android.com/apk/res/android}"
        res = ROOT / "app/src/main/res"
        donor = ROOT / "archived/decoded/res"
        original = ET.parse(donor / "layout/cd.xml").getroot()
        self.assertTrue(list(original)[0].tag.endswith("FixViewPager"))
        self.assertEqual("true", list(original)[1].get(a + "layout_alignParentTop"))
        self.assertEqual("true", list(original)[2].get(a + "layout_alignParentBottom"))
        self.assertEqual("@string/cc", ET.parse(donor / "menu/c.xml").find("item").get(a + "title"))

        screen = ET.parse(res / "layout/photo_album_review.xml").getroot()
        style = ET.parse(res / "values/photo_album_review_page.xml").find("style[@name='PhotoAlbumReviewPage']")
        self.assertEqual("@android:style/Theme.Material.NoActionBar", style.get("parent"))
        self.assertEqual("false", style.findtext("item[@name='android:windowIsFloating']"))
        self.assertEqual("match_parent", screen.get(a + "layout_width"))
        self.assertEqual("match_parent", screen.get(a + "layout_height"))
        self.assertEqual("FrameLayout", screen.tag)
        self.assertIsNone(screen.find(".//ScrollView"))
        viewport, top, bottom = list(screen)
        self.assertEqual("@+id/photo_album_review_viewport", viewport.get(a + "id"))
        self.assertEqual("match_parent", viewport.get(a + "layout_height"))
        self.assertEqual("top", top.get(a + "layout_gravity"))
        self.assertEqual("bottom", bottom.get(a + "layout_gravity"))
        for key in ("back", "position", "finish"):
            self.assertIsNotNone(top.find(f".//*[@{a}id='@+id/photo_album_review_{key}']"))
        for key in ("checked", "status"):
            self.assertIsNotNone(bottom.find(f".//*[@{a}id='@+id/photo_album_review_{key}']"))
        legacy_stage = ET.parse(donor / "values/colors.xml").findtext("color[@name='a1']")
        self.assertEqual("@color/photo_crop_stage", screen.get(a + "background"))
        candidate_stage = ET.parse(res / "values/photo_crop.xml").findtext("color[@name='photo_crop_stage']")
        self.assertEqual(legacy_stage, candidate_stage)
        for locale in ("values", "values-zh-rCN"):
            strings = ET.parse(res / locale / "photo_album.xml")
            for key in ("position", "done"):
                format_string = strings.findtext(f"string[@name='photo_album_review_{key}']")
                self.assertIn("%1$d", format_string)
                self.assertIn("%2$d", format_string)

    def test_picker_review_ownership(self):
        java = shutil.which("java")
        if java is None:
            self.skipTest("Photo review probe NOT_RUN: install a JDK 17+")
        sources = {name: (APP / f"{name}.java").read_text(encoding="utf-8") for name in SOURCES}
        # The mixed-poster codec is exercised separately; compile its actual pure
        # formatter here without opening a media descriptor or starting playback.
        poster = (APP / "FeedbackVideoPoster.java").read_text(encoding="utf-8")
        sources["FeedbackVideoPoster"] = ("package com.android.launcher3; import java.util.Locale; "
                "final class FeedbackVideoPoster {" + poster[poster.index("    static String time("):])
        probe = ROOT / "tests/analysis/PhotoReviewProbe.java.in"
        input_source = "\n".join([*sources.values(), probe.read_text(encoding="utf-8")])
        ids = "package com.android.launcher3; public final class R {"
        for kind in ("string", "id", "layout", "color", "style"):
            names = sorted(set(re.findall(rf"(?<!android\.)R\.{kind}\.(\w+)", input_source)))
            ids += f"public static class {kind} {{"
            ids += "".join(f"public static final int {name} = {i};" for i, name in enumerate(names, 2))
            ids += "}"
        ids += "}"
        with tempfile.TemporaryDirectory(prefix="mimikko-photo-review-") as tmp:
            work = Path(tmp)
            files = {**sources, **DOUBLES}
            files["PhotoReviewProbe"] = probe.read_text(encoding="utf-8")
            for name, source in files.items():
                (work / f"{name}.java").write_text(source, encoding="utf-8")
            (work / "launcher").mkdir()
            (work / "launcher/R.java").write_text(ids, encoding="utf-8")
            for command in (
                [java, "-m", "jdk.compiler/com.sun.tools.javac.Main", "-encoding", "UTF-8", "-source", "8", "-target", "8", "-Xlint:-options",
                 "-d", ".", *sorted(str(p.relative_to(work)) for p in work.rglob("*.java"))],
                [java, "-cp", ".", "com.android.launcher3.PhotoReviewProbe"],
            ):
                result = subprocess.run(command, cwd=work, capture_output=True, text=True, timeout=45)
                self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("Album direct host mount: 752dp for loading, unavailable, tiny and normal", result.stdout)
            self.assertIn("M301 pinch from zoom through fit and rebound passed", result.stdout)
            self.assertIn("M301 native pager adapter/edge, selection and revoked-neighbour controls passed", result.stdout)
            self.assertIn("M301 revoked neighbour resumes opposite page before native turn", result.stdout)
            self.assertIn("M207 mixed native pager, transform and exact draft receipt controls passed", result.stdout)
            self.assertIn("M207 donor offscreen thresholds 3/4/5 retain transforms and securely retire", result.stdout)
            self.assertIn("M207 actual secure Album grid and popup controls passed", result.stdout)


class GalleryGesturesTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_fit_zoom_pan_and_page_ownership(self):
        with tempfile.TemporaryDirectory() as tmp:
            source = Path(tmp, "PhotoReviewViewportProbe.java")
            source.write_bytes((ROOT / "tests/analysis/PhotoReviewViewportProbe.java.in").read_bytes())
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            APP / "PhotoReviewViewport.java", source], check=True)
            subprocess.run(["java", "-cp", tmp, "com.android.launcher3.PhotoReviewViewportProbe"], check=True)
