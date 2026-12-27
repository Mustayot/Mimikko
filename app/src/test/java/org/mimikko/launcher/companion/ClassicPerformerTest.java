package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.time.LocalTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

import org.junit.Test;

/** Single Home client; deterministic media and display traces, not rendered frames. */
public final class ClassicPerformerTest {
    private final Clock clock = new Clock();
    private final ClassicMotionState motion = new ClassicMotionState();
    private Consumer<ClassicRenderLoop.Scene> pendingBody;
    private final List<String> calls = new ArrayList<>();
    private final ClassicHitAreas frame = new ClassicHitAreas(Collections.singletonList(
            ClassicHitAreas.Region.fromVertices(ClassicHitAreas.TAP, "tap_face",
                    20, 20, new float[] {1, 2, 3, 4})));
    private final ClassicFrame displayed = new ClassicFrame(frame, new float[] {
            0.125f, 0, 0, 0, 0, -0.125f, 0, 0, 0, 0, 1, 0, -1, 1, 0, 1}, 16, 16);
    private ClassicPerformer.Presentation screen;
    private boolean presentable = true;
    private BooleanSupplier voiceWindow;
    private boolean muted;
    private boolean touch = true;
    private boolean shakeVoice = true;
    private boolean powerVoice = true;
    private long regularPolicyDelay;
    private Runnable duringRegularPolicy = () -> {};
    private boolean failBody;
    private LocalTime local = LocalTime.NOON;
    private final ClassicPerformer performer = new ClassicPerformer(
            new ClassicActions(Arrays.asList(row("idle", 1), row("tap_face", 3),
                    row("tap_face_day", 4), row("shake", 6), row("charging", 5), row("charged", 4), row("lowpower", 7),
                    row("sleeping", 1), row("awake", 5), row("resume_short_day", 4), row("resume_short_evening", 4),
                    row("dressup_day", 4), row("sleep_idle", 1)), "s", "zh", 1, "", new Random(1)),
            new ClassicActionTiming(Arrays.asList(
                    new ClassicActionTiming.Band(LocalTime.of(8, 30), LocalTime.of(13, 15), "day"),
                    new ClassicActionTiming.Band(LocalTime.of(20, 0), LocalTime.of(23, 0), "evening"))),
            clock, () -> local, () -> presentable, this::allowsVoice, new Scene(), new Speech());
    private final ClassicSession session = new ClassicSession(performer, clock,
            () -> calls.add("detached"));

    public ClassicPerformerTest() { performer.bind(session); }

    private static ClassicActions.Row row(String name, int priority) {
        return new ClassicActions.Row(name, "s", "zh", 1, "",
                new ClassicSession.Order(priority, 100, name, "l-" + name, "b-" + name, 0, 70));
    }

    @Test public void acceptedOutfitOrdersExactlyOnceInFirstWindowCallback() {
        ClassicAppearance old = new ClassicAppearance("s", "winter", "blue");
        ClassicAppearance next = new ClassicAppearance("s", "spring", "pink");
        performer.onWindowPresented(window -> {
            assertTrue(window.getAsBoolean());
            assertTrue(performer.outfitChanged(old, next));
        });
        resumeVisible();
        expect("resume", "stop", "dressup_day:10:100", "l-dressup_day:10",
                "b-dressup_day:2000:70:10");
    }

    @Test public void outfitRejectsColorReselectForeignRoleAndStalePresentation() {
        ClassicAppearance old = new ClassicAppearance("s", "winter", "blue");
        ClassicAppearance next = new ClassicAppearance("s", "spring", "blue");
        assertFalse(performer.outfitChanged(old, next));
        resumeVisible();
        Runnable idle = clock.task;
        assertFalse(performer.outfitChanged(old, old));
        assertFalse(performer.outfitChanged(old, new ClassicAppearance("s", "winter", "red")));
        assertFalse(performer.outfitChanged(old, new ClassicAppearance("other", "spring", "blue")));
        assertSame(idle, clock.task);
        muted = true;
        assertTrue(performer.outfitChanged(old, next));
        expect("resume", "stop", "l-dressup_day:10", "b-dressup_day:2000:70:10");
        session.pause();
        assertFalse(performer.outfitChanged(old, next));
    }

