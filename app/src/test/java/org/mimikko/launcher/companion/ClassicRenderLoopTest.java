package org.mimikko.launcher.companion;

import org.junit.Test;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

import static org.junit.Assert.*;

public final class ClassicRenderLoopTest {
    private final ArrayDeque<Runnable> gl = new ArrayDeque<>();
    private final ArrayDeque<Runnable> ui = new ArrayDeque<>();
    private final ArrayDeque<Runnable> frames = new ArrayDeque<>();
    private final List<String> trace = new ArrayList<>();
    private final List<Long> delays = new ArrayList<>();
    private long now;
    private final ClassicRenderLoop loop = new ClassicRenderLoop(new ClassicRenderLoop.Queue() {
        @Override public void post(Runnable work) { gl.add(work); }
        @Override public long nowMillis() { return now; }
        @Override public void nextFrame(Runnable work, long delay) {
            delays.add(delay);
            frames.add(work);
        }
    }, ui::add);
    private final ClassicPerformer.Presentation first = new ClassicPerformer.Presentation((source, visible) -> {});
    private final ClassicPerformer.Presentation second = new ClassicPerformer.Presentation((source, visible) -> {});
    private final Consumer<BooleanSupplier> error = current -> {
        assertTrue(current.getAsBoolean());
        trace.add("error");
    };

    private void start(ClassicPerformer.Presentation target, Scene scene) {
        loop.start(target, scene, ignored -> {}, error);
    }

    private class Scene implements ClassicRenderLoop.Scene {
        final String name;
        Consumer<BooleanSupplier> receipt;
        Scene(String name) { this.name = name; }
        @Override public void open() { trace.add(name + " open"); }
        @Override public ClassicFrame draw() {
            trace.add(name + " draw");
            ClassicHitAreas areas = new ClassicHitAreas(Collections.singletonList(
                    ClassicHitAreas.Region.fromVertices(ClassicHitAreas.TAP, "tap_face",
                            20, 20, new float[] {1, 2, 3, 4})));
            return new ClassicFrame(areas, new float[] {
                    .125f, 0, 0, 0, 0, -.125f, 0, 0, 0, 0, 1, 0, -1, 1, 0, 1}, 16, 16);
        }
        @Override public void idle() { trace.add(name + " idle"); }
        @Override public void body(String key, int in, int out, long start) { trace.add(key); }
        @Override public void lip(String key, long start) { trace.add(key); }
        @Override public void stageBody(String key, int in, int out, long start, BooleanSupplier canConsume, Consumer<BooleanSupplier> sampled) {
            if (!canConsume.getAsBoolean()) return;
            body(key, in, out, start);
            receipt = sampled;
        }
        @Override public void frameSwapped(BooleanSupplier live) {
            if (receipt != null) {
                receipt.accept(live);
                receipt = null;
            }
        }
        @Override public void fadingBody(String key, int in, int out, long start, long interrupted) {
            trace.add(key + ":" + in + "/" + out + "@" + start + "->" + interrupted);
        }
        @Override public void close() { trace.add(name + " close"); }
    }

    private static void drain(ArrayDeque<Runnable> tasks) {
        while (!tasks.isEmpty()) tasks.remove().run();
    }

    @Test public void elapsedDrawingConsumesFrameBudgetWithoutDebtOrReplay() {
        now = 2_147_483_646L;
        int[] costs = {5, 15, 16, 60, 0};
        start(first, new Scene("home") {
            int frame;

            @Override public ClassicFrame draw() {
                now += costs[frame++];
                return super.draw();
            }
        });
        drain(gl);
        for (int i = 1; i < costs.length; i++) {
            assertEquals(1, frames.size());
            now += delays.get(i - 1) + 5; // Late handler wake-up is not a catch-up request.
            frames.remove().run();
        }
        assertEquals(Arrays.asList(11L, 1L, 0L, 0L, 16L), delays);
        loop.stop(first);
        drain(frames);
        drain(gl);
        assertEquals(5, delays.size());
    }

