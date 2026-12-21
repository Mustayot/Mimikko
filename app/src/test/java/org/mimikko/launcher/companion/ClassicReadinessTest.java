package org.mimikko.launcher.companion;

import org.junit.Test;

import java.io.IOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

import static org.junit.Assert.*;

public final class ClassicReadinessTest {
    private final ArrayDeque<Runnable> worker = new ArrayDeque<>();
    private final ArrayDeque<Runnable> ui = new ArrayDeque<>();
    private final ClassicReadiness.State state = new ClassicReadiness.State(worker::add, ui::add);
    private final List<ClassicReadiness.Snapshot> results = new ArrayList<>();
    private final ClassicReadiness.Prepared prepared = new ClassicReadiness.Prepared() {
        @Override public ClassicHomePlayback.PreparedSurface create(
                android.content.Context context, Consumer<BooleanSupplier> failed) {
            throw new AssertionError("Must not attach while preparing");
        }

        @Override public List<ClassicActionTiming.Band> schedule() { return Collections.emptyList(); }
    };

    private void complete() {
        worker.remove().run();
        ui.remove().run();
    }

    @Test public void coalescesWithoutLeakingCancelledConsumerOrCallingInline() {
        ClassicReadiness.Request cancelled = state.prepare(() -> prepared, results::add);
        state.prepare(() -> { throw new AssertionError(); }, results::add);
        cancelled.cancel();
        worker.remove().run();
        assertFalse(state.current().ready);
        assertTrue(results.isEmpty());
        ui.remove().run();
        assertEquals(1, results.size());
        assertSame(state.current(), results.get(0));
        assertTrue(state.current().ready);
        state.prepare(() -> { throw new AssertionError(); }, results::add).cancel();
        ui.remove().run();
        assertEquals(1, results.size());
        assertTrue(worker.isEmpty());
    }

    @Test public void cancelledLateSuccessCannotDisplaceNewGeneration() {
        ClassicReadiness.Request first = state.prepare(() -> prepared, results::add);
        worker.remove().run();
        first.cancel();
        state.prepare(() -> null, results::add);
        ui.remove().run();
        assertEquals(0, state.current().generation);
        complete();
        assertEquals(1, results.size());
        assertEquals("missing", state.current().reason);
        assertEquals(2, state.current().generation);
    }

    @Test public void rejectBrokenInputAndIgnoreFailureFromReplacedSurface() {
        state.prepare(() -> { throw new IOException(); }, results::add);
        complete();
        assertEquals("error", state.current().reason);
        state.prepare(() -> prepared, results::add);
        complete();
        ClassicReadiness.Snapshot first = state.current();
        state.failed(first);
        assertFalse(state.current().ready);
        state.prepare(() -> prepared, results::add);
        complete();
        state.failed(first);
        assertTrue(state.current().ready);
        assertTrue(first.generation < state.current().generation);
    }

    @Test public void aTimedOutHomeTicketDoesNotCancelACoalescedFirstRunLoad() {
        long[] now = {0};
        ClassicWardrobeStatus gate = new ClassicWardrobeStatus(() -> now[0]);
        Object dialog = new Object();
        ClassicWardrobeStatus.Attempt attempt = gate.start(true, dialog, false);
        List<ClassicReadiness.Snapshot> home = new ArrayList<>();
        ClassicReadiness.Request ticket = state.prepare(() -> prepared, home::add);
        state.prepare(() -> { throw new AssertionError("Must share the existing load"); }, results::add);
        worker.remove().run(); // Completed on worker, but no result delivered to Home yet.
        now[0] = ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS;
        assertTrue(gate.timeout(attempt));
        ticket.cancel();
        ui.remove().run();
        assertTrue(home.isEmpty());
        assertEquals(1, results.size());
        assertTrue(results.get(0).ready);
        assertEquals(ClassicWardrobeStatus.Status.ERROR, gate.status(true, true, false, false, false));
    }
}
