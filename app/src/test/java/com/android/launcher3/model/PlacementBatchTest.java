package com.android.launcher3.model;

import static org.junit.Assert.*;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import org.junit.Test;

/** Null operation tokens stand in for Android builders, never for an actual provider commit. */
public class PlacementBatchTest {
    @Test public void nestedDropEncodesOnWorkerThenPublishesInOrder() {
        List<Runnable> worker = new ArrayList<>();
        List<String> trace = new ArrayList<>();
        PlacementBatch edits = new PlacementBatch(worker::add, ops -> {
            trace.add("commit:" + ops.size());
            return true;
        });
        edits.run(() -> {
            edits.run(() -> edits.add(() -> {
                trace.add("encode");
                return null;
            }, () -> trace.add("neighbor")));
            edits.add(() -> null, () -> trace.add("pin"));
        });
        assertFalse(edits.active());
        assertTrue(trace.isEmpty());
        assertEquals(1, worker.size());
        worker.get(0).run();
        assertEquals(Arrays.asList("encode", "commit:2", "neighbor", "pin"), trace);
    }

    @Test public void failedCommitDoesNotPublishAndAbortedEditDoesNotQueue() {
        List<Integer> attempts = new ArrayList<>();
        PlacementBatch edits = new PlacementBatch(Runnable::run, ops -> {
            attempts.add(ops.size());
            return false;
        });
        assertThrows(IllegalStateException.class, () -> edits.run(() -> {
            edits.add(() -> null, () -> fail("aborted"));
            throw new IllegalStateException();
        }));
        edits.run(() -> {});
        assertFalse(edits.active());
        assertTrue(attempts.isEmpty());
        edits.run(() -> edits.add(() -> null, () -> fail("failed commit")));
        assertEquals(Arrays.asList(1), attempts);
    }
}
