package org.mimikko.launcher.companion;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Process-local capability. Never persist readiness or infer it from a file count. */
public final class ClassicReadiness {
    static final long WARDROBE_TIMEOUT_MS = 10_000;
    public interface Callback { void onResult(Snapshot snapshot); }
    public interface Request { void cancel(); }

    public static final class Snapshot {
        public final long generation;
        public final boolean ready;
        public final String reason;
        final Prepared prepared;

        private Snapshot(long generation, Prepared prepared, String reason) {
            this.generation = generation;
            this.prepared = prepared;
            ready = prepared != null;
            this.reason = reason;
        }

        /** First Run accepts only a prepared original catalog binding, never a visual or fixture. */
        public boolean isPreparedOriginal() { return wardrobe() != null; }

        ClassicWardrobe.Binding wardrobe() {
            return prepared instanceof ClassicWardrobe.Binding ? (ClassicWardrobe.Binding) prepared : null;
        }
    }

    // Implementations hold only immutable, qualified bindings, never an Activity or GL context.
    interface Prepared {
        ClassicHomePlayback.PreparedSurface create(Context context, Consumer<BooleanSupplier> failed);
        // Separate M128 mode 1. A provider without this route must not reuse a Home surface.
        default ClassicHomePlayback.PreparedSurface createPage(Context context,
                Consumer<BooleanSupplier> failed) { return null; }
        List<ClassicActionTiming.Band> schedule();
        default ClassicAppearance appearance() { return null; }
        default ClassicVoiceProfile voiceProfile() { return null; }
        default boolean l3Activities() { return false; }
    }

    interface Loader {
        // null = no local pair. A bad pair is an error, not a successful empty export.
        Prepared load() throws IOException;
    }

    private static final class Process {
        static final Executor WORK = Executors.newSingleThreadExecutor();
        static final Handler UI = new Handler(Looper.getMainLooper());
        static final State STATE = new State(WORK, UI::post);
        static final ClassicSession.Timer DEADLINES = new ClassicSession.Timer() {
            @Override public long now() { return SystemClock.elapsedRealtime(); }
            @Override public boolean schedule(Runnable callback, long delay) {
                return UI.postDelayed(callback, delay);
            }
            @Override public void cancel(Runnable callback) { UI.removeCallbacks(callback); }
        };
    }

    private ClassicReadiness() {}

    /** Cheap build capability check, not a readiness or file check. */
    public static boolean hasOriginalSource() { return ClassicRuntime.configured(); }

    /** UI thread. No disk access. */
    public static Snapshot current() { return Process.STATE.current; }

    /** Stable local identity from committed selection, never a staged renderer or a display name. */
    public static String selectedHomeRole() {
        if (!hasOriginalSource()) return null;
        ClassicWardrobe.Binding selected = current().wardrobe();
        return selected == null ? null : selected.appearance().servant;
    }

    /** UI thread. Completion is posted even for cached results. Cancel from the UI thread. */
    public static Request prepare(Context context, Callback callback) {
        Context app = context.getApplicationContext();
        return Process.STATE.prepare(() -> ClassicRuntime.load(app), callback);
    }

    /** Local cold preparation never borrows or publishes the shared Home snapshot. */
    static Request prepareSelectedForeground(Context context, Consumer<ColdSelection> callback) {
        Context app = context.getApplicationContext();
        return Process.STATE.prepareSelected(() -> ClassicRuntime.load(app), callback);
    }

    static Request verifySelectedForeground(ColdSelection selection, Consumer<Boolean> callback) {
        return Process.STATE.verifySelected(selection, callback);
    }

    static boolean currentColdSelection(ColdSelection selection) {
        return selection != null && selection.epoch == current();
    }

    static final class ColdSelection {
        private final Snapshot epoch;
        final ClassicWardrobe.Binding binding;

        private ColdSelection(Snapshot epoch, ClassicWardrobe.Binding binding) {
            this.epoch = epoch;
            this.binding = binding;
        }
    }

    static void failed(Snapshot snapshot) { Process.STATE.failed(snapshot); }

    static Request select(Snapshot expected, ClassicWardrobe.Choice choice, Consumer<Trial> callback,
            Runnable aborted) {
        return Process.STATE.select(expected, choice, callback, Process.DEADLINES, aborted);
    }

    // The foreground color sheet's explicit click can reapply even the checked row (L3).
    static Request selectFromColorSheet(Snapshot expected, ClassicWardrobe.Choice choice,
            Consumer<Trial> callback, Runnable aborted) {
        return Process.STATE.selectFromColorSheet(expected, choice, callback, Process.DEADLINES, aborted);
    }

