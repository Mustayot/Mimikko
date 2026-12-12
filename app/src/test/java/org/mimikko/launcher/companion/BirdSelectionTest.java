package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.util.ArrayDeque;
import java.util.Deque;

import org.junit.Test;

public class BirdSelectionTest {
    private final Deque<Runnable> loads = new ArrayDeque<>();
    private final Deque<Runnable> commits = new ArrayDeque<>();
    private final BirdSelection selection = new BirdSelection(loads::add, commits::add);
    private BirdSelection.Look current;
    private int accepted, rejected;

    private void ready(BirdSelection.Look next) {
        if (next == null) rejected++;
        else {
            current = next;
            accepted++;
        }
    }

    @Test public void rapidReselectionDiscardsLateWorkerAndAlreadyPostedFailure() {
        selection.request(false, false, true, Chirp::samples, this::ready);
        selection.request(true, false, false, () -> null, this::ready);
        loads.removeLast().run();
        selection.request(true, true, false, Hoot::samples, this::ready);
        loads.removeLast().run();
        loads.removeFirst().run();
        assertNull(current);
        while (!commits.isEmpty()) commits.remove().run();
        assertEquals(1, accepted);
        assertEquals(0, rejected);
        assertTrue(current.owl && current.cape && !current.teal);
        assertArrayEquals(Hoot.samples(), current.pcm);
    }

    @Test public void missingOrWrongClipKeepsPreviousCharacterOutfitAndPalette() {
        selection.request(false, true, true, Chirp::samples, this::ready);
        loads.remove().run();
        commits.remove().run();
        BirdSelection.Look original = current;
        selection.request(true, false, false, () -> null, this::ready);
        loads.remove().run();
        commits.remove().run();
        selection.request(true, false, false, Chirp::samples, this::ready);
        loads.remove().run();
        commits.remove().run();
        assertEquals(2, rejected);
        assertSame(original, current);
        assertTrue(!current.owl && current.cape && current.teal);
    }

    @Test public void unbindRejectsPendingAndQueuedResultsEvenAfterRebind() {
        selection.request(false, false, true, Chirp::samples, this::ready);
        loads.remove().run();
        selection.cancel();
        selection.request(true, false, true, Hoot::samples, this::ready);
        selection.cancel();
        loads.remove().run();
        selection.request(false, false, false, Chirp::samples, this::ready);
        loads.remove().run();
        while (!commits.isEmpty()) commits.remove().run();
        assertEquals(1, accepted);
        assertFalse(current.teal);
    }
}
