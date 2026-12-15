package org.mimikko.launcher.companion;

import org.junit.Test;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

import static org.junit.Assert.*;

public final class ClassicRenderLoopTest {
    private final ArrayDeque<Runnable> gl = new ArrayDeque<>();
    private final ArrayDeque<Runnable> ui = new ArrayDeque<>();
    private final ArrayDeque<Runnable> frames = new ArrayDeque<>();
    private final List<String> trace = new ArrayList<>();
    private final ClassicRenderLoop loop = new ClassicRenderLoop(new ClassicRenderLoop.Queue() {
        @Override public void post(Runnable work) { gl.add(work); }
        @Override public void nextFrame(Runnable work) { frames.add(work); }
    }, ui::add);
    private final ClassicPerformer.Presentation first = new ClassicPerformer.Presentation();
    private final ClassicPerformer.Presentation second = new ClassicPerformer.Presentation();
    private final Runnable error = () -> trace.add("error");

    private class Scene implements ClassicRenderLoop.Scene {
        final String name;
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
        @Override public void close() { trace.add(name + " close"); }
    }

    private static void drain(ArrayDeque<Runnable> tasks) {
        while (!tasks.isEmpty()) tasks.remove().run();
    }

    @Test public void inboundHomeOwnsOnlyContextAndRejectsRetiredCommands() {
        loop.start(first, new Scene("a"), error);
        drain(gl);
        loop.command(first, scene -> scene.lip("stale", 1));
        loop.start(second, new Scene("b"), error);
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
        loop.start(first, new Scene("a"), error);
        drain(gl);
        loop.command(first, scene -> { throw new IllegalStateException(); });
        drain(gl);
        frames.remove().run();
        loop.start(first, new Scene("b"), error);
        drain(ui);
        assertFalse(first.acceptsTap(1, 2));
        drain(gl);
        drain(ui);
        assertTrue(first.acceptsTap(1, 2));
        assertEquals(Arrays.asList("a open", "a draw", "a close", "b open", "b draw"), trace);
    }

    @Test public void failedOpenClosesOnceWithoutDrawingOrRestoringStaleFrame() {
        loop.start(first, new Scene("a") {
            @Override public void open() { throw new IllegalStateException(); }
        }, error);
        drain(gl);
        drain(ui);
        drain(gl);
        assertEquals(Arrays.asList("a close", "error"), trace);
        assertFalse(first.acceptsTap(1, 2));
        assertTrue(frames.isEmpty());
    }

    @Test public void cancelBeforeOpenDoesNotAllocate() {
        loop.start(first, new Scene("a"), error);
        loop.stop(first);
        drain(gl);
        drain(ui);
        assertTrue(trace.isEmpty());
    }
}