    static Request switchRole(Snapshot expected, ClassicWardrobe.Role target,
            Consumer<Trial> callback, Runnable aborted) {
        return Process.STATE.switchRole(expected, target, callback, Process.DEADLINES, aborted);
    }

    static Request switchVoice(Snapshot expected, ClassicWardrobe.Voice voice,
            Consumer<Trial> callback, Runnable aborted) {
        return Process.STATE.switchVoice(expected, voice, callback, Process.DEADLINES, aborted);
    }

    static Snapshot commit(Trial trial, BooleanSupplier presented) {
        return Process.STATE.commit(trial, presented);
    }

    /** A loaded replacement that has not published readiness or changed the durable selection. */
    static final class Trial implements Request {
        final Snapshot base;
        private final State state;
        private final ClassicSession.Timer clock;
        private final Runnable aborted;
        private final Runnable timeout;
        private final long deadline;
        private volatile boolean cancelled;
        private boolean armed;
        private ClassicWardrobe.Binding staged;

        Trial(State state, Snapshot base, ClassicSession.Timer clock, Runnable aborted) {
            this.state = state;
            this.base = base;
            this.clock = clock;
            this.aborted = aborted;
            deadline = clock.now() + WARDROBE_TIMEOUT_MS;
            timeout = () -> state.abort(this);
        }

        Prepared prepared() { return staged; }

        boolean expired() { return clock.now() >= deadline; }

        @Override public void cancel() {
            if (cancelled) return;
            cancelled = true;
            if (armed) clock.cancel(timeout);
            if (state.trial == this) state.trial = null;
        }
    }

    /** Only the worker's load runs off the UI executor. Share it across overlapping consumers. */
    static final class State {
        private final Executor worker;
        private final Executor ui;
        private Snapshot current = new Snapshot(0, null, "missing");
        private Batch pending;
        private Trial trial;
        private long sequence;

        State(Executor worker, Executor ui) {
            this.worker = worker;
            this.ui = ui;
        }

        Snapshot current() { return current; }

        Request prepare(Loader loader, Callback callback) {
            Ticket ticket = new Ticket(callback);
            if (current.ready) {
                ui.execute(() -> ticket.deliver(current));
            } else if (pending != null) {
                pending.tickets.add(ticket);
            } else {
                Batch batch = new Batch(++sequence);
                pending = batch;
                batch.tickets.add(ticket);
                worker.execute(() -> {
                    if (batch.cancelled) return;
                    Snapshot result;
                    try {
                        Prepared prepared = loader.load();
                        result = new Snapshot(batch.id, prepared, prepared == null ? "missing" : "ready");
                    } catch (IOException | RuntimeException | LinkageError unavailable) {
                        result = new Snapshot(batch.id, null, "error");
                    }
                    Snapshot completed = result;
                    ui.execute(() -> finish(batch, completed));
                });
            }
            return ticket;
        }

        Request prepareSelected(Loader loader, Consumer<ColdSelection> callback) {
            return readSelected(current, loader, callback);
        }

        Request verifySelected(ColdSelection selection, Consumer<Boolean> callback) {
            return readSelected(selection.epoch, () -> selection.binding, checked -> callback.accept(checked != null));
        }

        // A cold read has its own ticket and only observes shared generations. Even a default
        // returned by the loader, or a valid result after cancellation, cannot publish to Home.
        private Request readSelected(Snapshot epoch, Loader loader, Consumer<ColdSelection> callback) {
            ColdReply reply = new ColdReply();
            if (epoch != current) {
                ui.execute(() -> { if (!reply.cancelled) callback.accept(null); });
                return reply;
            }
            worker.execute(() -> {
                if (reply.cancelled) return;
                ColdSelection result = null;
                try {
                    Prepared prepared = loader.load();
                    if (prepared instanceof ClassicWardrobe.Binding) {
                        ClassicWardrobe.Binding binding = (ClassicWardrobe.Binding) prepared;
                        if (binding.stillStoredSelection()) result = new ColdSelection(epoch, binding);
                    }
                } catch (IOException | RuntimeException | LinkageError unavailable) {
                    // A verify-only failure grants nothing and does not change shared readiness.
                }
                ColdSelection checked = result;
                ui.execute(() -> {
                    if (!reply.cancelled) callback.accept(current == epoch ? checked : null);
                });
            });
            return reply;
        }

        private static final class ColdReply implements Request {
            volatile boolean cancelled;

            @Override public void cancel() { cancelled = true; }
        }

        private void finish(Batch batch, Snapshot snapshot) {
            if (pending != batch) return;
            pending = null;
            current = snapshot;
            for (Ticket ticket : batch.tickets) ticket.deliver(current);
        }

