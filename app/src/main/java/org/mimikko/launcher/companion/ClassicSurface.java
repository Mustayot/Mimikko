package org.mimikko.launcher.companion;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.SurfaceTexture;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.view.GestureDetector;
import android.view.InputDevice;
import android.view.MotionEvent;
import android.view.TextureView;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;

import com.android.launcher3.R;

import org.mimikko.launcher.companion.ClassicPositionInput.LookPoint;

import java.nio.ByteBuffer;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.LongSupplier;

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
        default void stageBody(String key, int in, int out, long start, BooleanSupplier consume) {
            if (consume.getAsBoolean()) body(key, in, out, start);
        }
        default void restoreBody(String key, int in, int out, long start) { body(key, in, out, start); }
        // Whole-order adapters may report the already decoded MTN's natural length.
        // Zero means that this backend did not observe a finite length.
        default int orderedLip(String key, long start) { lip(key, start); return 0; }
        default int orderedBody(String key, int in, int out, long start) {
            restoreBody(key, in, out, start);
            return 0;
        }
        default int orderedBody(String key, int in, int out, long start, long fadePreviousAt) {
            return orderedBody(key, in, out, start);
        }
        final class DrawSample {
            final long at;
            final int bodyLength, lipLength;

            DrawSample(long at, int bodyLength, int lipLength) {
                this.at = at;
                this.bodyLength = bodyLength;
                this.lipLength = lipLength;
            }
        }

        // Only the native whole-order adapter can date both decoded curves at first sample.
        default DrawSample consumeOrder(ClassicSession.Order order, String mouth, LongSupplier clock) {
            return null;
        }
        final class BodyEnqueue {
            final int length;
            final long fadePreviousAt;

            BodyEnqueue(int length, long fadePreviousAt) {
                this.length = length;
                this.fadePreviousAt = fadePreviousAt;
            }
        }

        // Only an adapter with a native queue can supply a later exact enqueue time.
        default BodyEnqueue consumeBody(String key, int in, int out, long start, LongSupplier clock) {
            return new BodyEnqueue(orderedBody(key, in, out, start), start);
        }
        // A backend without a blend queue must not replay an interrupted motion as current.
        default void fadingBody(String key, int in, int out, long start, long interrupted) {}
        default void fadingBody(String key, int in, int out, long start, long fadePreviousAt, long interrupted) {
            fadingBody(key, in, out, start, interrupted);
        }
        default void look(boolean tracking, float px, float py, int width, int height) {}
        default void rememberGaze(ClassicGaze.Drawn shown) {}
        default void restoreGaze(ClassicGaze.Drawn shown) {}
        interface SettledMotion {
            /** Both native motion queues had actually settled at this successful sample. */
            default boolean fullySettled() { return false; }
        }
        default SettledMotion sampleSettledMotion(SettledMotion shown, SettledMotion reusable) { return null; }
        default void restoreSettledMotion(SettledMotion shown) {}
        final class MotionHistory {
            SettledMotion shown, scratch; // Only the current serial GL scene publishes.
        }
        interface HairState {}
        default HairState sampleHair(HairState reusable) { return null; }
        default void restoreHair(HairState shown) {}
        default ClassicPose.Drawn samplePose(ClassicPose.Drawn scratch) { return null; }
        default void restorePose(ClassicPose.Drawn shown) {}
        // One holder per Presentation. Only the serial GL worker reads/writes
        // its two CPU snapshots; neither retains a model, texture, or input.
        final class HairHistory {
            HairState shown, scratch;
        }
        default void position(ClassicGaze.View current) {}
        default void tilt(float degrees) {}
        ClassicFrame draw(int width, int height);
        default ClassicFrame drawAt(int width, int height, long sample) { return draw(width, height); }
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
    private ClassicPerformer rehearsal;
    private Runnable rehearsalAccepted;
    private long rehearsalDownTime = -1;
    private boolean deliveringRehearsalSample;
    private ClassicPerformer.Presentation target;
    private ClassicGaze.Drawn gazeHistory;
    private Model.HairHistory hairHistory;
    private Model.MotionHistory settledMotionHistory;
    private ForegroundBasis retiredForegroundBasis;
    private Model.SettledMotion offeredForegroundBasis;
    private long foregroundBasisDetachEpoch;
    private SurfaceTexture texture;
    private long viewportVersion;
    private Scene trackingScene;
    private boolean contextRetried;
    private int width, height;
    private boolean released, drawOrders;
    private Consumer<BooleanSupplier> workspaceWindow;
    private boolean workspaceTouchObserved;
    private volatile boolean holdPresentation;
    private final ClassicMotionState motion = new ClassicMotionState();
    private ClassicGesture stroke;
    private ClassicGesture placementFlick;
    private ClassicGesture.Hit singleTap;
    // Only visible during the detector's synchronous processing of this direct-page lift.
    private ClassicGesture.Hit directTapSample;
    private ClassicGesture.Hit faceAccessibilityOffer;
    private BooleanSupplier faceAccessibilityWindow;
    private long tapDownTime;
    private long strokeDownTime;
    private boolean doubleTap;
    private int pointer, pointerTool;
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
                    : ClassicPositionInput.home(preferences, viewport,
                            pack.variant.appearance.servant, pack.originalResetView);
        } else {
            position = null;
        }
        foregroundPositionReset = position != null && placement == Placement.FOREGROUND
                ? position.resetAction(pack.originalResetView) : null;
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

            @Override public boolean onSingleTapUp(MotionEvent event) {
                offerDirectTap(event);
                return false;
            }

            @Override public boolean onSingleTapConfirmed(MotionEvent event) {
                return confirmTap(event);
            }
        });
        taps.setIsLongpressEnabled(false); // Retain Home's existing long-press editing gate.
        setOpaque(false);
        setSurfaceTextureListener(this);
    }

    /** The isolated playback candidate gets direct input, never Home placement or edit authority. */
    void bindRehearsalInput(ClassicPerformer performer, Runnable accepted) {
        if (released || target != null || playback != null || rehearsal != null || position != null) {
            throw new IllegalStateException("Rehearsal input requires an unbound surface");
        }
        java.util.Objects.requireNonNull(performer);
        rehearsalAccepted = java.util.Objects.requireNonNull(accepted);
        rehearsal = performer;
        taps.setIsLongpressEnabled(true);
    }

    /** Send one bounded pair to this view only, with no system or Launcher input injection. */
    boolean sendRehearsalTap(float x, float y) {
        if (!rehearsalCanTrack() || rehearsalDownTime >= 0 || target == null) return false;
        long down = SystemClock.uptimeMillis();
        rehearsalDownTime = down;
        if (sendRehearsalSample(MotionEvent.ACTION_DOWN, down, x, y)
                && sendRehearsalSample(MotionEvent.ACTION_UP, down, x, y)) return true;
        cancelGesture();
        return false;
    }

    private boolean sendRehearsalSample(int action, long down, float x, float y) {
        MotionEvent sample = MotionEvent.obtain(down, SystemClock.uptimeMillis(), action, x, y, 0);
        deliveringRehearsalSample = true;
        try {
            sample.setSource(InputDevice.SOURCE_TOUCHSCREEN);
            return dispatchTouchEvent(sample);
        } finally {
            deliveringRehearsalSample = false;
            sample.recycle();
        }
    }

    private boolean rehearsalCanTrack() {
        return rehearsal != null && !holdPresentation && isAttachedToWindow()
                && hasWindowFocus() && rehearsal.canDispatch();
    }

    private boolean canSampleInput() {
        return playback == null ? rehearsalCanTrack() : playback.canTrackPose();
    }

    private boolean acceptsInputReaction() {
        return playback == null ? rehearsalCanTrack() : playback.touchable();
    }

    private void offerDirectTap(MotionEvent event) {
        if (directTapSample != null && event.getDownTime() == tapDownTime) singleTap = directTapSample;
    }

    private boolean confirmTap(MotionEvent event) {
        if (singleTap == null || event.getDownTime() != tapDownTime) return false;
        if (rehearsal != null && event.getDownTime() != rehearsalDownTime) return false;
        ClassicGesture.Hit hit = singleTap;
        singleTap = null;
        rehearsalDownTime = -1;
        return dispatch(hit);
    }

    @Override public View view() { return this; }
    @Override public ClassicPack pack() { return pack; }
    @Override public Runnable foregroundPositionReset() { return foregroundPositionReset; }
    @Override public void holdPresentation() { holdPresentation = true; }

    // A cover receipt carries CPU scalars and a non-referencing visual identity only.
    private static final class ForegroundBasis {
        final Object identity;
        private Model.SettledMotion values;

        ForegroundBasis(Object identity, Model.SettledMotion values) {
            this.identity = identity;
            this.values = values;
        }

        Model.SettledMotion take(Object expected) {
            Model.SettledMotion previous = values;
            values = null; // A receipt is consumed even by an invalid destination.
            return expected == identity && previous != null && previous.fullySettled() ? previous : null;
        }
    }

    @Override public BooleanSupplier retiredForegroundBasisNative() {
        if (retiredForegroundBasis == null) return null;
        SurfaceTexture exact = texture;
        long version = viewportVersion;
        long attachment = foregroundBasisDetachEpoch;
        // This old-window identity is checked synchronously after release only.
        // Deliberate hide is allowed; native detachment or replacement is not.
        return () -> target == null && exact != null && texture == exact
                && viewportVersion == version && foregroundBasisDetachEpoch == attachment
                && isAttachedToWindow() && isAvailable() && getSurfaceTexture() == exact;
    }

    @Override public Object takeRetiredForegroundBasis() {
        ForegroundBasis previous = retiredForegroundBasis;
        retiredForegroundBasis = null;
        return previous;
    }

    @Override public void offerForegroundBasis(Object basis) {
        if (!(basis instanceof ForegroundBasis)) return;
        Model.SettledMotion values = ((ForegroundBasis) basis).take(pack.visual.paintIdentity);
        // Never apply paint before a fresh held-frame trial, or to a running/foreign view.
        if (!released && playback != null && playback.canCarryForegroundBasis() && drawOrders
                && holdPresentation && target == null && trackingScene == null && offeredForegroundBasis == null) {
            offeredForegroundBasis = values;
        }
    }

    @Override public BooleanSupplier retireForPassiveBackdrop() {
        retiredForegroundBasis = null;
        ClassicHomePlayback page = playback;
        SurfaceTexture exact = texture;
        Scene scene = trackingScene;
        long version = viewportVersion;
        long attachment = foregroundBasisDetachEpoch;
        ClassicPerformer.Presentation presentation = target;
        Model.MotionHistory history = settledMotionHistory;
        // Do not take a bitmap or keep an EGL owner. The old native layer can
        // remain attached only while this exact admitted texture still exists.
        BooleanSupplier sameNative = () -> exact != null && texture == exact && viewportVersion == version
                && foregroundBasisDetachEpoch == attachment
                && isAttachedToWindow() && isShown() && isAvailable() && getSurfaceTexture() == exact;
        if (page == null || !page.isForegroundPage() || holdPresentation || target == null
                || scene == null || scene.surface != exact || !sameNative.getAsBoolean()
                || !Graphics.LOOP.stopForBackdrop(presentation, scene)) return null;
        // The quiescent stop is the synchronization boundary for the last proved
        // GL snapshot. No result is borrowed from a running/failed/held frame.
        if (!released && target == presentation && playback == page
                && page.canCarryForegroundBasis() && drawOrders && history != null && history == settledMotionHistory && !motion.hasUndrawnOrder()
                && sameNative.getAsBoolean()) {
            Model.SettledMotion shown = history.shown;
            if (shown != null && shown.fullySettled()) {
                retiredForegroundBasis = new ForegroundBasis(pack.visual.paintIdentity, shown);
            }
        }
        return () -> target == null && sameNative.getAsBoolean();
    }

    @Override public void acceptPresentation(BooleanSupplier presented) {
        if (!holdPresentation || !presented.getAsBoolean()) return;
        holdPresentation = false;
        if (!Graphics.LOOP.accept(target, presented)) holdPresentation = true;
    }
    @Override public void bind(ClassicHomePlayback owner) {
        if (rehearsal != null) throw new IllegalStateException("Surface already rehearsed");
        playback = owner;
        // M128 keeps the detector's normal long-press suppression of a confirmed tap;
        // only a Launcher-owned view needs the separate hold-to-edit callback.
        taps.setIsLongpressEnabled(owner.isForegroundPage());
        if (owner.isForegroundPage()) setContentDescription(getContext().getText(R.string.classic_foreground_figure));
    }

    private void open() { open(false, null, null, null); }

    private void open(boolean replacement, ClassicShake.Roll resizedRoll, ClassicPose.Drawn resizedPose,
            ResizedLook resizedLook) {
        if (released || texture == null || target == null || width < 1 || height < 1) return;
        if (position != null) position.start();
        Scene scene = new Scene(texture, width, height, resizedRoll, resizedPose);
        scene.resizedLook = resizedLook;
        scene.continuedPaint = resumedPaint;
        resumedPaint = null;
        scene.foregroundBasis = offeredForegroundBasis;
        offeredForegroundBasis = null;
        ClassicPerformer.Presentation expected = target;
        trackingScene = scene;
        Graphics.LOOP.start(expected, scene, motion.restore(SystemClock::elapsedRealtime),
                failed, holdPresentation, replacement, exact -> recoverContext(scene, expected, exact));
    }

    private boolean recoverContext(Scene lost, ClassicPerformer.Presentation expected, BooleanSupplier exact) {
        // This is a new graphics run of an already admitted renderer, never a retry of
        // the held first frame or an alternate route for the independent playback trial.
        if (contextRetried || !ownsFailedScene(lost, expected, exact)) return false;
        contextRetried = true;
        ClassicHomePlayback owner = playback;
        cancelGesture();
        if (!ownsFailedScene(lost, expected, exact)) return false;
        owner.stopActivities();
        if (workspaceWindow != null) workspaceWindow.accept(null);
        if (!ownsFailedScene(lost, expected, exact)) return false;
        // Keep the elapsed order clock and the exact scene's last successful
        // CPU paint. The failed draw cannot seed it, and the replacement still
        // needs a fresh unmasked pose. No finger or sensor listener crosses.
        open(true, lost.rollForReplacement(), lost.poseForReplacement(), null);
        return true;
    }

    private boolean ownsFailedScene(Scene lost, ClassicPerformer.Presentation expected, BooleanSupplier exact) {
        return !released && playback != null && !holdPresentation && exact.getAsBoolean()
                && trackingScene == lost && target == expected && texture == lost.surface
                && isAttachedToWindow() && isAvailable() && getSurfaceTexture() == lost.surface;
    }

    private void stop() {
        stopInputs();
        if (target != null) Graphics.LOOP.stop(target);
    }

    private void stopInputs() {
        faceAccessibilityOffer = null;
        faceAccessibilityWindow = null;
        if (workspaceWindow != null) workspaceWindow.accept(null);
        cancelGesture();
        trackingScene = null;
        if (position != null) position.stop();
        if (playback != null) playback.stopActivities();
    }

    @Override public void resume(ClassicPerformer.Presentation presentation) {
        if (released) throw new IllegalStateException("Released surface");
        if (target != presentation) {
            contextRetried = false;
            if (playback != null) playback.nativeViewResumed();
            motion.clear();
            gazeHistory = new ClassicGaze.Drawn();
            hairHistory = new Model.HairHistory();
            settledMotionHistory = new Model.MotionHistory();
            resumedPaint = takePausedPaint();
        }
        target = presentation;
        open();
    }

    @Override public void pause() {
        retiredForegroundBasis = null;
        offeredForegroundBasis = null;
        ClassicPerformer.Presentation expected = target;
        if (expected != null) {
            Scene previous = trackingScene;
            PausedPaint paint = paintForPause(previous);
            // Revoke input and audio before retiring the exact current native run.
            // This is only a CPU history transfer, never a reused native lease.
            stopInputs();
            if (target != expected) return;
            if (paint != null && paint.owner == playback && sameNativePaint(paint.texture, paint.viewport)
                    && !motion.hasUndrawnOrder() && Graphics.LOOP.stopForResize(expected, previous)) {
                pausedPaint = paint;
            } else {
                pausedPaint = null;
                Graphics.LOOP.stop(expected);
            }
        } else stop();
        resumedPaint = null;
        target = null;
        gazeHistory = null;
        hairHistory = null;
        settledMotionHistory = null;
        motion.clear();
    }

    @Override public void release() {
        if (released) return;
        released = true;
        pausedPaint = null;
        resumedPaint = null;
        pause();
        workspaceWindow = null;
        playback = null;
        rehearsal = null;
        rehearsalAccepted = null;
    }

    // The donor pauses its existing Home model rather than reloading it.
    // Retain at most one exact same-native visual basis, with no order or input.
    private static final class PausedPaint {
        final SurfaceTexture texture;
        final long viewport;
        final ClassicHomePlayback owner;
        final Model.MotionHistory history;

        PausedPaint(SurfaceTexture texture, long viewport, ClassicHomePlayback owner, Model.MotionHistory history) {
            this.texture = texture;
            this.viewport = viewport;
            this.owner = owner;
            this.history = history;
        }
    }

    private PausedPaint pausedPaint;
    private Model.MotionHistory resumedPaint;

    private boolean sameNativePaint(SurfaceTexture surface, long version) {
        return !released && !holdPresentation && surface != null && texture == surface
                && viewportVersion == version && isAttachedToWindow() && isAvailable()
                && getSurfaceTexture() == surface;
    }

    private PausedPaint paintForPause(Scene previous) {
        if (previous == null || playback == null || !playback.usesL3Activities()
                || previous.surface != texture || settledMotionHistory == null || motion.hasUndrawnOrder()
                || !sameNativePaint(texture, viewportVersion)
                || Graphics.LOOP.inputWindow(target) == null) return null;
        return new PausedPaint(texture, viewportVersion, playback, settledMotionHistory);
    }

    private void discardPausedPaint() {
        pausedPaint = null;
        resumedPaint = null;
    }

    private Model.MotionHistory takePausedPaint() {
        PausedPaint previous = pausedPaint;
        pausedPaint = null;
        if (previous == null || previous.owner != playback || !sameNativePaint(previous.texture, previous.viewport)) {
            return null;
        }
        return previous.history; // The serial GL owner verifies fully settled paint at use.
    }

    @Override public void idle() {
        motion.clear();
        Graphics.LOOP.command(target, ClassicRenderLoop.Scene::idle);
    }

    @Override public void body(String key, int in, int out, long start, int duration) {
        Graphics.LOOP.command(target, motion.body(key, in, out, start, duration));
    }

    @Override public void omitBody() {
        motion.omitBody();
    }

    @Override public void lip(String key, long start, int duration) {
        Graphics.LOOP.command(target, motion.lip(key, start, duration));
    }

    @Override public void useDrawOrders() { drawOrders = true; }

    @Override public boolean queueOrder(ClassicSession.Order order, long start, boolean consumeAtDraw,
            ClassicPerformer.OrderFrame effect) {
        if (!drawOrders) return false;
        motion.queueOrder(order, start, consumeAtDraw, effect);
        return true;
    }

    @Override protected void onDetachedFromWindow() {
        foregroundBasisDetachEpoch++;
        retiredForegroundBasis = null;
        offeredForegroundBasis = null;
        discardPausedPaint();
        super.onDetachedFromWindow();
    }

    @Override public void onSurfaceTextureAvailable(SurfaceTexture surface, int w, int h) {
        if (texture != null) offeredForegroundBasis = null;
        retiredForegroundBasis = null;
        discardPausedPaint();
        viewportVersion++;
        texture = surface;
        width = w;
        height = h;
        open();
    }

    @Override public void onSurfaceTextureSizeChanged(SurfaceTexture surface, int w, int h) {
        if (surface != texture) return;
        retiredForegroundBasis = null;
        offeredForegroundBasis = null;
        discardPausedPaint();
        viewportVersion++;
        ClassicPerformer.Presentation expected = target;
        Scene previous = trackingScene;
        ClassicHomePlayback owner = playback;
        ClassicShake.Roll shown = null;
        ClassicPose.Drawn pose = null;
        ResizedLook look = null;
        if (previous != null && previous.surface == surface && !holdPresentation
                && owner != null && owner.ownsResize(expected)) {
            // Anchor a lineage only in independently admitted paint. A second
            // native size callback can keep that paint while the replacement
            // is queued or its unmasked swap has not reached the UI yet.
            boolean admitted = owner.canTrackPose() && Graphics.LOOP.inputWindow(expected) != null;
            ResizedLook held = owner.isForegroundPage() && w > 0 && h > 0
                    ? previous.lookForResize(admitted) : null;
            stopInputs();
            if (Graphics.LOOP.stopForResize(expected, previous)
                    && owner == playback && owner.ownsResize(expected)) {
                if (admitted || previous.resizedRoll != null) shown = previous.rollForReplacement();
                if (admitted || previous.resizedPose != null) pose = previous.poseForReplacement();
                look = held;
            }
        } else {
            stop();
        }
        if (texture != surface || target != expected || trackingScene != null) return;
        width = w;
        height = h;
        open(false, shown, pose, look);
    }

    @Override public boolean onSurfaceTextureDestroyed(SurfaceTexture surface) {
        if (surface == texture) {
            retiredForegroundBasis = null;
            offeredForegroundBasis = null;
            discardPausedPaint();
            viewportVersion++;
            stop();
            texture = null;
        }
        // Do not let TextureView release while EGL still owns the native window.
        Graphics.WORK.post(surface::release);
        return false;
    }

    @Override public void onSurfaceTextureUpdated(SurfaceTexture surface) {
        if (surface != texture || target == null || playback == null) return;
        if (position != null && position.ownsStream() && !playback.canTrackPose()) cancelGesture();
        if (trackingScene != null && trackingScene.point != null && !playback.canTrackPose()) clearLook();
        Scene scene = trackingScene;
        ClassicHomePlayback owner = playback;
        ClassicPerformer.Presentation presentation = target;
        BooleanSupplier inputWindow = Graphics.LOOP.inputWindow(target);
        if (workspaceWindow != null) workspaceWindow.accept(inputWindow);
        if (owner != playback || presentation != target) return;
        playback.activityFrame(target.lease(), inputWindow != null);
        if (owner != playback || presentation != target) return;
        owner.homeOutfitFrame(inputWindow);
        if (owner != playback || presentation != target) return;
        if (owner.isForegroundPage() && faceAccessibilityWindow != inputWindow) {
            faceAccessibilityOffer = null;
            faceAccessibilityWindow = inputWindow;
            sendAccessibilityEvent(AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED);
        }
        if (scene != null && scene == trackingScene && !holdPresentation) {
            scene.updateTilt(owner.tilt(), inputWindow != null && owner.canTrackPose());
        }
    }

    private void clearLook() {
        if (trackingScene == null) return;
        trackingScene.point = null;
        trackingScene.resizedLook = null;
    }

    private void trackStroke() {
        if (trackingScene == null) return;
        trackingScene.point = stroke != null && stroke.canTrackPose(target)
                ? new LookPoint(stroke.gazeX(), stroke.gazeY()) : null;
    }

    private void cancelGesture() {
        rehearsalDownTime = -1;
        if (position != null) position.cancel();
        clearLook();
        removeCallbacks(hold);
        if (stroke != null) stroke.cancel();
        stroke = null;
        placementFlick = null;
        directTapSample = null;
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
        if (!hit.live(target) || !acceptsInputReaction()) return false;
        if (playback == null) {
            // The separately reviewed rehearsal has a single tap target, not a second Home owner.
            if (hit.kind != ClassicHitAreas.TAP || !rehearsal.hit(hit)) return false;
            rehearsalAccepted.run();
        } else if (!playback.hit(hit)) {
            return false;
        }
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

    @Override public boolean permitsWorkspacePlacement() {
        return workspaceTouchObserved && !holdPresentation && target != null
                && position != null && position.available() && canSampleInput();
    }

    @Override public boolean beginWorkspacePlacement(MotionEvent localEvent) {
        if (!permitsWorkspacePlacement() || localEvent.getActionMasked() != MotionEvent.ACTION_POINTER_DOWN
                || position.ownsStream()) return false;
        // sampleTouch can acknowledge an event after a declined pair. Check that
        // the positioning controller really took this exact native stroke.
        return sampleTouch(localEvent) && position.moving();
    }

    @Override public void observeWorkspaceTouch(MotionEvent localEvent) {
        if (workspaceTouchObserved) sampleTouch(localEvent);
    }

    @Override public void cancelWorkspaceTouch() { cancelGesture(); }

    @Override public boolean onTouchEvent(MotionEvent event) {
        // Exactly one producer. Passive input never makes this View the framework touch target.
        // A registered Home uses the native blank-cell fallback even while the next window is
        // pending. Never claim a direct stream during a wardrobe/resize/observer handoff.
        if (rehearsal != null && (!deliveringRehearsalSample || event.getDownTime() != rehearsalDownTime)) {
            return false;
        }
        if (workspaceWindow != null || workspaceTouchObserved) return false;
        // When a new DOWN goes to a sibling, ViewGroup can send the old touch
        // target a CANCEL carrying the new pointer and down time. This direct
        // page can retire its current stream, never take the sibling's input.
        if (playback != null && playback.isForegroundPage()
                && event.getActionMasked() == MotionEvent.ACTION_CANCEL
                && event.getDownTime() >= strokeDownTime
                && (stroke != null || (position != null && position.ownsStream()))) {
            cancelGesture();
            faceAccessibilityOffer = null;
            if (faceAccessibilityWindow != null && faceAccessibilityWindow.getAsBoolean() && canSampleInput()) {
                sendAccessibilityEvent(AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED);
            }
            return true;
        }
        return sampleTouch(event);
    }

    private boolean sampleTouch(MotionEvent event) {
        int action = event.getActionMasked();
        long downTime = event.getDownTime();
        boolean activeStroke = stroke != null && downTime == strokeDownTime;
        boolean pendingTap = singleTap != null && downTime == tapDownTime;
        boolean newStroke = action == MotionEvent.ACTION_DOWN && event.getPointerCount() == 1;
        Scene scene = trackingScene;
        ResizedLook resized = scene == null ? null : scene.resizedLook;
        if (resized != null) {
            if (newStroke && downTime > resized.downTime) scene.resizedLook = null;
            else return sampleResizedLook(scene, resized, event);
        }
        // Do not translate an old producer's terminal event into a hard revoke of the current
        // stroke or a newer tap awaiting confirmation. Explicit owner revoke remains independent.
        boolean placing = position != null && position.ownsStream() && downTime == strokeDownTime;
        if (!newStroke && !activeStroke && !pendingTap && !placing) return false;
        if (!canSampleInput() || target == null) {
            cancelGesture();
            return false;
        }
        // Palm rejection and other canceled UP events must not enter GestureDetector as taps.
        // Check the exact stream above so a retired producer cannot cancel a later stream.
        if ((event.getFlags() & MotionEvent.FLAG_CANCELED) != 0) {
            cancelGesture();
            return true;
        }
        if (newStroke && position != null && position.ownsStream()) cancelGesture();
        if (placing && !newStroke) {
            position.sample(event);
            if (!position.ownsStream()) {
                placementFlick = null;
            } else if (placementFlick != null && !position.moving()
                    && action == MotionEvent.ACTION_MOVE && event.getPointerCount() == 1) {
                // Only the surviving pointer's owned MOVE can resume the original
                // crossing. Neither paired motion nor either lift tests a hit.
                placementFlick.move(event.getX(), event.getY());
                ClassicGesture.Hit flick = placementFlick.takeFlick(target);
                if (flick != null) dispatch(flick);
            }
            return true;
        }
        if (activeStroke && position != null && action == MotionEvent.ACTION_POINTER_DOWN
                && stroke.canTrackPose(target) && !holdPresentation) {
            // L3 retains the original flick origin through a direct-page pair.
            // Retire tap and hold, and leave Home under Workspace arbitration.
            ClassicGesture followThrough = playback != null && playback.isForegroundPage() ? stroke : null;
            if (followThrough != null) stroke = null;
            LookPoint previous = trackingScene == null ? null : trackingScene.point;
            cancelGesture();
            if (position.begin(event, pointer, width, height, target.lease(), previous,
                    followThrough != null, pointerTool)) {
                placementFlick = followThrough;
            }
            return true;
        }
        if (action == MotionEvent.ACTION_CANCEL || event.getPointerCount() != 1) {
            cancelGesture();
            return true;
        }
        if (newStroke) {
            placementFlick = null;
            removeCallbacks(hold);
            if (stroke != null) stroke.cancel();
            singleTap = null;
            doubleTap = false;
            stroke = ClassicGesture.begin(target, event.getX(), event.getY(), slop, acceptsInputReaction());
            if (stroke == null) {
                cancelGesture();
                return false;
            }
            pointer = event.getPointerId(0);
            pointerTool = event.getToolType(0);
            strokeDownTime = event.getDownTime();
            trackStroke();
            // The Workspace owns its normal blank-cell long press when it supplies passive input.
            if (playback != null && !workspaceTouchObserved && !playback.isForegroundPage() && stroke.mayHold()) {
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
            if (playback != null && playback.isForegroundPage()) {
                ClassicGesture.Hit flick = stroke.takeFlick(target);
                if (flick != null) dispatch(flick);
            }
        } else if (action == MotionEvent.ACTION_UP) {
            boolean directPage = playback != null && playback.isForegroundPage();
            ClassicGesture.Hit hit = stroke.up(target, directPage);
            stroke = null;
            clearLook();
            removeCallbacks(hold);
            if (hit != null && hit.kind == ClassicHitAreas.FLICK) {
                cancelGesture(); // It cannot be followed by a pending tap from this stream.
                dispatch(hit);
                return true;
            }
            tapDownTime = event.getDownTime();
            if (directPage) {
                // A drag or hold may have a valid coordinate but no native single-tap UP.
                // Do not leave a pending ticket that would also suppress accessibility.
                directTapSample = doubleTap ? null : hit;
                try {
                    taps.onTouchEvent(event);
                } finally {
                    directTapSample = null;
                }
                return true;
            }
            singleTap = doubleTap ? null : hit;
        } else {
            cancelGesture();
            return true;
        }
        taps.onTouchEvent(event);
        return true;
    }

    private boolean sampleResizedLook(Scene scene, ResizedLook look, MotionEvent event) {
        int action = event.getActionMasked();
        long downTime = event.getDownTime();
        // ViewGroup can deliver the next DOWN as CANCEL to its previous target,
        // before a sibling takes that DOWN. The timestamp changes, not the target
        // being canceled. No other event can consume a different stream's look.
        if (downTime < look.downTime || (downTime != look.downTime && action != MotionEvent.ACTION_CANCEL)
                || action == MotionEvent.ACTION_DOWN) {
            return false;
        }
        if (playback == null || !playback.ownsResize(target) || holdPresentation
                || action != MotionEvent.ACTION_MOVE || event.getPointerCount() != 1
                || event.getPointerId(0) != look.pointer
                || (event.getFlags() & MotionEvent.FLAG_CANCELED) != 0
                || !Float.isFinite(event.getX()) || !Float.isFinite(event.getY())) {
            // Releases/cancels do not require a fresh frame. No hit, detector,
            // placement or edit command can be generated by a carried look.
            scene.resizedLook = null;
            if (faceAccessibilityWindow != null && faceAccessibilityWindow.getAsBoolean() && canSampleInput()) {
                sendAccessibilityEvent(AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED);
            }
        } else if (Graphics.LOOP.inputWindow(target) != null && canSampleInput()) {
            scene.resizedLook = new ResizedLook(look.downTime, look.pointer,
                    new LookPoint(event.getX(), -event.getY()), width, height);
        }
        return true;
    }

    @Override public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        faceAccessibilityOffer = currentForegroundFace();
        if (faceAccessibilityOffer != null) {
            info.addAction(new AccessibilityNodeInfo.AccessibilityAction(R.id.classic_foreground_face_action,
                    getContext().getText(R.string.classic_foreground_face_action)));
        }
    }

    @Override public boolean performAccessibilityAction(int action, Bundle args) {
        if (action != R.id.classic_foreground_face_action) return super.performAccessibilityAction(action, args);
        ClassicGesture.Hit offered = faceAccessibilityOffer;
        faceAccessibilityOffer = null;
        if (offered == null || !offered.live(target)) return false;
        ClassicGesture.Hit face = currentForegroundFace();
        return face != null && offered.live(target) && dispatch(face);
    }

    private ClassicGesture.Hit currentForegroundFace() {
        if (released || playback == null || !playback.isForegroundPage() || target == null || holdPresentation
                || !isAttachedToWindow() || !isShown() || !hasWindowFocus() || !acceptsInputReaction()
                || stroke != null || singleTap != null || (position != null && position.ownsStream())
                || (trackingScene != null && trackingScene.resizedLook != null)) return null;
        ClassicPerformer.Presentation owner = target;
        BooleanSupplier window = owner.lease();
        ClassicFrame frame = owner.currentHitFrame();
        ClassicFrame.Point point = frame == null ? null : frame.faceTapPoint();
        return point == null || !window.getAsBoolean() ? null : new ClassicGesture.Hit(owner, window,
                ClassicHitAreas.TAP, point.x, point.y, ClassicHitAreas.FACE_TAP);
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

    // Existing M128 touch's draw coordinates only. Before the next accepted
    // MOVE, use its old viewport basis, as L3 already set the normalized target.
    private static final class ResizedLook {
        final long downTime;
        final int pointer;
        final LookPoint point;
        final int width, height;

        ResizedLook(long downTime, int pointer, LookPoint point, int width, int height) {
            this.downTime = downTime;
            this.pointer = pointer;
            this.point = point;
            this.width = width;
            this.height = height;
        }
    }

    private final class Scene implements ClassicRenderLoop.Scene {
        private final SurfaceTexture surface;
        private final int w, h;
        private final ClassicGaze.Drawn drawnGaze = gazeHistory;
        private final Model.HairHistory drawnHair = hairHistory;
        private final Model.MotionHistory drawnSettledMotion = settledMotionHistory;
        // Set once before this GL run starts. No old presentation or input is retained.
        private Model.MotionHistory continuedPaint;
        private Model.SettledMotion foregroundBasis;
        private Model.SettledMotion warmBasis;
        private final ClassicShake.Roll frameRoll = new ClassicShake.Roll();
        private final ClassicShake.Roll shownRoll = new ClassicShake.Roll();
        private boolean swappedRoll; // Guarded by shownRoll; an accepted neutral differs from no swap.
        // Sealed paint only. Set before GL start, never mutated or replaced.
        // Also available to a coalesced native size callback before our first swap.
        private final ClassicShake.Roll resizedRoll;
        private final ClassicPose.Drawn resizedPose;
        // Guarded by shownRoll's swap lock. Scratch is GL-owned. Only the
        // retired scene's successful CPU paint can cross a native replacement.
        private ClassicPose.Drawn shownPose, scratchPose;
        private boolean swappedPose;
        private boolean bridgingRoll, firstRoll;
        private ClassicGlWindow window;
        private GL10 gl;
        private Model model;
        private BooleanSupplier bodyWindow = () -> false;
        private Consumer<BooleanSupplier> bodyReceipt; // GL only, for the staged command of this exact scene.
        private boolean masked;
        private ClassicMotionState.DrawOrder drawnOrder; // GL only; not a receipt until swap.
        private int drawnBodyLength, drawnLipLength;
        private long drawnBodyBlendAt, drawnTrackStart;
        private Runnable drawnEffect;
        volatile ClassicShake.Tilt tilt;
        private volatile boolean tiltChecked;
        volatile LookPoint point; // Latest sample, no queued MOVE work surviving this window.
        volatile ResizedLook resizedLook; // UI publishes; GL reads immutable coordinates only.

        Scene(SurfaceTexture surface, int w, int h, ClassicShake.Roll resizedRoll,
                ClassicPose.Drawn resizedPose) {
            this.surface = surface;
            this.resizedRoll = resizedRoll;
            this.resizedPose = resizedPose;
            this.w = w;
            this.h = h;
        }

        @Override public void open() {
            window = new ClassicGlWindow();
            gl = window.open(surface);
            model = factory.create();
            model.load(gl, pack);
            model.restoreGaze(drawnGaze);
            if (drawnHair != null) model.restoreHair(drawnHair.shown);
            if (drawnSettledMotion != null) {
                Model.SettledMotion settled = drawnSettledMotion.shown;
                if (settled == null && continuedPaint != null && !holdPresentation) {
                    Model.SettledMotion previous = continuedPaint.shown;
                    if (previous != null && previous.fullySettled()) warmBasis = previous;
                }
                model.restoreSettledMotion(settled != null ? settled : warmBasis);
            }
            continuedPaint = null;
            if (resizedPose != null) model.restorePose(resizedPose);
            if (resizedRoll != null && resizedRoll.painted()) {
                frameRoll.copy(resizedRoll);
                bridgingRoll = firstRoll = true;
            }
        }

        @Override public void bodyWindow(BooleanSupplier live) { bodyWindow = live; }

        @Override public ClassicFrame draw() {
            // The initial transparent admission draw must stand on its own.
            // The new unmasked owner can then restore only the previous CPU basis.
            if (!holdPresentation && foregroundBasis != null) {
                warmBasis = foregroundBasis;
                foregroundBasis = null;
                model.restoreSettledMotion(warmBasis);
            }
            LookPoint sample = point;
            if (position != null) {
                ClassicPositionInput.Pose current = position.pose();
                model.position(current.view);
                if (current.point != null) sample = current.point;
            }
            ResizedLook carried = resizedLook;
            if (sample != null) model.look(true, sample.x, sample.y, w, h);
            else if (carried != null) model.look(true, carried.point.x, carried.point.y, carried.width, carried.height);
            else model.look(false, 0, 0, w, h);
            model.tilt(roll(SystemClock.elapsedRealtime()));
            // Read the one current whole action at consumption, not when an older
            // Handler command was due. Mouth and speech use that same decision.
            drawnOrder = holdPresentation ? null : motion.forFrame(bodyWindow);
            drawnBodyLength = drawnLipLength = 0;
            Model.DrawSample sampleOrder = drawnOrder != null && drawnOrder.consumeAtDraw
                    ? model.consumeOrder(drawnOrder.order, drawnOrder.mouth(), SystemClock::elapsedRealtime) : null;
            if (sampleOrder != null) {
                drawnTrackStart = drawnBodyBlendAt = sampleOrder.at;
                drawnBodyLength = sampleOrder.bodyLength;
                drawnLipLength = sampleOrder.lipLength;
            } else if (drawnOrder != null) {
                ClassicSession.Order order = drawnOrder.order;
                long at = drawnTrackStart = drawnOrder.start;
                if (order.voice != null) drawnLipLength = model.orderedLip(drawnOrder.mouth(), at);
                if (order.body != null) {
                    // The adapter may still need to read and parse this MTN. Only
                    // its actual queue entry can begin the preceding authored fade.
                    Model.BodyEnqueue entry = model.consumeBody(order.body, order.fadeIn, order.fadeOut,
                            at, SystemClock::elapsedRealtime);
                    drawnBodyLength = entry.length;
                    drawnBodyBlendAt = entry.fadePreviousAt;
                }
            }
            ClassicFrame result = sampleOrder == null ? model.draw(w, h) : model.drawAt(w, h, sampleOrder.at);
            // A transparent test swap keeps TextureView laid out normally without exposing the trial
            // frame before the exact selection has committed. Do not rely on alpha-zero View drawing.
            masked = holdPresentation;
            if (masked) {
                ClassicHeldFrame.mask(new HeldBuffer(gl), w, h, window.width(), window.height());
            } else {
                scratchPose = model.samplePose(scratchPose);
            }
            window.swap();
            return result;
        }

        private ResizedLook lookForResize(boolean admitted) {
            LookPoint current = point;
            if (admitted && current != null && stroke != null && stroke.canTrackPose(target)) {
                return new ResizedLook(strokeDownTime, pointer, current, w, h);
            }
            return resizedLook;
        }

        private ClassicShake.Roll rollForReplacement() {
            synchronized (shownRoll) {
                if (!swappedRoll) return resizedRoll;
                if (!shownRoll.painted()) return null;
                ClassicShake.Roll snapshot = new ClassicShake.Roll();
                snapshot.copy(shownRoll);
                return snapshot;
            }
        }

        private ClassicPose.Drawn poseForReplacement() {
            synchronized (shownRoll) {
                return swappedPose ? shownPose : resizedPose;
            }
        }

        private void updateTilt(ClassicShake.Tilt input, boolean checked) {
            tilt = input;
            if (checked) tiltChecked = true;
        }

        private float roll(long now) {
            boolean checked = tiltChecked;
            ClassicShake.Tilt input = tilt;
            if (firstRoll) return frameRoll.angle();
            if (input != null && (!bridgingRoll || input.hasSample())) {
                if (bridgingRoll) {
                    // Only this window's fresh pair can change the carried target.
                    input.seed(frameRoll);
                    bridgingRoll = false;
                }
                return input.degrees(now, frameRoll);
            }
            if (bridgingRoll) {
                // Donor setupView keeps advancing toward the last sampled tilt, even
                // between sensor callbacks. Carry only that successful draw target,
                // not a listener, sample stream or shake score. A proven unavailable
                // replacement instead moves back toward neutral.
                return input == null && checked
                        ? frameRoll.step(0f, now) : frameRoll.continueTowardTarget(now);
            }
            frameRoll.clear();
            return 0f;
        }

        @Override public void idle() {
            bodyReceipt = null;
            model.idle();
        }
        @Override public void lip(String key, long start) { model.lip(key, start); }
        @Override public void body(String key, int in, int out, long start) {
            model.body(key, in, out, start);
            bodyReceipt = null;
        }

        @Override public void stageBody(String key, int in, int out, long start,
                BooleanSupplier canConsume, Consumer<BooleanSupplier> receipt) {
            bodyReceipt = null;
            model.stageBody(key, in, out, start, () -> {
                if (!canConsume.getAsBoolean() || !bodyWindow.getAsBoolean()) return false;
                bodyReceipt = receipt;
                return true;
            });
        }

        @Override public void restoreBody(String key, int in, int out, long start) {
            model.restoreBody(key, in, out, start);
        }

        @Override public void restoreBody(String key, int in, int out, long start, long fadePreviousAt) {
            model.orderedBody(key, in, out, start, fadePreviousAt);
        }

        @Override public void frameSwapped(BooleanSupplier live) {
            if (masked) return;
            if (live.getAsBoolean()) {
                synchronized (shownRoll) {
                    if (live.getAsBoolean()) {
                        shownRoll.copy(frameRoll);
                        swappedRoll = true;
                        firstRoll = false;
                        ClassicPose.Drawn previous = shownPose;
                        shownPose = scratchPose;
                        scratchPose = previous;
                        swappedPose = true;
                    }
                }
                model.rememberGaze(drawnGaze);
                if (drawnSettledMotion != null) {
                    Model.SettledMotion captured = model.sampleSettledMotion(
                            drawnSettledMotion.shown != null ? drawnSettledMotion.shown : warmBasis,
                            drawnSettledMotion.scratch);
                    if (live.getAsBoolean()) {
                        drawnSettledMotion.scratch = drawnSettledMotion.shown;
                        drawnSettledMotion.shown = captured;
                        warmBasis = null;
                    } else {
                        drawnSettledMotion.scratch = captured;
                    }
                }
                if (drawnHair != null) {
                    Model.HairState captured = model.sampleHair(drawnHair.scratch);
                    if (live.getAsBoolean()) {
                        drawnHair.scratch = drawnHair.shown;
                        drawnHair.shown = captured;
                    } else {
                        drawnHair.scratch = captured;
                    }
                }
            }
            Consumer<BooleanSupplier> receipt = bodyReceipt;
            bodyReceipt = null;
            if (receipt != null) receipt.accept(live);
            ClassicMotionState.DrawOrder order = drawnOrder;
            drawnOrder = null;
            long trackStart = drawnTrackStart;
            if (order != null && motion.swapped(order, live, drawnBodyLength, drawnLipLength, drawnBodyBlendAt, trackStart)) {
                long swappedAt = SystemClock.elapsedRealtime();
                drawnEffect = () -> order.effect.shown(live, swappedAt, trackStart);
            }
        }

        @Override public Runnable frameEffect() {
            Runnable effect = drawnEffect;
            drawnEffect = null;
            return effect;
        }

        @Override public void fadingBody(String key, int in, int out, long start, long interrupted) {
            model.fadingBody(key, in, out, start, interrupted);
        }

        @Override public void fadingBody(String key, int in, int out, long start,
                long fadePreviousAt, long interrupted) {
            model.fadingBody(key, in, out, start, fadePreviousAt, interrupted);
        }

        @Override public void close() {
            bodyReceipt = null;
            try {
                if (model != null) model.release();
            } finally {
                if (window != null) window.close();
            }
        }
    }
}
