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
        // Queried after dispatch, before this admission returns to the UI.
        default boolean awaitsOrderFrame() { return false; }
        // One timestamp for all requested queues, even if rendering or decoding starts later.
        default void begin(long elapsedMillis, int duration) {}
        void voice(String key);
        // Replace the lip queue. A null key means clear only.
        void lip(String key, int fadeIn, int fadeOut);
        void body(String key, int fadeIn, int fadeOut);
        default void omitBody() {}
        default void dispatch(Order order, boolean audible, long start) {
            begin(start, order.duration);
            if (order.body == null) omitBody();
            if (audible) voice(order.voice);
            // Mute does not remove the original mouth curve.
            if (order.voice != null) lip(usesLip(order.voice) ? order.lip : null, 0, 0);
            if (order.body != null) body(order.body, order.fadeIn, order.fadeOut);
        }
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

    /** Only short-lived admission state is shared. No role, playback or window references. */
    static final class Admission {
        private Accepted accepted;
    }

    private static final class Accepted {
        final Object owner, admissionClient;
        final int client, priority;
        final boolean audible;
        long end; // UI only: provisional until this exact ordinary order is acknowledged.

        Accepted(Object owner, Object admissionClient, int client, int priority, boolean audible, long end) {
            this.owner = owner;
            this.admissionClient = admissionClient;
            this.client = client;
            this.priority = priority;
            this.audible = audible;
            this.end = end;
        }
    }

    private final Backend backend;
    private final Timer timer;
    private final Runnable onReleased;
    private final Object owner = new Object();
    private final Object admissionClient;
    private final Admission admission;
    private final boolean retainAdmission;
    private boolean active;
    private boolean closed;
    private Runnable pending;
    private Accepted completionOrder;
    private Runnable completion;

    ClassicSession(Backend backend, Timer timer, Runnable onReleased) {
        this(backend, timer, onReleased, null);
    }

    ClassicSession(Backend backend, Timer timer, Runnable onReleased, Admission sharedAdmission) {
        this(backend, timer, onReleased, sharedAdmission, null);
    }

    /** A logical manager identity fences priority only; the actual session always owns its own output. */
    ClassicSession(Backend backend, Timer timer, Runnable onReleased, Admission sharedAdmission,
            Object logicalClient) {
        this.backend = backend;
        this.timer = timer;
        this.onReleased = onReleased;
        retainAdmission = sharedAdmission != null;
        admission = retainAdmission ? sharedAdmission : new Admission();
        admissionClient = retainAdmission && logicalClient != null ? logicalClient : owner;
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
        return submitAction(client, actions, name, sleeping, timeCode, soundAllowed, null);
    }

    boolean submitAction(int client, ClassicActions actions, String name, boolean sleeping,
            String timeCode, boolean soundAllowed, Runnable onNaturalEnd) {
        if (!active || closed || client < 0 || !backend.canDispatch()) return false;
        Order order = actions.choose(name, sleeping, timeCode, value -> admits(client, value));
        return order != null && submit(client, order, soundAllowed, onNaturalEnd);
    }

    /**
     * If a qualified predecessor's still-live priority alone prevented this
     * idle, let the current owner try once at the controller's normal idle time.
     */
    boolean submitIdleAction(int client, ClassicActions actions, String name, String timeCode,
            boolean soundAllowed) {
        if (!active || closed || client < 0 || !backend.canDispatch()) return false;
        Accepted previous = admission.accepted;
        boolean[] blocked = {false};
        Order order = actions.choose(name, false, timeCode, priority -> {
            boolean allowed = admits(client, priority);
            blocked[0] |= !allowed;
            return allowed;
        });
        if (order != null) return submit(client, order, soundAllowed);
        if (retainAdmission && pending == null && blocked[0] && previous != null
                && previous == admission.accepted) {
            long delay = Math.max(0L, previous.end + 10L - timer.now());
            if (!scheduleIdle(previous, delay)) release();
        }
        return false;
    }

    // L3 ServantControllerService.ak: a different live client can preempt a silent order.
    private boolean admits(int client, int value) {
        Accepted previous = admission.accepted;
        return previous == null || value > previous.priority || timer.now() >= previous.end
                || ((previous.admissionClient != admissionClient || previous.client != client) && !previous.audible);
    }

    /** Preserve the legacy voice-key exception; even a declared lip file does not run for it. */
    static boolean usesLip(String voice) { return voice != null && !voice.contains("complete"); }

    boolean submit(int client, Order order, boolean soundAllowed) {
        return submit(client, order, soundAllowed, null);
    }

    private boolean submit(int client, Order order, boolean soundAllowed, Runnable onNaturalEnd) {
        if (!active || closed || client < 0 || order.duration < 0 || !backend.canDispatch()) return false;
        if (!admits(client, order.priority)) return false;
        cancelIdle();
        boolean audible = soundAllowed && order.voice != null;
        try {
            backend.dispatch(order, audible, timer.now());

            // Until a draw is acknowledged, retain the existing bounded admission cutoff.
            Accepted accepted = new Accepted(owner, admissionClient, client, order.priority, audible,
                    timer.now() + order.duration);
            if (backend.awaitsOrderFrame() || scheduleIdle(accepted, order.duration + 10L)) {
                admission.accepted = accepted;
                if (onNaturalEnd != null) {
                    completionOrder = accepted;
                    completion = onNaturalEnd;
                }
                return true;
            }
        } catch (RuntimeException failure) {
            // Quarantine the failed surface, not the launcher.
        }
        release();
        return false;
    }

    /** The backend reports only its exact current order's successful unmasked swap. */
    void orderPresented(long swappedAt, int duration) {
        Accepted accepted = admission.accepted;
        if (closed || !active || pending != null || accepted == null || accepted.owner != owner) return;
        // L3 cM sets both the priority cutoff and automatic idle from consumption.
        // This callback certifies the exact admitted order; delivery time is not draw time.
        accepted.end = swappedAt + duration;
        try {
            if (scheduleIdle(accepted, Math.max(0L, accepted.end + 10L - timer.now()))) return;
        } catch (RuntimeException failure) {
            // Treat scheduler failure like a refused dispatch timer.
        }
        release();
    }

    private boolean scheduleIdle(Accepted expires, long delay) {
        pending = new Runnable() {
            @Override public void run() {
                if (pending != this) return;
                pending = null;
                Runnable finished = completionOrder == expires ? completion : null;
                if (finished != null) cancelCompletion();
                // A predecessor or an older presentation cannot interrupt the next winner.
                if (admission.accepted != expires) return;
                if (!retainAdmission) admission.accepted = null;
                try {
                    backend.idle();
                    if (finished != null && active && !closed && backend.canDispatch()
                            && admission.accepted == (retainAdmission ? expires : null)) finished.run();
                } catch (RuntimeException failure) {
                    release();
                }
            }
        };
        if (timer.schedule(pending, delay)) return true;
        pending = null;
        return false;
    }

    /** Read-only ownership of this exact completion slot. */
    boolean ownsCompletion(Runnable callback) {
        return callback != null && active && !closed && completion == callback
                && completionOrder != null && completionOrder == admission.accepted;
    }

    /** A queued callback can still own its slot after its acknowledged natural deadline. */
    boolean canInheritCompletion(Runnable callback) {
        // No timer exists until an ordinary queued order receives its own shown frame.
        // Once scheduled, equality at the natural deadline is already too late to transfer.
        return ownsCompletion(callback)
                && (pending == null || timer.now() < completionOrder.end + 10L);
    }

    // A retired native window may not carry its navigation into a replacement view.
    void cancelCompletion() {
        completionOrder = null;
        completion = null;
    }

    private void cancelIdle() {
        cancelCompletion();
        if (pending != null) timer.cancel(pending);
        pending = null;
    }

    void pause() {
        if (!active) return;
        active = false;
        cancelIdle();
        if (!retainAdmission) admission.accepted = null;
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