    @Test public void confirmedTapUsesLatestPoseAfterUiStallWithoutReplayingOldHitRegions() {
        int[] drawn = {0};
        start(first, new Scene("moving") {
            @Override public ClassicFrame draw() {
                return faceAt(++drawn[0] == 1 ? 1 : 10);
            }
        });
        drain(gl); drain(ui);
        ClassicGesture old = ClassicGesture.begin(first, 2, 3, 8);
        ClassicGesture.Hit tap = old.up(first);
        assertEquals("tap_face", tap.action(first));
        // Start a new delivery with the face still at the old point. While UI confirmation
        // waits behind that delivery, GL swaps later poses with the face at its new point.
        drawn[0] = 0;
        frames.remove().run();
        ui.add(() -> {
            assertNull(tap.action(first));
            assertEquals("tap_face", first.actionAt(ClassicHitAreas.TAP, 11, 3));
        });
        for (int i = 0; i < 64; i++) frames.remove().run();
        int queued = ui.size();
        drain(ui);
        assertEquals(2, queued); // One geometry callback plus the independent confirmation.
    }

    @Test public void queuedTapBeforePublicationReadsLatestSwappedFaceRatherThanOldGeometry() {
        int[] faceX = {1};
        start(first, new Scene("moving") {
            @Override public ClassicFrame draw() { return faceAt(faceX[0]); }
        });
        drain(gl);
        drain(ui);
        ClassicGesture.Hit oldPoint = ClassicGesture.begin(first, 2, 3, 8).up(first);
        ClassicGesture.Hit newPoint = ClassicGesture.begin(first, 11, 3, 8).up(first);
        assertEquals("tap_face", oldPoint.action(first));
        assertNull(newPoint.action(first));
        ui.add(() -> {
            assertNull(oldPoint.action(first));
            assertEquals("tap_face", newPoint.action(first));
        });
        faceX[0] = 10;
        for (int i = 0; i < 65; i++) frames.remove().run();
        assertEquals(2, ui.size());
        ui.remove().run(); // Confirmation was queued before the geometry delivery.
        drain(ui);
    }

    @Test public void queuedTapBeforeNullPublicationCannotReusePreviousFrame() {
        boolean[] touchable = {true};
        start(first, new Scene("moving") {
            @Override public ClassicFrame draw() { return touchable[0] ? faceAt(1) : null; }
        });
        drain(gl);
        drain(ui);
        ClassicGesture.Hit gesture = ClassicGesture.begin(first, 2, 3, 8).up(first);
        ui.add(() -> {
            assertNull(gesture.action(first));
            assertNull(ClassicGesture.begin(first, 2, 3, 8));
            assertNull(loop.inputWindow(first));
        });
        touchable[0] = false;
        frames.remove().run();
        assertEquals(2, ui.size());
        ui.remove().run();
        drain(ui);
    }

    @Test public void replacementAndHeldTrialCannotLendGeometryToAnOldGesture() {
        start(first, new Scene("old"));
        drain(gl);
        drain(ui);
        ClassicGesture.Hit old = ClassicGesture.begin(first, 2, 3, 8).up(first);
        frames.remove().run(); // The retired run has its own pending delivery.
        loop.start(first, new Scene("held"), ignored -> {}, error, true);
        drain(gl);
        assertNull(old.action(first));
        assertNull(ClassicGesture.begin(first, 2, 3, 8));
        ui.remove().run(); // Stale delivery cannot restore either an old hit or its lease.
        assertFalse(first.visible());
        drain(ui);
        assertTrue(first.visible()); // Trial can still certify its successful masked swap.
        assertNull(ClassicGesture.begin(first, 2, 3, 8));
        assertNull(loop.inputWindow(first));
        assertTrue(loop.accept(first, first.lease()));
        drain(gl);
        assertNull(ClassicGesture.begin(first, 2, 3, 8)); // No unmasked UI publication yet.
        assertNull(loop.inputWindow(first));
        drain(ui);
        assertNull(old.action(first));
        assertEquals("tap_face", ClassicGesture.begin(first, 2, 3, 8).up(first).action(first));
    }

