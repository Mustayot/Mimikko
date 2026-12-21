package org.mimikko.launcher.companion;

import org.junit.Test;

import static org.junit.Assert.*;

public final class ClassicWardrobeStatusTest {
    private long now;
    private final ClassicWardrobeStatus gate = new ClassicWardrobeStatus(() -> now);

    @Test public void disabledNeverOffersCheckingOrNormalWardrobeAccess() {
        assertNull(gate.start(false, new Object(), true));
        assertEquals(ClassicWardrobeStatus.Status.DISABLED, gate.status(false, true, true, false, false));
    }

    @Test public void defaultUnconfiguredSourceCannotOfferEvenATemporarilyReadyOrFailedRoute() {
        assertFalse(ClassicReadiness.hasOriginalSource());
        gate.markError();
        assertEquals(ClassicWardrobeStatus.Status.NO_SOURCE, gate.status(true, false, true, false, false));
        assertEquals(ClassicWardrobeStatus.Status.NO_SOURCE, gate.status(true, false, false, false, false));
        assertEquals(ClassicWardrobeStatus.Status.DISABLED, gate.status(false, false, false, false, false));
    }

    @Test public void missingDoesNotAutoLoopAndUserCanRetryTheSameOwnedRoute() {
        ClassicWardrobeStatus.Attempt first = gate.start(true, null, false);
        assertNotNull(first);
        assertEquals(ClassicWardrobeStatus.Status.PREPARING, gate.status(true, true, false, false, false));
        assertTrue(gate.finish(first, ClassicWardrobeStatus.Result.MISSING));
        assertEquals(ClassicWardrobeStatus.Status.MISSING, gate.status(true, true, false, false, false));
        assertNull(gate.start(true, null, false));
        ClassicWardrobeStatus.Attempt user = gate.start(true, new Object(), false);
        assertNotNull(user);
        assertEquals(ClassicWardrobeStatus.Status.PREPARING, gate.status(true, true, false, false, false));
        assertTrue(gate.finish(user, ClassicWardrobeStatus.Result.PREPARED));
        // A loaded result cannot authorize the route before Home attaches its exact owner.
        assertEquals(ClassicWardrobeStatus.Status.UNCHECKED, gate.status(true, true, false, false, false));
        assertEquals(ClassicWardrobeStatus.Status.HOME_REQUIRED, gate.status(true, true, false, false, true));
        assertEquals(ClassicWardrobeStatus.Status.READY, gate.status(true, true, true, false, true));
        assertEquals(ClassicWardrobeStatus.Status.APPLYING, gate.status(true, true, true, true, false));
    }

    @Test public void lateCancelledResultCannotReplaceAnExplicitRetryOrItsError() {
        ClassicWardrobeStatus.Attempt first = gate.start(true, new Object(), false);
        assertTrue(gate.cancel(first, false));
        assertNull(gate.start(true, null, false));
        ClassicWardrobeStatus.Attempt replacement = gate.start(true, new Object(), false);
        assertNotNull(replacement);
        assertFalse(gate.finish(first, ClassicWardrobeStatus.Result.PREPARED));
        assertFalse(gate.cancel(first, false));
        assertEquals(ClassicWardrobeStatus.Status.PREPARING, gate.status(true, true, false, false, false));
        assertTrue(gate.finish(replacement, ClassicWardrobeStatus.Result.ERROR));
        assertEquals(ClassicWardrobeStatus.Status.ERROR, gate.status(true, true, false, false, false));
        assertNull(gate.start(true, null, false));
    }

    @Test public void interruptedAutomaticPreparationCanResumeButNeverRevivesOldAttempt() {
        ClassicWardrobeStatus.Attempt first = gate.start(true, null, false);
        assertTrue(gate.cancel(first, true));
        ClassicWardrobeStatus.Attempt next = gate.start(true, null, false);
        assertNotNull(next);
        assertFalse(gate.finish(first, ClassicWardrobeStatus.Result.PREPARED));
        assertTrue(gate.finish(next, ClassicWardrobeStatus.Result.ERROR));
        assertNull(gate.start(true, null, false));
        assertNotNull(gate.start(true, null, true)); // Another existing consumer prepared real content.
    }

    @Test public void explicitResultRequiresItsOwnShowingDialogAtFinalDelivery() {
        Object initiating = new Object();
        Object replacement = new Object();
        ClassicWardrobeStatus.Attempt first = gate.start(true, initiating, false);
        assertNotNull(first);
        assertFalse(gate.accepts(first, initiating, false)); // Dismissed; callback still queued.
        assertFalse(gate.accepts(first, replacement, true));
        assertTrue(gate.cancel(first, false));
        ClassicWardrobeStatus.Attempt next = gate.start(true, replacement, false);
        assertFalse(gate.accepts(first, replacement, true));
        assertTrue(gate.accepts(next, replacement, true));
        assertTrue(gate.finish(next, ClassicWardrobeStatus.Result.PREPARED));
        assertFalse(gate.accepts(next, replacement, true));
    }

    @Test public void delayedSuccessAtDeadlineNoLongerAuthorizesAttachment() {
        Object dialog = new Object();
        ClassicWardrobeStatus.Attempt waiting = gate.start(true, dialog, false);
        now = ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS - 1;
        assertFalse(gate.expired(waiting));
        assertTrue(gate.accepts(waiting, dialog, true));
        now++;
        assertTrue(gate.expired(waiting));
        assertFalse(gate.finish(waiting, ClassicWardrobeStatus.Result.PREPARED));
        assertTrue(gate.timeout(waiting));
        assertEquals(ClassicWardrobeStatus.Status.ERROR, gate.status(true, true, false, false, false));
        assertNull(gate.start(true, null, false)); // Timeouts never create background retries.
    }

    @Test public void timedOutAutomaticCheckDoesNotOwnReplacementRetry() {
        ClassicWardrobeStatus.Attempt old = gate.start(true, null, false);
        now = ClassicWardrobeStatus.PREPARATION_TIMEOUT_MS;
        assertTrue(gate.timeout(old));
        Object dialog = new Object();
        ClassicWardrobeStatus.Attempt fresh = gate.start(true, dialog, false);
        assertFalse(gate.timeout(old));
        assertFalse(gate.finish(old, ClassicWardrobeStatus.Result.ERROR));
        assertEquals(ClassicWardrobeStatus.Status.PREPARING, gate.status(true, true, false, false, false));
        assertTrue(gate.accepts(fresh, dialog, true));
        assertTrue(gate.finish(fresh, ClassicWardrobeStatus.Result.PREPARED));
        assertEquals(ClassicWardrobeStatus.Status.READY, gate.status(true, true, true, false, false));
    }
}