        Request select(Snapshot expected, ClassicWardrobe.Choice choice, Consumer<Trial> callback,
                ClassicSession.Timer clock, Runnable aborted) {
            return select(expected, choice, null, null, callback, clock, aborted, false);
        }

        Request selectFromColorSheet(Snapshot expected, ClassicWardrobe.Choice choice,
                Consumer<Trial> callback, ClassicSession.Timer clock, Runnable aborted) {
            return select(expected, choice, null, null, callback, clock, aborted, true);
        }

        Request switchRole(Snapshot expected, ClassicWardrobe.Role target,
                Consumer<Trial> callback, ClassicSession.Timer clock, Runnable aborted) {
            return select(expected, null, target, null, callback, clock, aborted, false);
        }

        Request switchVoice(Snapshot expected, ClassicWardrobe.Voice voice,
                Consumer<Trial> callback, ClassicSession.Timer clock, Runnable aborted) {
            return select(expected, null, null, voice, callback, clock, aborted, false);
        }

        private Request select(Snapshot expected, ClassicWardrobe.Choice choice,
                ClassicWardrobe.Role target, ClassicWardrobe.Voice voice,
                Consumer<Trial> callback, ClassicSession.Timer clock, Runnable aborted, boolean reselectCurrent) {
            // An already active role, stale window or foreign catalog cannot retire a live trial.
            // Check identity before touching the timer; the worker rechecks on load.
            ClassicWardrobe.Binding source = expected == current ? expected.wardrobe() : null;
            boolean valid = source != null && (voice != null ? source.canUseVoice(voice)
                    : target != null ? source.canSwitch(target)
                    : choice != null && source.catalog.option(choice.look) == choice
                            && (reselectCurrent || !choice.look.equals(source.appearance())));
            if (!valid) {
                boolean[] live = {true};
                ui.execute(() -> {
                    if (live[0]) callback.accept(null);
                });
                return () -> live[0] = false;
            }
            Trial request = new Trial(this, expected, clock, aborted);
            if (trial != null) abort(trial);
            trial = request;
            request.armed = clock.schedule(request.timeout, WARDROBE_TIMEOUT_MS);
            if (!request.armed) {
                abort(request);
                return request;
            }
            worker.execute(() -> {
                if (request.cancelled) return;
                ClassicWardrobe.Binding staged;
                try {
                    if (voice != null) staged = source.switchVoice(voice);
                    else if (target != null) staged = source.switchRole(target);
                    else staged = source.stage(choice);
                } catch (IOException | RuntimeException | LinkageError unavailable) {
                    staged = null;
                }
                ClassicWardrobe.Binding result = staged;
                ui.execute(() -> {
                    if (trial != request || expected != current) return;
                    if (request.expired()) {
                        abort(request);
                        return;
                    }
                    if (result == null) request.cancel();
                    else request.staged = result;
                    callback.accept(result == null ? null : request);
                });
            });
            return request;
        }

        private void abort(Trial request) {
            if (request != trial) return;
            request.cancel();
            ui.execute(request.aborted);
        }

        // Called on UI from the one-shot window. No further GL commands or frames can run during
        // this small atomic write; window changes and cancellation are serialized on this UI queue.
        Snapshot commit(Trial request, BooleanSupplier presented) {
            if (request == null || request != trial || request.base != current || request.staged == null) {
                return null;
            }
            if (request.expired()) {
                abort(request);
                return null;
            }
            if (!presented.getAsBoolean()) return null;
            request.cancel();
            try {
                if (!request.base.wardrobe().persist(request.staged)) return null;
            } catch (IOException | RuntimeException failure) {
                return null;
            }
            current = new Snapshot(++sequence, request.staged, "ready");
            return current;
        }

        void failed(Snapshot snapshot) {
            if (snapshot == current && current.ready) {
                if (trial != null) abort(trial);
                current = new Snapshot(++sequence, null, "error");
            }
        }

        private final class Batch {
            final long id;
            final List<Ticket> tickets = new ArrayList<>();
            volatile boolean cancelled;

            Batch(long id) { this.id = id; }
        }

        private final class Ticket implements Request {
            private Callback callback;

            Ticket(Callback callback) { this.callback = Objects.requireNonNull(callback); }

            void deliver(Snapshot value) {
                Callback receiver = callback;
                callback = null;
                if (receiver != null) receiver.onResult(value);
            }

            @Override public void cancel() {
                callback = null;
                if (pending != null && pending.tickets.remove(this) && pending.tickets.isEmpty()) {
                    pending.cancelled = true;
                    pending = null;
                }
            }
        }
    }
}
