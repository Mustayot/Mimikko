package org.mimikko.launcher.companion;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.SurfaceTexture;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.TextureView;
import android.view.View;
import android.view.ViewConfiguration;

import org.mimikko.launcher.companion.ClassicPositionInput.LookPoint;

import java.nio.ByteBuffer;
import java.util.function.BooleanSupplier;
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
        // A backend without a blend queue must not replay an interrupted motion as current.
        default void fadingBody(String key, int in, int out, long start, long interrupted) {}
        default void look(boolean tracking, float px, float py, int width, int height) {}
        default void position(ClassicGaze.View current) {}
        default void tilt(float degrees) {}
        ClassicFrame draw(int width, int height);
        void release();
    }

    interface Factory { Model create(); }

    private static final class Graphics {
        static final Handler WORK = worker();
        static final Handler UI = new Handler(Looper.getMainLooper());
        static final ClassicRenderLoop LOOP = new ClassicRenderLoop(new ClassicRenderLoop.Queue() {
            @Override public void post(Runnable work) { WORK.post(work); }
            @Override public long nowMillis() { return System.nanoTime() / 1_000_000L; }
            @Override public void nextFrame(Runnable work, long delayMillis) {
                WORK.postDelayed(work, delayMillis);
            }
        }, UI::post);

        private static Handler worker() {
            HandlerThread thread = new HandlerThread("ClassicGL");
            thread.start();
            return new Handler(thread.getLooper());
        }
    }

    private final ClassicPack pack;
    private final Factory factory;
    private final Consumer<BooleanSupplier> failed;
    private final ClassicPositionInput position;
    private final Runnable foregroundPositionReset;
    private final int slop;
    private final GestureDetector taps;
    private ClassicHomePlayback playback;
    private ClassicPerformer.Presentation target;
    private SurfaceTexture texture;
    private Scene trackingScene;
    private boolean openedScene;
    private int width, height;
    private boolean released;
    private Consumer<BooleanSupplier> workspaceWindow;
    private boolean workspaceTouchObserved;
    private volatile boolean holdPresentation;
    private final ClassicMotionState motion = new ClassicMotionState();
    private ClassicGesture stroke;
    private ClassicGesture.Hit singleTap;
    private long tapDownTime;
    private long strokeDownTime;
    private boolean doubleTap;
    private int pointer;
    private final Runnable hold = () -> {
        if (stroke != null && stroke.mayHold() && playback != null && playback.touchable()) {
            stroke.cancel();
            clearLook();
            playback.hold();
        }
    };

    ClassicSurface(Context context, ClassicPack pack, Factory factory,
            Consumer<BooleanSupplier> failed) {
        this(context, pack, factory, failed, null);
    }

    enum Placement { HOME, FOREGROUND }

    ClassicSurface(Context context, ClassicPack pack, Factory factory,
            Consumer<BooleanSupplier> failed, ClassicGaze.View homeView) {
        this(context, pack, factory, failed, homeView, Placement.HOME);
    }

    ClassicSurface(Context context, ClassicPack pack, Factory factory,
            Consumer<BooleanSupplier> failed, ClassicGaze.View viewport, Placement placement) {
        super(context);
        if (ClassicPosition.movable(viewport)) {
            SharedPreferences preferences = CompanionVoiceControls.preferences(context);
            position = placement == Placement.FOREGROUND
                    ? ClassicPositionInput.foreground(preferences, viewport, pack.variant.appearance.servant)
                    : ClassicPositionInput.home(preferences, viewport, pack.variant.appearance.servant);
        } else {
            position = null;
        }
        foregroundPositionReset = position != null && placement == Placement.FOREGROUND
                ? position.resetAction(pack.foregroundResetView) : null;
        this.pack = pack;
        this.factory = factory;
        this.failed = failed;
        slop = ViewConfiguration.get(context).getScaledTouchSlop();
        taps = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() {
            @Override public boolean onDown(MotionEvent event) { return true; }

            @Override public boolean onDoubleTap(MotionEvent event) {
                singleTap = null;
                doubleTap = true;
                return true;
            }

            @Override public boolean onSingleTapConfirmed(MotionEvent event) {
                if (singleTap == null || event.getDownTime() != tapDownTime) return false;
                ClassicGesture.Hit hit = singleTap;
                singleTap = null;
                return dispatch(hit);
            }
        });
        taps.setIsLongpressEnabled(false); // Retain Home's existing long-press editing gate.
        setOpaque(false);
        setSurfaceTextureListener(this);
    }

    /** Only an unbound rehearsal may probe coordinates on this exact presented surface. */
    boolean rehearsalTap(ClassicPerformer performer, float x, float y) {
        return playback == null && !released && !holdPresentation
                && performer.hit(target, ClassicHitAreas.TAP, x, y);
    }

    @Override public View view() { return this; }
    @Override public ClassicPack pack() { return pack; }
    @Override public Runnable foregroundPositionReset() { return foregroundPositionReset; }
    @Override public void holdPresentation() { holdPresentation = true; }

    @Override public void acceptPresentation(BooleanSupplier presented) {
        if (!holdPresentation || !presented.getAsBoolean()) return;
        Scene candidate = trackingScene;
        // Only the first scene of a fresh View was sealed before any visible swap.
        // A resized/replaced scene cannot prove this cue's replacement provenance.
        if (candidate != null && candidate.firstHeld) {
            try {
                candidate.outfitFrame = new ClassicDisplayedFrame(this, candidate.surface);
            } catch (RuntimeException | LinkageError unavailable) {
                candidate.outfitFrame = null;
            }
        }
        holdPresentation = false;
        if (!Graphics.LOOP.accept(target, presented)) {
            holdPresentation = true;
            if (candidate != null) candidate.outfitFrame = null;
        }
    }
    @Override public void bind(ClassicHomePlayback owner) {
        playback = owner;
        // M128 keeps the detector's normal long-press suppression of a confirmed tap;
        // only a Launcher-owned view needs the separate hold-to-edit callback.
        taps.setIsLongpressEnabled(owner.isForegroundPage());
    }

    private void open() {
        if (released || texture == null || target == null || width < 1 || height < 1) return;
        if (position != null) position.start();
        trackingScene = new Scene(texture, width, height, !openedScene && holdPresentation);
        openedScene = true;
        Graphics.LOOP.start(target, trackingScene,
                motion.restore(SystemClock::elapsedRealtime), failed, holdPresentation);
    }

    private void stop() {
        if (workspaceWindow != null) workspaceWindow.accept(null);
        cancelGesture();
        trackingScene = null;
        if (position != null) position.stop();
        if (playback != null) playback.stopActivities();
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
        motion.clear();
    }

    @Override public void release() {
        if (released) return;
        released = true;
        pause();
        workspaceWindow = null;
        playback = null;
    }

    @Override public void idle() {
        motion.clear();
        Graphics.LOOP.command(target, ClassicRenderLoop.Scene::idle);
    }

    @Override public void body(String key, int in, int out, long start, int duration) {
        Graphics.LOOP.command(target, motion.body(key, in, out, start, duration));
    }

    @Override public void lip(String key, long start, int duration) {
        Graphics.LOOP.command(target, motion.lip(key, start, duration));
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

    @Override public void onSurfaceTextureUpdated(SurfaceTexture surface) {
        if (surface != texture || target == null || playback == null) return;
        Scene scene = trackingScene;
        if (scene != null && scene.outfitFrame != null && scene.outfitFrame.reading()) return;
        if (position != null && position.ownsStream() && !playback.canTrackPose()) cancelGesture();
        if (trackingScene != null && trackingScene.point != null && !playback.canTrackPose()) clearLook();
        ClassicHomePlayback owner = playback;
        ClassicPerformer.Presentation presentation = target;
        BooleanSupplier inputWindow = Graphics.LOOP.inputWindow(presentation);
        if (workspaceWindow != null) workspaceWindow.accept(inputWindow);
        if (playback != owner || target != presentation || texture != surface) return;
        owner.activityFrame(presentation.lease(), inputWindow != null,
                () -> displayedOutfit(scene, surface, presentation, owner, inputWindow));
        if (scene != null && scene == trackingScene && !holdPresentation) scene.tilt = owner.tilt();
    }

    private ClassicDisplayedFrame.Result displayedOutfit(Scene scene, SurfaceTexture surface,
            ClassicPerformer.Presentation presentation, ClassicHomePlayback owner, BooleanSupplier inputWindow) {
        if (scene == null || scene.outfitFrame == null || inputWindow == null) {
            return ClassicDisplayedFrame.Result.UNAVAILABLE;
        }
        return scene.outfitFrame.update(() -> trackingScene == scene && texture == surface
                && scene.surface == surface && target == presentation && playback == owner
                && !holdPresentation && inputWindow.getAsBoolean());
    }

    private void clearLook() { if (trackingScene != null) trackingScene.point = null; }

    private void trackStroke() {
        if (trackingScene == null) return;
        trackingScene.point = stroke != null && stroke.canTrackPose(target)
                ? new LookPoint(stroke.gazeX(), stroke.gazeY()) : null;
    }

    private void cancelGesture() {
        if (position != null) position.cancel();
        clearLook();
        removeCallbacks(hold);
        if (stroke != null) stroke.cancel();
        stroke = null;
        singleTap = null;
        doubleTap = false;
        long now = SystemClock.uptimeMillis();
        MotionEvent cancel = MotionEvent.obtain(now, now, MotionEvent.ACTION_CANCEL, 0, 0, 0);
        try {
            taps.onTouchEvent(cancel);
        } finally {
            cancel.recycle();
        }
    }

    private boolean dispatch(ClassicGesture.Hit hit) {
        if (playback == null || !playback.touchable() || !hit.live(target)
                || !playback.hit(hit)) return false;
        if (hit.kind == ClassicHitAreas.TAP) performClick();
        return true;
    }

    @Override public void setWorkspaceWindowListener(Consumer<BooleanSupplier> listener) {
        if (workspaceWindow != null || target != null || listener == null) {
            throw new IllegalStateException("Workspace owner must bind once before resume");
        }
        workspaceWindow = listener;
    }

    @Override public void setWorkspaceTouchObserved(boolean observed) {
        if (workspaceTouchObserved == observed) return;
        cancelGesture();
        workspaceTouchObserved = observed;
    }

    @Override public void observeWorkspaceTouch(MotionEvent localEvent) {
        if (workspaceTouchObserved) sampleTouch(localEvent);
    }

    @Override public void cancelWorkspaceTouch() { cancelGesture(); }

    @Override public boolean onTouchEvent(MotionEvent event) {
        // Exactly one producer. Passive input never makes this View the framework touch target.
        // A registered Home uses the native blank-cell fallback even while the next window is
        // pending. Never claim a direct stream during a wardrobe/resize/observer handoff.
        return workspaceWindow == null && !workspaceTouchObserved && sampleTouch(event);
    }

    private boolean sampleTouch(MotionEvent event) {
        int action = event.getActionMasked();
        long downTime = event.getDownTime();
        boolean activeStroke = stroke != null && downTime == strokeDownTime;
        boolean pendingTap = singleTap != null && downTime == tapDownTime;
        boolean newStroke = action == MotionEvent.ACTION_DOWN && event.getPointerCount() == 1;
        // Do not translate an old producer's terminal event into a hard revoke of the current
        // stroke or a newer tap awaiting confirmation. Explicit owner revoke remains independent.
        boolean placing = position != null && position.ownsStream() && downTime == strokeDownTime;
        if (!newStroke && !activeStroke && !pendingTap && !placing) return false;
        if (playback == null || !playback.canTrackPose() || target == null) {
            cancelGesture();
            return false;
        }
        if (newStroke && position != null && position.ownsStream()) cancelGesture();
        if (placing && !newStroke) {
            position.sample(event);
            return true;
        }
        if (activeStroke && position != null && action == MotionEvent.ACTION_POINTER_DOWN
                && stroke.canTrackPose(target) && !holdPresentation) {
            // Retire tap, hold and flick. L3 leaves the previous target in place
            // until the first two-finger MOVE. A declined pair retains nothing.
            LookPoint previous = trackingScene == null ? null : trackingScene.point;
            cancelGesture();
            position.begin(event, pointer, width, height, target.lease(), previous);
            return true;
        }
        if (action == MotionEvent.ACTION_CANCEL || event.getPointerCount() != 1) {
            cancelGesture();
            return true;
        }
        if (newStroke) {
            removeCallbacks(hold);
            if (stroke != null) stroke.cancel();
            singleTap = null;
            doubleTap = false;
            stroke = ClassicGesture.begin(target, event.getX(), event.getY(), slop, playback.touchable());
            if (stroke == null) {
                cancelGesture();
                return false;
            }
            pointer = event.getPointerId(0);
            strokeDownTime = event.getDownTime();
            trackStroke();
            // The Workspace owns its normal blank-cell long press when it supplies passive input.
            if (!workspaceTouchObserved && !playback.isForegroundPage() && stroke.mayHold()) {
                postDelayed(hold, ViewConfiguration.getLongPressTimeout());
            }
        } else if (!activeStroke) {
            return false; // A regular sample cannot change a tap already awaiting confirmation.
        } else if (event.getPointerId(0) != pointer) {
            cancelGesture();
            return false;
        } else if (action == MotionEvent.ACTION_MOVE) {
            // Original Live2dView evaluates the current MOVE position once, not coalesced history.
            stroke.move(event.getX(), event.getY());
            trackStroke();
            if (!stroke.mayHold()) removeCallbacks(hold);
            if (playback.isForegroundPage()) {
                ClassicGesture.Hit flick = stroke.takeFlick(target);
                if (flick != null) dispatch(flick);
            }
        } else if (action == MotionEvent.ACTION_UP) {
            ClassicGesture.Hit hit = stroke.up(target);
            stroke = null;
            clearLook();
            removeCallbacks(hold);
            if (hit != null && hit.kind == ClassicHitAreas.FLICK) {
                cancelGesture(); // It cannot be followed by a pending tap from this stream.
                dispatch(hit);
                return true;
            }
            singleTap = doubleTap ? null : hit;
            tapDownTime = event.getDownTime();
        } else {
            cancelGesture();
            return true;
        }
        taps.onTouchEvent(event);
        return true;
    }

    @Override public boolean performClick() { return super.performClick(); }

    private static final class HeldBuffer implements ClassicHeldFrame.Buffer {
        private final GL10 gl;

        HeldBuffer(GL10 gl) { this.gl = gl; }

        @Override public boolean hasError() { return gl.glGetError() != GL10.GL_NO_ERROR; }
        @Override public int alphaBits() { return getInteger(GL10.GL_ALPHA_BITS); }
        @Override public int packAlignment() { return getInteger(GL10.GL_PACK_ALIGNMENT); }

        @Override public void packAlignment(int alignment) {
            gl.glPixelStorei(GL10.GL_PACK_ALIGNMENT, alignment);
        }

        @Override public void readRgba(int x, int y, int columns, int rows, ByteBuffer pixels) {
            gl.glReadPixels(x, y, columns, rows, GL10.GL_RGBA, GL10.GL_UNSIGNED_BYTE, pixels);
        }

        @Override public void clearTransparent() {
            gl.glDisable(GL10.GL_SCISSOR_TEST);
            gl.glColorMask(true, true, true, true);
            gl.glClearColor(0, 0, 0, 0);
            gl.glClear(GL10.GL_COLOR_BUFFER_BIT);
        }

        private int getInteger(int name) {
            int[] value = {0};
            gl.glGetIntegerv(name, value, 0);
            return value[0];
        }
    }

    private final class Scene implements ClassicRenderLoop.Scene {
        private final SurfaceTexture surface;
        private final int w, h;
        private final boolean firstHeld;
        private ClassicDisplayedFrame outfitFrame; // UI only.
        private ClassicGlWindow window;
        private GL10 gl;
        private Model model;
        volatile ClassicShake.Tilt tilt;
        volatile LookPoint point; // Latest sample, no queued MOVE work surviving this window.

        Scene(SurfaceTexture surface, int w, int h, boolean firstHeld) {
            this.surface = surface;
            this.w = w;
            this.h = h;
            this.firstHeld = firstHeld;
        }

        @Override public void open() {
            window = new ClassicGlWindow();
            gl = window.open(surface);
            model = factory.create();
            model.load(gl, pack);
        }

        @Override public ClassicFrame draw() {
            LookPoint sample = point;
            if (position != null) {
                ClassicPositionInput.Pose current = position.pose();
                model.position(current.view);
                if (current.point != null) sample = current.point;
            }
            if (sample == null) model.look(false, 0, 0, w, h);
            else model.look(true, sample.x, sample.y, w, h);
            ClassicShake.Tilt input = tilt;
            model.tilt(input == null ? 0f : input.degrees(SystemClock.elapsedRealtime()));
            ClassicFrame result = model.draw(w, h);
            // A transparent test swap keeps TextureView laid out normally without exposing the trial
            // frame before the exact selection has committed. Do not rely on alpha-zero View drawing.
            if (holdPresentation) {
                ClassicHeldFrame.mask(new HeldBuffer(gl), w, h, window.width(), window.height());
            }
            window.swap();
            return result;
        }

        @Override public void idle() { model.idle(); }
        @Override public void lip(String key, long start) { model.lip(key, start); }
        @Override public void body(String key, int in, int out, long start) {
            model.body(key, in, out, start);
        }

        @Override public void fadingBody(String key, int in, int out, long start, long interrupted) {
            model.fadingBody(key, in, out, start, interrupted);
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
