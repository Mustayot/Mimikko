package org.mimikko.launcher.companion;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;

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
    }

    // Implementations hold only immutable, qualified bindings, never an Activity or GL context.
    interface Prepared {
        ClassicHomePlayback.PreparedSurface create(Context context, Consumer<BooleanSupplier> failed);
        List<ClassicActionTiming.Band> schedule();
    }

    interface Loader {
        // null = no local pair. A bad pair is an error, not a successful empty export.
        Prepared load() throws IOException;
    }

    private static final class Process {
        static final Executor WORK = Executors.newSingleThreadExecutor();
        static final Handler UI = new Handler(Looper.getMainLooper());
        static final State STATE = new State(WORK, UI::post);
    }

    private ClassicReadiness() {}

    /** UI thread. No disk access. */
    public static Snapshot current() { return Process.STATE.current; }

    /** UI thread. Completion is posted even for cached results. Cancel from the UI thread. */
    public static Request prepare(Context context, Callback callback) {
        Context app = context.getApplicationContext();
        return Process.STATE.prepare(() -> ClassicRuntime.load(app), callback);
    }

    static void failed(Snapshot snapshot) { Process.STATE.failed(snapshot); }

    /** Only the worker's load runs off the UI executor. Share it across overlapping consumers. */
    static final class State {
        private final Executor worker;
        private final Executor ui;
        private Snapshot current = new Snapshot(0, null, "missing");
        private Batch pending;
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

        private void finish(Batch batch, Snapshot snapshot) {
            if (pending != batch) return;
            pending = null;
            current = snapshot;
            for (Ticket ticket : batch.tickets) ticket.deliver(current);
        }

        void failed(Snapshot snapshot) {
            if (snapshot == current && current.ready) {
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
