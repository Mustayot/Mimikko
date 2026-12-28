package org.mimikko.launcher.companion;

import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.Predicate;

/** Serial GL owner. UI invalidates the token immediately, never waits on a draw. */
final class ClassicRenderLoop {
    /** Explicitly reported by EGL swap, never a model, decoder or held-frame error. */
    static final class ContextLost extends IllegalStateException {
        private static final long serialVersionUID = 1L;
    }

    interface Queue {
        void post(Runnable work);
        long nowMillis();
        void nextFrame(Runnable work, long delayMillis);
    }

    interface Scene {
        void open();
        default void bodyWindow(BooleanSupplier live) {}
        void idle();
        void body(String key, int fadeIn, int fadeOut, long start);
        default void stageBody(String key, int in, int out, long start, BooleanSupplier canConsume,
                Consumer<BooleanSupplier> receipt) {
            if (canConsume.getAsBoolean()) body(key, in, out, start);
        }
        default void restoreBody(String key, int in, int out, long start) { body(key, in, out, start); }
        default void restoreBody(String key, int in, int out, long start, long fadePreviousAt) {
            restoreBody(key, in, out, start);
        }
        default void frameSwapped(BooleanSupplier live) {}
        default Runnable frameEffect() { return null; }
        default void fadingBody(String key, int in, int out, long start, long interrupted) {}
        default void fadingBody(String key, int in, int out, long start, long fadePreviousAt, long interrupted) {
            fadingBody(key, in, out, start, interrupted);
        }
        void lip(String key, long start);
        ClassicFrame draw();
        void close();
    }

    private final Queue gl;
    private final Consumer<Runnable> ui;
    private volatile Run current;
    // Only touched on the GL queue. In particular, the context is current for close().
    private Run owner;

    ClassicRenderLoop(Queue gl, Consumer<Runnable> ui) {
        this.gl = gl;
        this.ui = ui;
    }

    /** UI calls. Changing owner retires any preceding Home, even across Activity recreation. */
    void start(ClassicPerformer.Presentation target, Scene scene, Consumer<Scene> restore,
            Consumer<BooleanSupplier> onError) {
        start(target, scene, restore, onError, false);
    }

    void start(ClassicPerformer.Presentation target, Scene scene, Consumer<Scene> restore,
            Consumer<BooleanSupplier> onError, boolean held) {
        start(target, scene, restore, onError, held, false, ignored -> false);
    }

    void start(ClassicPerformer.Presentation target, Scene scene, Consumer<Scene> restore,
            Consumer<BooleanSupplier> onError, boolean held, boolean replacement,
            Predicate<BooleanSupplier> recoverContext) {
        Run last = current;
        if (last != null) stop(last.target);
        Run run = new Run(target, scene, restore, onError, held, replacement, recoverContext);
        current = run;
        gl.post(run);
    }

    /** An exact held window can be released only after its first successful swap. UI only. */
    boolean accept(ClassicPerformer.Presentation target, BooleanSupplier presented) {
        Run run = current;
        if (run == null || run.target != target || !run.held || !run.published
                || !presented.getAsBoolean()) return false;
        run.held = false;
        gl.post(run);
        return true;
    }

    // The initial held swap is transparent, even though it has a valid action frame.
    // UI only: expose one stable lease after the first *unmasked* pose has been published.
    BooleanSupplier inputWindow(ClassicPerformer.Presentation target) {
        Run run = current;
        return run != null && run.target == target && run.inputFrame() != null
                ? run.liveWindow : null;
    }

    void stop(ClassicPerformer.Presentation target) {
        Run run = current;
        if (run == null || run.target != target) return;
        current = null;
        finishStop(run);
    }

    /** UI only. Order an exact same-surface size replacement against a GL failure. */
    boolean stopForResize(ClassicPerformer.Presentation target, Scene scene) {
        Run run = current;
        if (run == null || run.target != target || run.scene != scene) return false;
        boolean mayCarryPaint;
        synchronized (run) {
            mayCarryPaint = !run.failed && !run.held;
            current = null;
        }
        finishStop(run);
        return mayCarryPaint;
    }

    /** Take no pixels; revoke a quiescent already shown producer before the view can be retained. */
    boolean stopForBackdrop(ClassicPerformer.Presentation target, Scene scene) {
        Run run = current;
        if (run == null || run.target != target || run.scene != scene) return false;
        synchronized (run) {
            if (run.inWorker || run.inputFrame() == null) return false;
            current = null;
        }
        finishStop(run);
        return true;
    }

    private void finishStop(Run run) {
        run.target.lost();
        gl.post(run::dispose);
    }

    void command(ClassicPerformer.Presentation target, Consumer<Scene> command) {
        Run run = current;
        if (run == null || run.target != target || run.held) return;
        gl.post(() -> {
            if (owner != run || run.held || !run.enterWorker()) return;
            try {
                command.accept(run.scene);
            } catch (RuntimeException | LinkageError failure) {
                run.fail(false);
            } finally {
                run.leaveWorker();
            }
        });
    }

