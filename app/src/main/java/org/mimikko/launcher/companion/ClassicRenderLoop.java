package org.mimikko.launcher.companion;

import java.util.concurrent.atomic.AtomicReference;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Serial GL owner. UI invalidates the token immediately, never waits on a draw. */
final class ClassicRenderLoop {
    interface Queue {
        void post(Runnable work);
        long nowMillis();
        void nextFrame(Runnable work, long delayMillis);
    }

    interface Scene {
        void open();
        void idle();
        void body(String key, int fadeIn, int fadeOut, long start);
        default void fadingBody(String key, int in, int out, long start, long interrupted) {}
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
        Run last = current;
        if (last != null) stop(last.target);
        Run run = new Run(target, scene, restore, onError, held);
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
        return run != null && run.target == target && run.inputReady && run.live()
                ? run.liveWindow : null;
    }

    void stop(ClassicPerformer.Presentation target) {
        Run run = current;
        if (run == null || run.target != target) return;
        current = null;
        target.lost();
        gl.post(run::dispose);
    }

    void command(ClassicPerformer.Presentation target, Consumer<Scene> command) {
        Run run = current;
        if (run == null || run.target != target || run.held) return;
        gl.post(() -> {
            if (run != current || owner != run || run.failed || run.held) return;
            try {
                command.accept(run.scene);
            } catch (RuntimeException | LinkageError failure) {
                run.fail();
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
        final BooleanSupplier liveWindow = this::live;
        final AtomicReference<SwappedPose> pendingPose = new AtomicReference<>();
        volatile boolean held;
        boolean published, inputReady; // UI only

        Run(ClassicPerformer.Presentation target, Scene scene, Consumer<Scene> restore,
                Consumer<BooleanSupplier> onError, boolean held) {
            this.held = held;
            this.target = target;
            this.scene = scene;
            this.restore = restore;
            this.onError = onError;
        }

        @Override public void run() {
            if (this != current || failed) return;
            try {
                long started = gl.nowMillis();
                if (owner != this) {
                    owner = this;
                    scene.open();
                    if (this != current) return;
                    restore.accept(scene);
                }
                if (this != current) return;
                ClassicFrame frame = scene.draw();
                // Read before publishing. If the UI accepts immediately, accept() alone schedules
                // the follow-up frame; no autonomous GL work may invalidate the sealed trial.
                boolean sealed = held;
                // An input confirmation waiting on the UI must not see a backlog of old hit areas.
                // The first swap posts a delivery; later swaps replace only its geometry.
                if (pendingPose.getAndSet(new SwappedPose(frame, sealed)) == null) {
                    ui.accept(this::deliverPose);
                }
                // L3 Live2dRenderer waits only the remainder of a 16 ms frame. Even
                // an overrun posts one queued frame, never a synchronous catch-up loop.
                if (!sealed && live()) {
                    long spent = gl.nowMillis() - started;
                    gl.nextFrame(this, Math.max(0L, 16L - spent));
                }
            } catch (RuntimeException | LinkageError failure) {
                fail();
            }
        }

        private void deliverPose() {
            // Clearing before the callback lets a concurrent draw queue the next delivery,
            // including when presentation synchronously accepts a held trial or retires this run.
            SwappedPose pose = pendingPose.getAndSet(null);
            if (!live()) return;
            published = true;
            inputReady = !pose.masked && pose.frame != null;
            target.present(pose.frame, liveWindow);
        }

        private volatile boolean failed;

        private boolean live() { return this == current && !failed; }

        void fail() {
            failed = true;
            dispose();
            ui.accept(() -> {
                if (this != current) return;
                // Retain the failed run identity until the deferred Home handler or replacement.
                target.lost();
                onError.accept(() -> this == current);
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
