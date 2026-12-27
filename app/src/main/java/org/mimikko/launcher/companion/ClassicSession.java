package org.mimikko.launcher.companion;

/**
 * One already-prepared client surface. UI thread only.
 * The owner resolves inputs and service policy before dispatch; this class opens no files.
 */
final class ClassicSession {
    interface Backend {
        // Queue work on the owning media/GL threads; do not synchronously call back into Home.
        void resume();
        void pause();
        void release();
        void idle();
        default boolean canDispatch() { return true; }
        // One timestamp for all requested queues, even if rendering or decoding starts later.
        default void begin(long elapsedMillis, int duration) {}
        void voice(String key);
        // Replace the lip queue. A null key means clear only.
        void lip(String key, int fadeIn, int fadeOut);
        void body(String key, int fadeIn, int fadeOut);
        default void omitBody() {}
    }

    interface Timer {
        long now();
        boolean schedule(Runnable callback, long delay);
        void cancel(Runnable callback);
    }

    /** Resolved ServantOrder subset. Null means absent, not a path to guess or download. */
    static final class Order {
        final int priority;
        final int duration;
        final String voice;
        final String lip;
        final String body;
        final int fadeIn;
        final int fadeOut;

        Order(int priority, int duration, String voice, String lip, String body, int in, int out) {
            this.priority = priority;
            this.duration = duration;
            this.voice = voice;
            this.lip = lip;
            this.body = body;
            fadeIn = in == 0 ? 2000 : in;
            fadeOut = out == 0 ? 2000 : out;
        }
    }

    private final Backend backend;
    private final Timer timer;
    private final Runnable onReleased;
    private boolean active;
    private boolean closed;
    private int priority;
    private long deadline;
    private int lastClient;
    private boolean audible;
    private Runnable pending;

    ClassicSession(Backend backend, Timer timer, Runnable onReleased) {
        this.backend = backend;
        this.timer = timer;
        this.onReleased = onReleased;
    }

    boolean closed() { return closed; }

    void resume() {
        if (active || closed) return;
        active = true;
        try {
            backend.resume();
            backend.idle();
        } catch (RuntimeException failure) {
            release();
        }
    }

    boolean submitAction(int client, ClassicActions actions, String name, boolean sleeping,
            String timeCode, boolean soundAllowed) {
        if (!active || closed || client < 0 || !backend.canDispatch()) return false;
        Order order = actions.choose(name, sleeping, timeCode, value -> admits(client, value));
        return order != null && submit(client, order, soundAllowed);
    }

    // L3 ServantControllerService.ak: a different live client can preempt a silent order.
    private boolean admits(int client, int value) {
        return pending == null || value > priority || timer.now() >= deadline
                || (client != lastClient && !audible);
    }

    /** Preserve the legacy voice-key exception; even a declared lip file does not run for it. */
    static boolean usesLip(String voice) { return voice != null && !voice.contains("complete"); }

    boolean submit(int client, Order order, boolean soundAllowed) {
        if (!active || closed || client < 0 || order.duration < 0 || !backend.canDispatch()) return false;
        if (!admits(client, order.priority)) return false;
        cancelIdle();
        priority = order.priority;
        lastClient = client;
        audible = soundAllowed && order.voice != null;
        try {
            backend.begin(timer.now(), order.duration);
            // A bodyless winner still displaces the pending body before posting its voice and lips.
            if (order.body == null) backend.omitBody();
            // Manager.a and aud.eS: mute affects audio, not the existence of a lip track.
            if (audible) backend.voice(order.voice);
            if (order.voice != null) {
                backend.lip(usesLip(order.voice) ? order.lip : null, 0, 0);
            }
            if (order.body != null) backend.body(order.body, order.fadeIn, order.fadeOut);

            // cM uses elapsed time for admission but schedules the idle request 10 ms later.
            deadline = timer.now() + order.duration;
            pending = new Runnable() {
                @Override public void run() {
                    if (pending != this) return;
                    pending = null;
                    try {
                        backend.idle();
                    } catch (RuntimeException failure) {
                        release();
                    }
                }
            };
            if (timer.schedule(pending, order.duration + 10L)) return true;
            pending = null;
        } catch (RuntimeException failure) {
            // Quarantine the failed surface, not the launcher.
        }
        release();
        return false;
    }

    private void cancelIdle() {
        if (pending != null) timer.cancel(pending);
        pending = null;
    }

    void pause() {
        if (!active) return;
        active = false;
        cancelIdle();
        try {
            backend.pause();
        } catch (RuntimeException failure) {
            release();
        }
    }

    void release() {
        if (closed) return;
        closed = true;
        pause();
        try {
            backend.release();
        } catch (RuntimeException failure) {
            // Already closed: never retry a failed backend or surface it as ready.
        } finally {
            onReleased.run();
        }
    }
}