    @Test public void absentOutfitActionPreservesIdleWithoutSubstitution() {
        local = LocalTime.of(14, 0); // No timed or ordinary dressup row.
        resumeVisible();
        Runnable idle = clock.task;
        assertFalse(performer.outfitChanged(new ClassicAppearance("s", "winter", "blue"),
                new ClassicAppearance("s", "spring", "pink")));
        assertSame(idle, clock.task);
        expect("resume");
    }

    @Test public void returnActionRequiresAVisibleMatchingRowAndCancelsPendingIdle() {
        assertFalse(performer.request("resume_short"));
        resumeVisible();
        Runnable idle = clock.task;
        assertFalse(performer.request("resume_long"));
        assertSame(idle, clock.task);
        touch = false;
        assertTrue(performer.request("resume_short"));
        idle.run();
        expect("resume", "stop", "resume_short_day:10:100", "l-resume_short_day:10",
                "b-resume_short_day:2000:70:10");
        session.pause();
        assertFalse(performer.request("resume_short"));
    }

    @Test public void returnUsesResumeBandButStartsPlaybackOnLiveMonotonicClock() {
        LocalTime returnedAt = LocalTime.of(22, 59, 59);
        local = LocalTime.of(23, 0, 1);
        assertFalse(performer.requestReturn("resume_short", returnedAt));
        resumeVisible();
        clock.now = 2010L;
        assertTrue(performer.requestReturn("resume_short", returnedAt));
        expect("resume", "stop", "resume_short_evening:2010:100", "l-resume_short_evening:2010",
                "b-resume_short_evening:2000:70:2010");
        session.pause();
        assertFalse(performer.requestReturn("resume_short", returnedAt));
        resumeVisible();
        long nextStart = clock.now;
        assertTrue(performer.request("resume_short"));
        // Ordinary callers still classify by their current clock.
        assertTrue(calls.contains("sleep_idle:" + nextStart + ":100"));
    }

