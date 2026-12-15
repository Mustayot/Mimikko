package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.time.LocalTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Random;

import org.junit.Test;

/** Single Home client; deterministic media and display traces, not rendered frames. */
public final class ClassicPerformerTest {
    private final Clock clock = new Clock();
    private final List<String> calls = new ArrayList<>();
    private final ClassicHitAreas frame = new ClassicHitAreas(Collections.singletonList(
            ClassicHitAreas.Region.fromVertices(ClassicHitAreas.TAP, "tap_face",
                    20, 20, new float[] {1, 2, 3, 4})));
    private final ClassicFrame displayed = new ClassicFrame(frame, new float[] {
            0.125f, 0, 0, 0, 0, -0.125f, 0, 0, 0, 0, 1, 0, -1, 1, 0, 1}, 16, 16);
    private ClassicPerformer.Presentation screen;
    private boolean muted;
    private boolean touch = true;
    private boolean failBody;
    private LocalTime local = LocalTime.NOON;
    private final ClassicPerformer performer = new ClassicPerformer(
            new ClassicActions(Arrays.asList(row("idle", 1), row("tap_face", 3),
                    row("tap_face_day", 4), row("sleeping", 1), row("awake", 5),
                    row("sleep_idle", 1)), "s", "zh", 1, "", new Random(1)),
            new ClassicActionTiming(Collections.singletonList(new ClassicActionTiming.Band(
                    LocalTime.of(8, 30), LocalTime.of(13, 15), "day"))),
            clock, () -> local, () -> muted, () -> touch, new Scene(), new Speech());
    private final ClassicSession session = new ClassicSession(performer, clock,
            () -> calls.add("detached"));

    public ClassicPerformerTest() { performer.bind(session); }

    private static ClassicActions.Row row(String name, int priority) {
        return new ClassicActions.Row(name, "s", "zh", 1, "",
                new ClassicSession.Order(priority, 100, name, "l-" + name, "b-" + name, 0, 70));
    }

    @Test public void oneClockAcrossQueuesAndOnlyAcceptedHitSupersedesIdle() {
        assertFalse(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
        session.resume();
        Runnable initial = clock.task;
        assertFalse(performer.hit(screen, ClassicHitAreas.TAP, 19, 19));
        assertSame(initial, clock.task);
        assertTrue(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
        initial.run();
        assertFalse(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
        expect("resume", "stop", "tap_face_day:10:100", "l-tap_face_day:10",
                "b-tap_face_day:2000:70:10");
        clock.advance();
        clock.advance();
        expect("stop", "idle:123:100", "l-idle:123", "b-idle:2000:70:123");
    }

    @Test public void touchSettingAndMuteOnlyAffectSpeech() {
        session.resume();
        touch = false;
        assertTrue(performer.request("tap_face"));
        expect("resume", "stop", "l-tap_face_day:10", "b-tap_face_day:2000:70:10");
        clock.advance();
        clock.advance();
        expect("stop", "idle:120:100", "l-idle:120", "b-idle:2000:70:120");
        muted = true;
        touch = true;
        assertTrue(performer.request("tap_face"));
        expect("stop", "l-tap_face_day:123", "b-tap_face_day:2000:70:123");
    }

    @Test public void nightWakeResetsSleepDelayAndDayRestoresOrdinaryIdle() {
        local = LocalTime.of(23, 0);
        session.resume();
        clock.advance();
        assertTrue(calls.contains("sleeping:10:100"));
        clock.now = 20_010;
        clock.advance();
        clock.advance();
        assertTrue(calls.contains("sleep_idle:20120:100"));
        assertTrue(performer.request("tap_face"));
        assertTrue(calls.contains("awake:20123:100"));
        clock.advance();
        clock.advance();
        assertTrue(calls.contains("sleeping:20236:100"));
        local = LocalTime.of(6, 0);
        clock.advance();
        clock.advance();
        assertTrue(calls.contains("idle:20349:100"));
    }

    @Test public void delayedFramesAndOldGesturesCannotCrossPresentations() {
        session.resume();
        ClassicPerformer.Presentation old = screen;
        session.pause();
        session.resume();
        screen.present(null);
        old.present(displayed);
        assertFalse(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
        screen.present(displayed);
        assertFalse(performer.hit(old, ClassicHitAreas.TAP, 1, 2));
        assertTrue(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
    }

    @Test public void pausedOrReleasedPresentationCannotReviveQueuedMedia() {
        session.resume();
        Runnable stale = clock.task;
        session.pause();
        stale.run();
        assertFalse(performer.request("tap_face"));
        session.resume();
        failBody = true;
        clock.advance();
        assertTrue(session.closed());
        assertNull(clock.task);
        session.release();
        expect("resume", "stop", "pause", "resume", "stop", "idle:10:100", "l-idle:10",
                "stop", "pause", "release voice", "release surface", "detached");
    }

    private void expect(String... expected) {
        assertEquals(Arrays.asList(expected), calls);
        calls.clear();
    }

    private static final class Clock implements ClassicSession.Timer {
        long now = 10;
        long delay;
        Runnable task;

        @Override public long now() { return now; }
        @Override public boolean schedule(Runnable action, long after) {
            assertNull(task);
            task = action;
            delay = after;
            return true;
        }
        @Override public void cancel(Runnable action) {
            assertSame(action, task);
            task = null;
        }
        void advance() {
            now += delay;
            Runnable action = task;
            task = null;
            action.run();
        }
    }

    private final class Scene implements ClassicPerformer.Surface {
        @Override public void resume(ClassicPerformer.Presentation target) {
            screen = target;
            screen.present(displayed);
            calls.add("resume");
        }
        @Override public void pause() { calls.add("pause"); }
        @Override public void release() { calls.add("release surface"); }
        @Override public void idle() { calls.add("rest"); }
        @Override public void lip(String key, long start) { calls.add(key + ":" + start); }
        @Override public void body(String key, int in, int out, long start) {
            if (failBody) throw new IllegalStateException();
            calls.add(key + ":" + in + ":" + out + ":" + start);
        }
    }

    private final class Speech implements ClassicPerformer.Speaker {
        @Override public void play(String key, long start, int duration) {
            calls.add(key + ":" + start + ":" + duration);
            clock.now += 3;
        }
        @Override public void stop() { calls.add("stop"); }
        @Override public void release() { calls.add("release voice"); }
    }
}