    private static ClassicFrame faceAt(int x) {
        return new ClassicFrame(new ClassicHitAreas(Collections.singletonList(
                ClassicHitAreas.Region.fromVertices(ClassicHitAreas.TAP, "tap_face", 16, 16,
                        new float[] {x, 2, x + 2, 4}))),
                new float[] {.125f, 0, 0, 0, 0, -.125f, 0, 0, 0, 0, 1, 0, -1, 1, 0, 1},
                16, 16);
    }

    @Test public void noHitFrameInvalidatesPendingGeometryAndNextLiveFrameCanPublish() {
        boolean[] touchable = {true};
        start(first, new Scene("moving") {
            @Override public ClassicFrame draw() { return touchable[0] ? super.draw() : null; }
        });
        drain(gl);
        touchable[0] = false;
        frames.remove().run();
        ui.remove().run();
        assertNull(loop.inputWindow(first));
        assertFalse(first.acceptsTap(2, 3));
        assertTrue(ui.isEmpty());
        touchable[0] = true;
        frames.remove().run(); drain(ui);
        assertTrue(first.acceptsTap(2, 3));
        assertNotNull(loop.inputWindow(first));
    }

    @Test public void inboundHomeOwnsOnlyContextAndRejectsRetiredCommands() {
        start(first, new Scene("a"));
        drain(gl);
        loop.command(first, scene -> scene.lip("stale", 1));
        start(second, new Scene("b"));
        loop.stop(first);
        loop.command(second, scene -> scene.body("valid", 0, 0, 7));
        drain(gl);
        frames.remove().run();
        drain(ui);
        assertFalse(first.acceptsTap(1, 2));
        assertTrue(second.acceptsTap(1, 2));
        loop.stop(second);
        loop.stop(second);
        drain(frames);
        drain(gl);
        assertFalse(second.acceptsTap(1, 2));
        assertEquals(Arrays.asList("a open", "a draw", "a close", "b open",
                "b draw", "valid", "b close"), trace);
    }

    @Test public void resizeRetiresEvenSameResumeAndDiscardsOldFailure() {
        start(first, new Scene("a"));
        drain(gl);
        drain(ui);
        assertTrue(first.acceptsTap(1, 2));
        BooleanSupplier oldMedia = first.lease();
        assertTrue(oldMedia.getAsBoolean());
        loop.command(first, scene -> { throw new IllegalStateException(); });
        drain(gl);
        assertFalse(first.acceptsTap(1, 2)); // Failure is already known to GL, not yet delivered on UI.
        assertFalse(oldMedia.getAsBoolean());
        frames.remove().run();
        start(first, new Scene("b"));
        drain(ui);
        assertFalse(first.acceptsTap(1, 2));
        drain(gl);
        drain(ui);
        assertTrue(first.acceptsTap(1, 2));
        assertEquals(Arrays.asList("a open", "a draw", "a close", "b open", "b draw"), trace);
    }

    @Test public void failedOpenClosesOnceWithoutDrawingOrRestoringStaleFrame() {
        start(first, new Scene("a") {
            @Override public void open() { throw new IllegalStateException(); }
        });
        drain(gl);
        drain(ui);
        drain(gl);
        assertEquals(Arrays.asList("a close", "error"), trace);
        assertFalse(first.acceptsTap(1, 2));
        assertTrue(frames.isEmpty());
    }

    @Test public void cancelBeforeOpenDoesNotAllocate() {
        start(first, new Scene("a"));
        loop.stop(first);
        drain(gl);
        drain(ui);
        assertTrue(trace.isEmpty());
    }

    @Test public void deferredHomeFailureCannotTearDownResizedWindowOnSameAttachment() {
        ArrayDeque<Runnable> home = new ArrayDeque<>();
        Consumer<BooleanSupplier> deferred =
                ClassicWindowFailure.defer(home::add, () -> true, () -> trace.add("detach"));
        loop.start(first, new Scene("old") {
            @Override public void open() { throw new IllegalStateException(); }
        }, ignored -> {}, deferred);
        drain(gl);
        drain(ui); // The old run was the current window when delivery was enqueued.
        assertEquals(1, home.size());
        start(first, new Scene("replacement"));
        drain(home);
        drain(gl);
        drain(ui);
        assertEquals(Arrays.asList("old close", "replacement open", "replacement draw"), trace);
        assertTrue(first.acceptsTap(1, 2));
    }