    private static final class SwappedPose {
        final ClassicFrame frame; // Null is a real publication removing hit geometry.
        final boolean masked;

        SwappedPose(ClassicFrame frame, boolean masked) {
            this.frame = frame;
            this.masked = masked;
        }
    }

    private final class Run implements Runnable {
        final ClassicPerformer.Presentation target;
        final Scene scene;
        final Consumer<Scene> restore;
        final Consumer<BooleanSupplier> onError;
        final Predicate<BooleanSupplier> recoverContext;
        final boolean replacement;
        final BooleanSupplier liveWindow = this::live;
        final AtomicBoolean deliveryQueued = new AtomicBoolean();
        volatile SwappedPose latestPose;
        volatile boolean held;
        boolean published, unmaskedPublished; // UI only
        private boolean inWorker; // Guarded by this; UI never waits for actual scene work.

        Run(ClassicPerformer.Presentation target, Scene scene, Consumer<Scene> restore,
                Consumer<BooleanSupplier> onError, boolean held, boolean replacement,
                Predicate<BooleanSupplier> recoverContext) {
            this.replacement = replacement;
            this.recoverContext = recoverContext;
            this.held = held;
            this.target = target;
            this.scene = scene;
            this.restore = restore;
            this.onError = onError;
        }

        private synchronized boolean enterWorker() {
            if (!live()) return false;
            inWorker = true;
            return true;
        }

        private synchronized void leaveWorker() { inWorker = false; }

        @Override public void run() {
            if (!enterWorker()) return;
            try {
                long started = gl.nowMillis();
                if (owner != this) {
                    owner = this;
                    scene.open();
                    scene.bodyWindow(liveWindow);
                    if (this != current) return;
                    restore.accept(scene);
                }
                if (this != current) return;
                ClassicFrame frame = scene.draw();
                // Read before publishing. If the UI accepts immediately, accept() alone schedules
                // the follow-up frame; no autonomous GL work may invalidate the sealed trial.
                boolean sealed = held;
                if (!sealed && frame != null && live()) scene.frameSwapped(liveWindow);
                // Publish the swap before delivering any corresponding UI/audio effect.
                latestPose = new SwappedPose(frame, sealed);
                if (deliveryQueued.compareAndSet(false, true)) ui.accept(this::deliverPose);
                Runnable effect = scene.frameEffect();
                if (effect != null) ui.accept(effect);
                // L3 Live2dRenderer waits only the remainder of a 16 ms frame. Even
                // an overrun posts one queued frame, never a synchronous catch-up loop.
                if (!sealed && live()) {
                    long spent = gl.nowMillis() - started;
                    gl.nextFrame(this, Math.max(0L, 16L - spent));
                }
            } catch (ContextLost unavailable) {
                fail(true);
            } catch (RuntimeException | LinkageError failure) {
                fail(false);
            } finally {
                leaveWorker();
            }
        }

        private void deliverPose() {
            // Clear before reading the swap so a concurrent draw cannot lose its notification.
            deliveryQueued.set(false);
            if (!live()) return;
            SwappedPose pose = latestPose;
            // A recovered producer can swap before it has replacement geometry. Do not
            // make its UI/audio lease observable until a current unmasked pose exists.
            if (replacement && !published && (pose.masked || pose.frame == null)) return;
            published = true;
            if (!pose.masked && pose.frame != null) unmaskedPublished = true;
            target.presentWindow(liveWindow, this::inputFrame);
        }

        /** UI query of the exact admitted run, independent of this frame's notification order. */
        private ClassicFrame inputFrame() {
            SwappedPose pose = latestPose;
            return unmaskedPublished && pose != null && !pose.masked && live() ? pose.frame : null;
        }

        private volatile boolean failed;

        private boolean live() { return this == current && !failed; }

        void fail(boolean contextLost) {
            synchronized (this) {
                failed = true;
            }
            dispose();
            ui.accept(() -> {
                if (this != current) return;
                // Invalidate hits and audio immediately. A later frame must earn a new lease.
                target.lost();
                BooleanSupplier exact = () -> this == current;
                if (!exact.getAsBoolean()) return;
                if (contextLost && unmaskedPublished && !held) {
                    try {
                        if (recoverContext.test(exact)) return;
                    } catch (RuntimeException | LinkageError unavailable) {
                        // A refused restart follows the ordinary failure handling below.
                    }
                }
                if (exact.getAsBoolean()) onError.accept(exact);
            });
        }

        void dispose() {
            if (owner != this) return;
            owner = null;
            try {
                scene.close();
            } catch (RuntimeException | LinkageError unavailable) {
                // This run is already retired. Never tear down a replacement.
            }
        }
    }
}
