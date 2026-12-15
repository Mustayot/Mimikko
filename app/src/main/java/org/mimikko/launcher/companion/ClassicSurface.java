package org.mimikko.launcher.companion;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.SurfaceTexture;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.view.MotionEvent;
import android.view.TextureView;
import android.view.View;
import android.view.ViewConfiguration;

import java.util.function.Consumer;

import javax.microedition.khronos.opengles.GL10;

/** A qualified binding provides a new, context-local model for each surface lifetime. */
@SuppressLint("ViewConstructor")
final class ClassicSurface extends TextureView implements ClassicHomePlayback.PreparedSurface,
        TextureView.SurfaceTextureListener {
    interface Model {
        void load(GL10 gl, ClassicPack pack);
        void idle();
        void lip(String key, long start);
        void body(String key, int fadeIn, int fadeOut, long start);
        ClassicFrame draw(int width, int height);
        void release();
    }

    interface Factory { Model create(); }

    private static final class Graphics {
        static final Handler WORK = worker();
        static final Handler UI = new Handler(Looper.getMainLooper());
        static final ClassicRenderLoop LOOP = new ClassicRenderLoop(new ClassicRenderLoop.Queue() {
            @Override public void post(Runnable work) { WORK.post(work); }
            @Override public void nextFrame(Runnable work) { WORK.postDelayed(work, 16); }
        }, UI::post);

        private static Handler worker() {
            HandlerThread thread = new HandlerThread("ClassicGL");
            thread.start();
            return new Handler(thread.getLooper());
        }
    }

    private final ClassicPack pack;
    private final Factory factory;
    private final Runnable failed;
    private final int slop;
    private ClassicHomePlayback playback;
    private ClassicPerformer.Presentation target;
    private SurfaceTexture texture;
    private int width, height;
    private boolean released;
    private Consumer<ClassicRenderLoop.Scene> body;
    private Consumer<ClassicRenderLoop.Scene> lip;
    private ClassicPerformer.Presentation down;
    private float startX, startY;
    private final Runnable hold = () -> {
        if (down != null && down == target && playback != null) playback.hold();
        down = null;
    };

    ClassicSurface(Context context, ClassicPack pack, Factory factory, Runnable failed) {
        super(context);
        this.pack = pack;
        this.factory = factory;
        this.failed = failed;
        slop = ViewConfiguration.get(context).getScaledTouchSlop();
        setOpaque(false);
        setSurfaceTextureListener(this);
    }

    @Override public View view() { return this; }
    @Override public ClassicPack pack() { return pack; }
    @Override public void bind(ClassicHomePlayback owner) { playback = owner; }

    private void open() {
        if (released || texture == null || target == null || width < 1 || height < 1) return;
        Graphics.LOOP.start(target, new Scene(texture, width, height), failed);
        if (body != null) Graphics.LOOP.command(target, body);
        if (lip != null) Graphics.LOOP.command(target, lip);
    }

    private void stop() {
        cancelGesture();
        if (target != null) Graphics.LOOP.stop(target);
    }

    @Override public void resume(ClassicPerformer.Presentation presentation) {
        if (released) throw new IllegalStateException("Released surface");
        target = presentation;
        open();
    }

    @Override public void pause() {
        stop();
        target = null;
        body = null;
        lip = null;
    }

    @Override public void release() {
        if (released) return;
        released = true;
        pause();
        playback = null;
    }

    @Override public void idle() {
        body = ClassicRenderLoop.Scene::idle;
        lip = null;
        Graphics.LOOP.command(target, body);
    }

    @Override public void body(String key, int in, int out, long start) {
        body = scene -> scene.body(key, in, out, start);
        Graphics.LOOP.command(target, body);
    }

    @Override public void lip(String key, long start) {
        lip = scene -> scene.lip(key, start);
        Graphics.LOOP.command(target, lip);
    }

    @Override public void onSurfaceTextureAvailable(SurfaceTexture surface, int w, int h) {
        texture = surface;
        width = w;
        height = h;
        open();
    }

    @Override public void onSurfaceTextureSizeChanged(SurfaceTexture surface, int w, int h) {
        if (surface != texture) return;
        stop();
        width = w;
        height = h;
        open();
    }

    @Override public boolean onSurfaceTextureDestroyed(SurfaceTexture surface) {
        if (surface == texture) {
            stop();
            texture = null;
        }
        // Do not let TextureView release while EGL still owns the native window.
        Graphics.WORK.post(surface::release);
        return false;
    }

    @Override public void onSurfaceTextureUpdated(SurfaceTexture surface) {}

    private void cancelGesture() {
        removeCallbacks(hold);
        down = null;
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        float x = event.getX(), y = event.getY();
        if (playback == null || !playback.touchable() || target == null) {
            cancelGesture();
            return false;
        }
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                cancelGesture();
                if (!target.acceptsTap(x, y)) return false;
                down = target;
                startX = x;
                startY = y;
                postDelayed(hold, ViewConfiguration.getLongPressTimeout());
                break;
            case MotionEvent.ACTION_MOVE:
                if (Math.hypot(x - startX, y - startY) > slop) cancelGesture();
                break;
            case MotionEvent.ACTION_UP:
                ClassicPerformer.Presentation origin = down;
                cancelGesture();
                if (origin == target && Math.hypot(x - startX, y - startY) <= slop
                        && playback.hit(origin, ClassicHitAreas.TAP, x, y)) performClick();
                break;
            default:
                cancelGesture();
        }
        return true;
    }

    @Override public boolean performClick() { return super.performClick(); }

    private final class Scene implements ClassicRenderLoop.Scene {
        private final SurfaceTexture surface;
        private final int w, h;
        private ClassicGlWindow window;
        private Model model;

        Scene(SurfaceTexture surface, int w, int h) {
            this.surface = surface;
            this.w = w;
            this.h = h;
        }

        @Override public void open() {
            window = new ClassicGlWindow();
            GL10 gl = window.open(surface);
            model = factory.create();
            model.load(gl, pack);
        }

        @Override public ClassicFrame draw() {
            ClassicFrame result = model.draw(w, h);
            window.swap();
            return result;
        }

        @Override public void idle() { model.idle(); }
        @Override public void lip(String key, long start) { model.lip(key, start); }
        @Override public void body(String key, int in, int out, long start) {
            model.body(key, in, out, start);
        }

        @Override public void close() {
            try {
                if (model != null) model.release();
            } finally {
                if (window != null) window.close();
            }
        }
    }
}