    @Test public void deferredFailureOnlyReleasesLiveAttachmentAndCurrentRun() {
        ArrayDeque<Runnable> home = new ArrayDeque<>();
        boolean[] attached = {true};
        Consumer<BooleanSupplier> deferred = ClassicWindowFailure.defer(home::add,
                () -> attached[0], () -> trace.add("detach"));
        loop.start(first, new Scene("a") {
            @Override public ClassicFrame draw() { throw new IllegalStateException(); }
        }, ignored -> {}, deferred);
        drain(gl);
        drain(ui);
        attached[0] = false;
        drain(home);
        assertEquals(Arrays.asList("a open", "a close"), trace);
        attached[0] = true;
        loop.start(second, new Scene("b") {
            @Override public ClassicFrame draw() { throw new IllegalStateException(); }
        }, ignored -> {}, deferred);
        drain(gl);
        drain(ui);
        drain(home);
        assertEquals(Arrays.asList("a open", "a close", "b open", "b close", "detach"), trace);
    }

    @Test public void restoredTracksApplyBeforeFirstDrawAndExpireAtActualOpenTime() {
        ClassicMotionState motion = new ClassicMotionState();
        long[] now = {55};
        motion.body("body", 11, 12, 23, 40);
        motion.lip("lip", 25, 30);
        loop.start(first, new Scene("a"), motion.restore(() -> now[0]), error);
        drain(gl);
        drain(ui);
        assertEquals(Arrays.asList("a open", "body", "a draw"), trace);
        motion.lip("new lip", 54, 30);
        loop.start(first, new Scene("b") {
            @Override public void lip(String key, long elapsedStart) {
                assertEquals(54L, elapsedStart);
                super.lip(key, elapsedStart);
            }
            @Override public void body(String key, int in, int out, long elapsedStart) {
                assertEquals(23L, elapsedStart);
                assertEquals(11, in);
                assertEquals(12, out);
                super.body(key, in, out, elapsedStart);
            }
        }, motion.restore(() -> now[0]), error);
        drain(gl);
        drain(ui);
        assertEquals(Arrays.asList("a open", "body", "a draw", "a close",
                "b open", "new lip", "body", "b draw"), trace);
        motion.clear();
        loop.start(first, new Scene("c"), motion.restore(() -> now[0]), error);
        drain(gl);
        assertEquals(Arrays.asList("b close", "c open", "c draw"),
                trace.subList(trace.size() - 3, trace.size()));
    }
    private void drawPreviouslyAcceptedBody(ClassicMotionState motion, String key,
            int fadeIn, int fadeOut, long start, int duration) {
        Scene rendered = new Scene("sampled predecessor");
        motion.body(key, fadeIn, fadeOut, start, duration).accept(rendered);
        assertNotNull(rendered.draw());
        rendered.frameSwapped(() -> true);
        trace.clear();
    }

    @Test public void resizePreservesOnlyLiveBodyBlendsAndOneMouthBeforeFirstDraw() {
        ClassicMotionState motion = new ClassicMotionState();
        drawPreviouslyAcceptedBody(motion, "idle", 50, 800, 100, 2000);
        motion.lip("first", 300, 2000);
        drawPreviouslyAcceptedBody(motion, "tap", 100, 50, 300, 2000);
        motion.lip("second", 350, 2000);
        motion.body("shake", 250, 200, 350, 2000);
        long[] now = {375};
        loop.start(first, new Scene("one"), motion.restore(() -> now[0]), error);
        drain(gl);
        // Restore the currently sampled tap before staging shake. Only the
        // successful frame can record that shake has interrupted tap.
        assertEquals(Arrays.asList("one open", "second", "idle:50/800@100->300",
                "tap", "shake", "one draw"), trace);
        trace.clear();
        loop.start(first, new Scene("two"), motion.restore(() -> now[0]), error);
        now[0] = 400; // Tap expires during setup. Do not move idle's cutoff to shake's start.
        drain(gl);
        assertEquals(Arrays.asList("one close", "two open", "second", "idle:50/800@100->300",
                "shake", "two draw"), trace);
        trace.clear();
        now[0] = 1100;
        loop.start(first, new Scene("three"), motion.restore(() -> now[0]), error);
        drain(gl);
        assertEquals(Arrays.asList("two close", "three open", "second", "shake", "three draw"), trace);
    }