    @Test public void oneClockAcrossQueuesAndOnlyAcceptedHitSupersedesIdle() {
        assertFalse(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
        resumeVisible();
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
        resumeVisible();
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
        resumeVisible();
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
        resumeVisible();
        ClassicPerformer.Presentation old = screen;
        session.pause();
        session.resume();
        old.present(displayed, () -> true);
        assertFalse(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
        screen.present(displayed, () -> true);
        assertFalse(performer.hit(old, ClassicHitAreas.TAP, 1, 2));
        assertTrue(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
    }

    @Test public void pausedOrReleasedPresentationCannotReviveQueuedMedia() {
        resumeVisible();
        Runnable stale = clock.task;
        session.pause();
        stale.run();
        assertFalse(performer.request("tap_face"));
        resumeVisible();
        failBody = true;
        clock.advance();
        assertTrue(session.closed());
        assertNull(clock.task);
        session.release();
        expect("resume", "stop", "pause", "resume", "stop", "idle:10:100", "l-idle:10",
                "stop", "pause", "release voice", "release surface", "detached");
    }

    @Test public void delayedWindowOrUnsettledHomeCannotAdvanceActionsOrVoice() {
        session.resume();
        assertNull(clock.task);
        assertFalse(performer.request("tap_face"));
        assertFalse(session.submit(1, row("tap_face", 3).order, true));
        presentable = false;
        screen.present(displayed, () -> true);
        assertFalse(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
        assertNull(clock.task);
        screen.lost();
        presentable = true;
        screen.present(null, () -> true); // A successful swap need not carry any active hit region.
        clock.advance();
        assertFalse(screen.acceptsTap(1, 2));
        expect("resume", "stop", "stop", "idle:10:100", "l-idle:10", "b-idle:2000:70:10");
    }

    @Test public void temporaryWindowLossStopsSpeechAndReplacementDoesNotRestartItsClock() {
        resumeVisible();
        assertTrue(performer.request("tap_face"));
        Runnable stillAdmitted = clock.task;
        calls.clear();
        clock.now = 44;
        BooleanSupplier staleVoice = voiceWindow;
        assertTrue(staleVoice.getAsBoolean());
        screen.lost();
        assertFalse(staleVoice.getAsBoolean());
        assertFalse(performer.request("tap_face"));
        assertSame(stillAdmitted, clock.task);
        expect("stop");
        screen.present(displayed, () -> true);
        assertSame(stillAdmitted, clock.task);
        assertFalse(staleVoice.getAsBoolean());
        assertTrue(voiceWindow.getAsBoolean());
        expect("tap_face_day:10:100");
        screen.lost();
        clock.now = 110;
        screen.present(displayed, () -> true);
        expect("stop");
        clock.advance();
        clock.advance();
        assertTrue(calls.stream().anyMatch(s -> s.startsWith("idle:")));
    }

    @Test public void visibleTapInterruptedByShakeKeepsBothBodiesButOnlyLatestVoiceAndLip() {
        resumeVisible();
        assertTrue(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
        pendingBody.accept(new ClassicRenderLoop.Scene() {
            @Override public void open() {}
            @Override public void close() {}
            @Override public void idle() { fail(); }
            @Override public ClassicFrame draw() { return displayed; }
            @Override public void lip(String key, long at) { fail(); }
            @Override public void body(String key, int in, int out, long at) { fail(); }
            @Override public void stageBody(String key, int in, int out, long at, BooleanSupplier canConsume, Consumer<BooleanSupplier> sampled) {
            if (!canConsume.getAsBoolean()) return;
                assertEquals("b-tap_face_day", key);
                assertNotNull(draw()); // One current visible frame before the shake.
                sampled.accept(() -> true);
            }
        });
        clock.now = 30;
        assertTrue(performer.shake());
        assertFalse(performer.hit(screen, ClassicHitAreas.TAP, 1, 2));
        calls.clear();
        screen.lost();
        clock.now = 60;
        ClassicRenderLoop.Scene resized = new ClassicRenderLoop.Scene() {
            @Override public void open() {}
            @Override public void close() {}
            @Override public void idle() { fail(); }
            @Override public ClassicFrame draw() { return displayed; }
            @Override public void lip(String key, long start) { calls.add(key + ":" + start); }
            @Override public void body(String key, int in, int out, long start) {
                calls.add(key + ":" + start);
            }
            @Override public void fadingBody(String key, int in, int out, long start, long at) {
                calls.add(key + ":" + start + "->" + at);
            }
        };
        motion.restore(clock::now).accept(resized);
        screen.present(resized.draw(), () -> true);
        // Tap is restored as active; the real renderer stages shake against
        // it at 30, before any later restoration can see tap as fading.
        expect("stop", "l-shake:30", "b-tap_face_day:10", "b-shake:30", "shake:30:100");
        session.pause();
        motion.restore(clock::now).accept(resized);
        expect("stop", "pause");
    }

    @Test public void muteOrTouchPolicyRevokesSpeechWithoutLosingAdmittedMotion() {
        for (boolean master : new boolean[] {true, false}) {
            resumeVisible();
            assertTrue(performer.request("tap_face"));
            Runnable stillAdmitted = clock.task;
            calls.clear();
            screen.lost();
            if (master) muted = true; else touch = false;
            performer.voicePolicyChanged();
            screen.present(displayed, () -> true);
            assertSame(stillAdmitted, clock.task);
            expect("stop", "stop");
            screen.lost();
            if (master) muted = false; else touch = true;
            screen.present(displayed, () -> true);
            expect("stop"); // Turning speech back on is not an instruction to replay an old clip.
            session.pause();
            calls.clear();
        }
    }

    @Test public void supersedingSilentTapCannotGainSpeechOnRecreation() {
        resumeVisible();
        clock.advance(); // An older admitted idle voice.
        BooleanSupplier window = voiceWindow;
        touch = false;
        assertTrue(performer.request("tap_face"));
        expect("resume", "stop", "idle:10:100", "l-idle:10", "b-idle:2000:70:10",
                "l-tap_face_day:13", "b-tap_face_day:2000:70:13");
        screen.lost();
        assertFalse(window.getAsBoolean());
        touch = true;
        screen.present(displayed, () -> true);
        expect("stop");
    }

    @Test public void silentActionDoesNotExtendTheOlderAudibleDeadline() {
        resumeVisible();
        clock.advance(); // Idle starts at 10 and its own deadline is 110.
        calls.clear();
        touch = false;
        assertTrue(performer.request("tap_face"));
        expect("l-tap_face_day:13", "b-tap_face_day:2000:70:13");
        Runnable originalEnd = clock.task;
        clock.now = 30;
        shakeVoice = false;
        assertTrue(performer.shake());
        assertSame(originalEnd, clock.task);
        expect("l-shake:30", "b-shake:2000:70:30");
        clock.runAt(110);
        expect("stop");
        originalEnd.run();
        expect();
        clock.advance();
        clock.advance();
        assertTrue(calls.stream().anyMatch(line -> line.startsWith("idle:")));
    }

    @Test public void blockedOldPolicyReadStillSchedulesTheOriginalDeadline() {
        resumeVisible();
        clock.advance();
        calls.clear();
        touch = false;
        regularPolicyDelay = 40; // Capture at 13, then old-source policy returns at 53.
        assertTrue(performer.request("tap_face"));
        assertEquals(53L, clock.now);
        expect("l-tap_face_day:13", "b-tap_face_day:2000:70:13");
        clock.runAt(110);
        expect("stop");
    }

    @Test public void oldPolicyReturningAfterExpiryStopsWithoutASecondTimer() {
        resumeVisible();
        clock.advance();
        calls.clear();
        touch = false;
        regularPolicyDelay = 110; // Old deadline 110, return at 123.
        assertTrue(performer.request("tap_face"));
        assertEquals(123L, clock.now);
        expect("stop", "l-tap_face_day:13", "b-tap_face_day:2000:70:13");
        // Only the successor's normal idle timer remains.
        clock.runAt(233);
        expect();
    }

    @Test public void aWindowLostDuringOldPolicyReadCannotKeepOrReplayTheLine() {
        resumeVisible();
        clock.advance();
        calls.clear();
        touch = false;
        duringRegularPolicy = screen::lost;
        assertTrue(performer.request("tap_face"));
        expect("stop", "l-tap_face_day:13", "b-tap_face_day:2000:70:13");
        screen.present(displayed, () -> true);
        expect();
    }

    @Test public void newerAudibleOrderRetiresTheOldDeadlineWithoutInheritingIt() {
        resumeVisible();
        clock.advance();
        calls.clear();
        touch = false;
        assertTrue(performer.request("tap_face"));
        Runnable retired = clock.task;
        clock.now = 30;
        assertTrue(performer.shake());
        expect("l-tap_face_day:13", "b-tap_face_day:2000:70:13",
                "stop", "shake:30:100", "l-shake:30", "b-shake:2000:70:30");
        retired.run();
        expect();
    }

    @Test public void mutingACarriedVoiceUsesItsOwnSourceAndCannotReviveIt() {
        resumeVisible();
        assertTrue(performer.request("tap_face"));
        calls.clear();
        shakeVoice = false;
        assertTrue(performer.shake());
        expect("l-shake:13", "b-shake:2000:70:13");
        Runnable retired = clock.task;
        touch = false; // The old audio source, not the new silent order.
        performer.voicePolicyChanged();
        expect("stop");
        touch = true;
        performer.voicePolicyChanged();
        retired.run();
        expect();
        screen.lost();
        screen.present(displayed, () -> true);
        expect("stop");
    }

    @Test public void refusingTheCarryTimerStopsTheOlderLineWithoutLosingTheBody() {
        resumeVisible();
        clock.advance();
        calls.clear();
        touch = false;
        clock.refuseNext = true;
        assertTrue(performer.request("tap_face"));
        expect("stop", "l-tap_face_day:13", "b-tap_face_day:2000:70:13");
    }

    @Test public void aCarrySchedulerErrorRevokesOnlyOldSpeech() {
        resumeVisible();
        clock.advance();
        calls.clear();
        touch = false;
        clock.throwNext = true;
        assertTrue(performer.request("tap_face"));
        expect("stop", "l-tap_face_day:13", "b-tap_face_day:2000:70:13");
    }

    @Test public void expiredOrderWhileWindowAbsentWaitsForReplacementBeforeIdling() {
        resumeVisible();
        assertTrue(performer.request("tap_face"));
        calls.clear();
        screen.lost();
        clock.advance();
        assertNull(clock.task);
        expect("stop");
        screen.present(displayed, () -> true);
        clock.advance();
        expect("stop", "idle:123:100", "l-idle:123", "b-idle:2000:70:123");
    }

    @Test public void l3BandsAndGestureHitsDriveOneInterruptibleBodyLipVoiceClock() {
        local = LocalTime.of(7, 15);
        ClassicPerformer original = new ClassicPerformer(
                new ClassicActions(Arrays.asList(row("idle_morning", 1), row("tap_face", 3),
                        row("tap_face_morning", 4), row("flick_bell", 2),
                        row("flick_bell_morning", 7), row("sleeping_latenight", 1),
                        row("awake", 5)), "s", "zh", 1, "", new Random(1)),
                new ClassicActionTiming(ClassicActionTiming.l3NamedActionBands()),
                clock, () -> local, () -> presentable, this::allowsVoice, new Scene(), new Speech());
        ClassicSession owner = new ClassicSession(original, clock, () -> {});
        original.bind(owner);
        owner.resume();
        ClassicHitAreas hits = new ClassicHitAreas(Arrays.asList(
                ClassicHitAreas.Region.fromVertices(ClassicHitAreas.TAP, "tap_face",
                        2, 2, new float[] {0, 0, 1, 2}),
                ClassicHitAreas.Region.fromVertices(ClassicHitAreas.FLICK, "flick_bell",
                        2, 2, new float[] {1, 0, 2, 2})));
        screen.present(new ClassicFrame(hits, new float[] {
                1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, -1, 1, 0, 1}, 400, 400), () -> true);
        clock.advance();
        expect("resume", "stop", "idle_morning:10:100", "l-idle_morning:10", "b-idle_morning:2000:70:10");

        ClassicGesture tapStroke = ClassicGesture.begin(screen, 30, 20, 8);
        tapStroke.move(32, 20);
        ClassicGesture.Hit tap = tapStroke.up(screen);
        assertTrue(original.hit(tap));
        Runnable retired = clock.task;
        assertFalse(original.hit(tap));
        assertSame(retired, clock.task);
        expect("stop", "tap_face_morning:13:100", "l-tap_face_morning:13", "b-tap_face_morning:2000:70:13");

        touch = false; // L3 touch-voice switch affects names containing tap_, not a distinct flick.
        ClassicGesture flick = ClassicGesture.begin(screen, 300, 20, 8);
        flick.move(190, 20);
        ClassicGesture.Hit stroke = flick.up(screen);
        assertTrue(original.hit(stroke));
        Runnable pending = clock.task;
        retired.run();
        assertSame(pending, clock.task);
        expect("stop", "flick_bell_morning:16:100", "l-flick_bell_morning:16", "b-flick_bell_morning:2000:70:16");

        clock.now = 118;
        assertFalse(original.hit(tap));
        clock.now = 119; // Exact inclusive priority deadline, not an added debounce.
        assertTrue(original.hit(tap));
        expect("stop", "l-tap_face_morning:119", "b-tap_face_morning:2000:70:119");
        local = LocalTime.of(23, 1);
        clock.advance();
        clock.advance();
        assertTrue(calls.stream().anyMatch(line -> line.startsWith("sleeping_latenight:")));
        touch = true;
        assertTrue(original.hit(tap));
        assertTrue(calls.stream().anyMatch(line -> line.startsWith("awake:")));
    }

    @Test public void shakeVoiceHasItsOwnPolicyAndKeepsTheOriginalActionClock() {
        assertFalse(performer.shake());
        resumeVisible();
        touch = false;
        assertTrue(performer.shake());
        expect("resume", "stop", "shake:10:100", "l-shake:10", "b-shake:2000:70:10");
        Runnable pending = clock.task;
        assertFalse(performer.shake()); // No second admission before the duration deadline.
        assertSame(pending, clock.task);
        shakeVoice = false;
        performer.voicePolicyChanged();
        expect("stop");
        screen.lost();
        shakeVoice = true;
        screen.present(displayed, () -> true);
        expect("stop"); // Neither recreation nor toggling back restarts revoked speech.
        clock.now = 113;
        shakeVoice = false;
        assertTrue(performer.shake());
        expect("stop", "l-shake:113", "b-shake:2000:70:113"); // Voice off, motion and lip intact.
        session.pause();
        assertFalse(performer.shake());
    }

    @Test public void nighttimeShakeRoutesToSleepingIdleNotWake() {
        local = LocalTime.of(23, 30);
        resumeVisible();
        shakeVoice = false;
        assertTrue(performer.shake());
        expect("resume", "stop", "l-sleep_idle:10", "b-sleep_idle:2000:70:10");
    }

    @Test public void batteryEdgesUseTheirOwnSpeechGateAndNormalInterruptionRules() {
        assertFalse(performer.power(ClassicPower.Action.CHARGING));
        resumeVisible();
        touch = false;
        shakeVoice = false;
        assertTrue(performer.power(ClassicPower.Action.CHARGING));
        expect("resume", "stop", "charging:10:100", "l-charging:10", "b-charging:2000:70:10");
        Runnable replaced = clock.task;
        assertFalse(performer.power(ClassicPower.Action.CHARGED)); // Original priority/deadline.
        powerVoice = false;
        performer.voicePolicyChanged();
        assertTrue(performer.power(ClassicPower.Action.LOW_POWER));
        Runnable current = clock.task;
        replaced.run();
        assertSame(current, clock.task);
        expect("stop", "stop", "l-lowpower:13", "b-lowpower:2000:70:13");
        powerVoice = true;
        screen.lost();
        screen.present(displayed, () -> true);
        expect("stop"); // Sound that was not admitted is not replayed.
        session.pause();
        assertFalse(performer.power(ClassicPower.Action.CHARGING));
    }

    @Test public void chargingAtNightDoesNotInventAnAwakeRequest() {
        local = LocalTime.of(23, 30);
        resumeVisible();
        assertTrue(performer.power(ClassicPower.Action.CHARGING));
        expect("resume", "stop", "sleep_idle:10:100", "l-sleep_idle:10", "b-sleep_idle:2000:70:10");
    }

    private boolean allowsVoice(ClassicPerformer.VoiceSource source) {
        if (source == ClassicPerformer.VoiceSource.REGULAR) {
            clock.now += regularPolicyDelay;
            regularPolicyDelay = 0;
            duringRegularPolicy.run();
        }
        return !muted && (source != ClassicPerformer.VoiceSource.TOUCH || touch)
                && (source != ClassicPerformer.VoiceSource.SHAKE || shakeVoice)
                && (source != ClassicPerformer.VoiceSource.BATTERY || powerVoice);
    }

    private void resumeVisible() {
        session.resume();
        screen.present(displayed, () -> true);
    }

    private void expect(String... expected) {
        assertEquals(Arrays.asList(expected), calls);
        calls.clear();
    }

    private static final class Clock implements ClassicSession.Timer {
        private final Map<Runnable, long[]> pending = new LinkedHashMap<>();
        long now = 10;
        Runnable task;
        boolean refuseNext, throwNext;

        @Override public long now() { return now; }
        @Override public boolean schedule(Runnable action, long after) {
            if (throwNext) {
                throwNext = false;
                throw new IllegalStateException("scheduler unavailable");
            }
            if (refuseNext) {
                refuseNext = false;
                return false;
            }
            assertNull(pending.put(action, new long[]{now + after, after}));
            next();
            return true;
        }
        @Override public void cancel(Runnable action) {
            assertTrue(pending.remove(action) != null);
            next();
        }
        private void next() {
            task = null;
            long first = Long.MAX_VALUE;
            for (Map.Entry<Runnable, long[]> entry : pending.entrySet()) {
                if (entry.getValue()[0] < first) {
                    first = entry.getValue()[0];
                    task = entry.getKey();
                }
            }
        }
        private void fire() {
            Runnable action = task;
            pending.remove(action);
            next();
            action.run();
        }
        void advance() {
            now += pending.get(task)[1]; // Preserve existing relative-clock controls.
            fire();
        }
        void runAt(long absolute) {
            assertEquals(absolute, pending.get(task)[0]);
            now = absolute;
            fire();
        }
    }

    private final class Scene implements ClassicPerformer.Surface {
        @Override public void resume(ClassicPerformer.Presentation target) {
            screen = target;
            calls.add("resume");
        }
        @Override public void pause() { motion.clear(); calls.add("pause"); }
        @Override public void release() { calls.add("release surface"); }
        @Override public void idle() { calls.add("rest"); }
        @Override public void lip(String key, long start, int duration) {
            motion.lip(key, start, duration);
            calls.add(key + ":" + start);
        }
        @Override public void body(String key, int in, int out, long start, int duration) {
            if (failBody) throw new IllegalStateException();
            pendingBody = motion.body(key, in, out, start, duration);
            calls.add(key + ":" + in + ":" + out + ":" + start);
        }
    }

    private final class Speech implements ClassicPerformer.Speaker {
        @Override public void play(String key, long start, int duration, ClassicPerformer.VoiceSource source,
                BooleanSupplier currentWindow) {
            voiceWindow = currentWindow;
            calls.add(key + ":" + start + ":" + duration);
            clock.now += 3;
        }
        @Override public void stop() { calls.add("stop"); }
        @Override public void release() { calls.add("release voice"); }
    }
}
