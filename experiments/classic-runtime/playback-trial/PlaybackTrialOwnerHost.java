package org.mimikko.launcher.companion;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.atomic.AtomicReference;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Failure injection at the staged factory boundaries and at the actual ClassicSession owner. */
public final class PlaybackTrialOwnerHost {
    private static int checks;

    private static void check(boolean success, String reason) {
        if (!success) throw new AssertionError(reason);
        checks++;
    }

    private static final class Bound implements ClassicSession.Backend, ClassicSession.Timer {
        final List<String> events = new ArrayList<>();
        final PlaybackTrialOwner owner;
        final ClassicSession session;

        Bound(Consumer<BooleanSupplier> observed) {
            owner = new PlaybackTrialOwner(observed);
            owner.ownSurface(() -> events.add("staged surface"));
            owner.ownVoice(() -> events.add("staged voice"));
            session = new ClassicSession(this, this, () -> owner.sessionReleased(() -> events.add("released")));
            owner.transfer(session);
            session.resume();
        }

        @Override public void resume() { events.add("resume"); }
        @Override public void pause() { events.add("pause"); }
        @Override public void release() { events.add("session release"); }
        @Override public void idle() {}
        @Override public void voice(String key) {}
        @Override public void lip(String key, int in, int out) {}
        @Override public void body(String key, int in, int out) {}
        @Override public long now() { return 0; }
        @Override public boolean schedule(Runnable task, long delay) { return true; }
        @Override public void cancel(Runnable task) {}

        void closedExactlyOnce() {
            owner.close();
            owner.close();
            check(session.closed() && events.equals(Arrays.asList("resume", "pause", "session release",
                    "released")), "only the exact transferred session releases");
        }
    }

    private static void rejected(Runnable action, RuntimeException expected) {
        try {
            action.run();
            throw new AssertionError("Expected failure");
        } catch (RuntimeException failed) {
            check(failed == expected, "same failure");
        }
    }

    public static void main(String[] args) throws Exception {
        List<String> stages = new ArrayList<>();
        RuntimeException injection = new IllegalStateException("injected");
        PlaybackTrialOwner staged = new PlaybackTrialOwner(ignored -> {});
        // Same staged setup path as the trial, before any voice can be handed off.
        rejected(() -> staged.setup(() -> {
            staged.ownSurface(() -> stages.add("surface"));
            throw injection;
        }), injection);
        staged.close();
        check(stages.equals(Collections.singletonList("surface")), "constructor failure rolls back its surface");

        stages.clear();
        PlaybackTrialOwner partial = new PlaybackTrialOwner(ignored -> {});
        partial.ownSurface(() -> stages.add("surface"));
        partial.ownVoice(() -> { stages.add("voice"); throw injection; });
        rejected(partial::close, injection);
        partial.close();
        check(stages.equals(Arrays.asList("voice", "surface")), "reverse cleanup despite release failure");

        Bound passive = new Bound(lease -> check(lease.getAsBoolean(), "render identity still current"));
        passive.owner.failed(() -> true);
        check(passive.session.closed(), "passive observer cannot strand session");
        passive.closedExactlyOnce();

        Bound throwing = new Bound(lease -> { throw injection; });
        throwing.owner.failed(() -> true);
        check(throwing.session.closed(), "throwing observer cannot strand session");
        throwing.closedExactlyOnce();

        boolean[] old = {false};
        int[] reports = {0};
        Bound stale = new Bound(lease -> reports[0]++);
        stale.owner.failed(() -> old[0]);
        check(reports[0] == 0 && !stale.session.closed(), "old queued callback is ignored");
        stale.closedExactlyOnce();

        old[0] = true;
        Bound sameSessionNewRun = new Bound(lease -> {
            old[0] = false; // Observer has synchronously replaced this session's render run.
            check(!lease.getAsBoolean(), "reported lease expires on replacement");
        });
        sameSessionNewRun.owner.failed(() -> old[0]);
        check(!sameSessionNewRun.session.closed(), "recheck protects newer run on the same session");
        sameSessionNewRun.closedExactlyOnce();

        Bound[] active = new Bound[1];
        int[] nested = {0};
        BooleanSupplier current = () -> true;
        active[0] = new Bound(lease -> {
            nested[0]++;
            active[0].owner.failed(current);
            active[0].owner.close();
            check(!lease.getAsBoolean(), "close invalidates all outstanding reports");
        });
        active[0].owner.failed(current);
        check(nested[0] == 1, "recursive report does not redispatch or release twice");
        active[0].closedExactlyOnce();

        Bound[] replacement = new Bound[1];
        old[0] = true;
        int[] replacements = {0};
        replacement[0] = new Bound(lease -> {
            if (++replacements[0] == 1) {
                old[0] = false;
                replacement[0].owner.failed(() -> true);
            }
        });
        replacement[0].owner.failed(() -> old[0]);
        check(replacements[0] == 2 && replacement[0].session.closed(),
                "a new reentrant current-run failure must not be suppressed by the old report");
        replacement[0].closedExactlyOnce();

        Bound offThread = new Bound(ignored -> { throw new AssertionError("cross-thread observer"); });
        AtomicReference<Throwable> thrown = new AtomicReference<>();
        Thread wrong = new Thread(() -> {
            try { offThread.owner.failed(() -> true); }
            catch (Throwable failure) { thrown.set(failure); }
        });
        wrong.start();
        wrong.join();
        check(thrown.get() instanceof IllegalStateException && !offThread.session.closed(),
                "cross-thread render callback is rejected before mutating state");
        offThread.closedExactlyOnce();

        System.out.println("PASS: " + checks + " playback owner teardown checks");
    }
}