    @Test public void orderEndCapsFadeAndNoRetiredWindowCanLeakIntoNextOwner() {
        ClassicMotionState motion = new ClassicMotionState();
        drawPreviouslyAcceptedBody(motion, "brief", 10, 800, 100, 50);
        motion.body("tap", 20, 70, 130, 1000);
        motion.restore(() -> 150).accept(new Scene("current"));
        assertEquals(Collections.singletonList("tap"), trace);
        trace.clear();
        loop.start(first, new Scene("retired"), motion.restore(() -> 140), error);
        loop.stop(first);
        motion.clear();
        loop.start(second, new Scene("new"), motion.restore(() -> 145), error);
        drain(gl);
        drain(ui);
        assertEquals(Arrays.asList("new open", "new draw"), trace);
    }

    @Test public void workspaceRequiresAnUnmaskedPublicationAndTheSameLiveRun() {
        loop.start(first, new Scene("trial"), ignored -> {}, error, true);
        drain(gl);
        drain(ui);
        assertNull(loop.inputWindow(first)); // Sealed trial draws into a transparent window.
        assertTrue(loop.accept(first, first.lease()));
        assertNull(loop.inputWindow(first));
        drain(gl);
        assertNull(loop.inputWindow(first)); // No visible pose has reached the UI yet.
        drain(ui);
        BooleanSupplier live = loop.inputWindow(first);
        assertTrue(live.getAsBoolean());
        assertNull(loop.inputWindow(second));
        frames.remove().run();
        drain(ui);
        assertSame(live, loop.inputWindow(first)); // Animated frames keep the same lease.
        start(first, new Scene("resize"));
        assertFalse(live.getAsBoolean());
        assertNull(loop.inputWindow(first));
        drain(gl);
        drain(ui);
        BooleanSupplier next = loop.inputWindow(first);
        assertTrue(next.getAsBoolean());
        assertNotSame(live, next);
        loop.command(first, scene -> { throw new IllegalStateException(); });
        drain(gl);
        assertFalse(next.getAsBoolean());
        assertNull(loop.inputWindow(first)); // Failure precedes the UI error delivery.
        drain(ui);
    }

    @Test public void sealedTrialDoesNotAcceptBeforePublishOrUseTheLeaseOfAReplacedRun() {
        loop.start(first, new Scene("a"), ignored -> {}, error, true);
        drain(gl);
        assertFalse(loop.accept(first, first.lease()));
        assertTrue(frames.isEmpty());
        assertEquals(Arrays.asList("a open", "a draw"), trace);
        drain(ui);
        BooleanSupplier retired = first.lease();

        loop.start(first, new Scene("b"), ignored -> {}, error, true);
        drain(gl);
        drain(ui);
        assertFalse(retired.getAsBoolean());
        assertFalse(loop.accept(first, retired));
        assertTrue(frames.isEmpty());

        BooleanSupplier committed = first.lease();
        assertTrue(loop.accept(first, committed));
        assertFalse(loop.accept(first, committed));
        drain(gl);
        assertEquals(1, frames.size());
        assertEquals(Arrays.asList("a open", "a draw", "a close", "b open", "b draw", "b draw"), trace);
    }

    @Test public void maskedTrialFailureBeforeFirstSwapNeverPublishesThenAbortsTheExactRun() {
        loop.start(first, new Scene("a") {
            @Override public ClassicFrame draw() { throw new IllegalStateException("failed first swap"); }
        }, ignored -> {}, error, true);
        drain(gl);
        drain(ui);
        assertFalse(loop.accept(first, first.lease()));
        assertTrue(frames.isEmpty());
        assertEquals(Arrays.asList("a open", "a close", "error"), trace);
    }

}
