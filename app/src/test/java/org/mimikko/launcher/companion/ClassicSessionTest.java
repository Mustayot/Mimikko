package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import org.junit.Test;

public final class ClassicSessionTest {
    private static final class Probe implements ClassicSession.Backend, ClassicSession.Timer {
        final List<String> calls = new ArrayList<>();
        long now = 10, delay;
        Runnable pending;
        boolean reject, fail;
        int releases;

        @Override public long now() { return now; }
        @Override public boolean schedule(Runnable callback, long delay) {
            assertNull(pending);
            this.delay = delay;
            if (!reject) pending = callback;
            return !reject;
        }
        @Override public void cancel(Runnable callback) {
            assertSame(pending, callback);
            pending = null;
        }
        @Override public void resume() { calls.add("resume"); }
        @Override public void pause() { calls.add("pause"); }
        @Override public void release() { calls.add("release"); }
        @Override public void idle() { calls.add("idle"); }
        @Override public void voice(String clip) { calls.add("voice:" + clip); }
        @Override public void lip(String key, int in, int out) {
            if (fail) throw new IllegalStateException();
            calls.add("lip:" + key + ":" + in + ":" + out);
        }
        @Override public void body(String key, int in, int out) {
            calls.add("body:" + key + ":" + in + ":" + out);
        }
        void expect(String... expected) {
            assertEquals(Arrays.asList(expected), calls);
            calls.clear();
        }
    }

    private final Probe probe = new Probe();
    private final ClassicSession session = new ClassicSession(probe, probe, () -> probe.releases++);

    private static ClassicSession.Order order(int priority) {
        return new ClassicSession.Order(priority, 120, "s", "l", "b", 0, 45);
    }

    @Test public void priorityIsStrictButTheDurationDeadlineIsInclusive() {
        assertFalse(session.submit(1, order(9), true));
        session.resume();
        session.resume();
        probe.expect("resume", "idle");
        assertTrue(session.submit(1, order(3), true));
        assertEquals(130, probe.delay);
        probe.expect("voice:s", "lip:l:0:0", "body:b:2000:45");
        Runnable original = probe.pending;
        probe.now = 129;
        assertFalse(session.submit(1, order(3), true));
        assertFalse(session.submit(2, order(2), true));
        assertSame(original, probe.pending);
        probe.expect();
        assertTrue(session.submit(1, order(4), true));
        assertNotSame(original, probe.pending);
        probe.now = 249;
        assertTrue(session.submit(1, order(1), false));
        probe.expect("voice:s", "lip:l:0:0", "body:b:2000:45",
                "lip:l:0:0", "body:b:2000:45");
    }

    @Test public void aDifferentLiveClientCanReplaceOnlyASilentOrderEarly() {
        session.resume();
        assertTrue(session.submit(4, order(9), false));
        assertFalse(session.submit(4, order(2), false));
        assertFalse(session.submit(-1, order(2), true));
        assertTrue(session.submit(5, order(1), true));
        assertFalse(session.submit(4, order(1), false));
        assertTrue(session.submit(4, order(2), false));
    }

    @Test public void missingVoiceIsSilentNotAnInstructionToClearTheLipQueue() {
        session.resume();
        assertTrue(session.submit(4, new ClassicSession.Order(3, 8, null, "l", "b", 7, 0), true));
        probe.expect("resume", "idle", "body:b:7:2000");
        assertTrue(session.submit(5, new ClassicSession.Order(1, 9, "s", null, null, 0, 0), true));
        probe.expect("voice:s", "lip:null:0:0");
        assertTrue(session.submit(5, new ClassicSession.Order(2, 0, "complete/x", "l", "b", 1, 2), false));
        probe.expect("lip:null:0:0", "body:b:1:2");
        assertEquals(10, probe.delay);
    }

    @Test public void interruptionPauseAndReleaseInvalidateCallbacksEvenAfterDequeuing() {
        session.resume();
        assertTrue(session.submit(1, order(1), false));
        Runnable old = probe.pending;
        assertTrue(session.submit(1, order(2), false));
        Runnable current = probe.pending;
        old.run();
        probe.expect("resume", "idle", "lip:l:0:0", "body:b:2000:45", "lip:l:0:0", "body:b:2000:45");
        probe.pending = null;
        current.run();
        current.run();
        probe.expect("idle");
        assertTrue(session.submit(1, order(1), false));
        Runnable stale = probe.pending;
        session.pause();
        session.pause();
        assertNull(probe.pending);
        assertFalse(session.submit(1, order(2), true));
        session.resume();
        stale.run();
        session.release();
        session.release();
        session.resume();
        assertFalse(session.submit(1, order(2), true));
        probe.expect("lip:l:0:0", "body:b:2000:45", "pause", "resume", "idle", "pause", "release");
    }

    @Test public void failedOutputOrSchedulingClosesOnceWithoutIssuingMoreRequests() {
        for (boolean fail : new boolean[] {true, false}) {
            Probe test = new Probe();
            test.fail = fail;
            test.reject = !fail;
            ClassicSession subject = new ClassicSession(test, test, () -> test.releases++);
            subject.resume();
            assertFalse(subject.submit(1, order(1), true));
            assertTrue(subject.closed());
            assertNull(test.pending);
            subject.release();
            assertEquals(1, test.releases);
            if (fail) test.expect("resume", "idle", "voice:s", "pause", "release");
            else test.expect("resume", "idle", "voice:s", "lip:l:0:0", "body:b:2000:45", "pause", "release");
        }
    }
}
