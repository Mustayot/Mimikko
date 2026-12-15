package org.mimikko.launcher.companion;

import org.junit.Test;

import static org.junit.Assert.*;

public final class ClassicWardrobeStatusTest {
    private final ClassicWardrobeStatus gate = new ClassicWardrobeStatus();

    @Test public void disabledNeverOffersCheckingOrNormalWardrobeAccess() {
        assertNull(gate.start(false, true, true));
        assertEquals(ClassicWardrobeStatus.Status.DISABLED, gate.status(false, true, false));
    }

    @Test public void missingDoesNotAutoLoopAndUserCanRetryTheSameOwnedRoute() {
        ClassicWardrobeStatus.Attempt first = gate.start(true, false, false);
        assertNotNull(first);
        assertEquals(ClassicWardrobeStatus.Status.PREPARING, gate.status(true, false, false));
        assertTrue(gate.finish(first, false));
        assertEquals(ClassicWardrobeStatus.Status.UNAVAILABLE, gate.status(true, false, false));
        assertNull(gate.start(true, false, false));
        ClassicWardrobeStatus.Attempt user = gate.start(true, true, false);
        assertNotNull(user);
        assertEquals(ClassicWardrobeStatus.Status.PREPARING, gate.status(true, false, false));
        assertTrue(gate.finish(user, false));
        // A loaded result cannot authorize the route before Home attaches its exact owner.
        assertEquals(ClassicWardrobeStatus.Status.UNAVAILABLE, gate.status(true, false, false));
        assertEquals(ClassicWardrobeStatus.Status.READY, gate.status(true, true, false));
        assertEquals(ClassicWardrobeStatus.Status.APPLYING, gate.status(true, true, true));
    }

    @Test public void lateCancelledResultCannotReplaceAnExplicitRetryOrItsError() {
        ClassicWardrobeStatus.Attempt first = gate.start(true, true, false);
        assertTrue(gate.cancel(first, false));
        assertNull(gate.start(true, false, false));
        ClassicWardrobeStatus.Attempt replacement = gate.start(true, true, false);
        assertNotNull(replacement);
        assertFalse(gate.finish(first, false));
        assertFalse(gate.cancel(first, false));
        assertEquals(ClassicWardrobeStatus.Status.PREPARING, gate.status(true, false, false));
        assertTrue(gate.finish(replacement, true));
        assertEquals(ClassicWardrobeStatus.Status.ERROR, gate.status(true, false, false));
        assertNull(gate.start(true, false, false));
    }

    @Test public void interruptedAutomaticPreparationCanResumeButNeverRevivesOldAttempt() {
        ClassicWardrobeStatus.Attempt first = gate.start(true, false, false);
        assertTrue(gate.cancel(first, true));
        ClassicWardrobeStatus.Attempt next = gate.start(true, false, false);
        assertNotNull(next);
        assertFalse(gate.finish(first, false));
        assertTrue(gate.finish(next, true));
        assertNull(gate.start(true, false, false));
        assertNotNull(gate.start(true, false, true)); // Another existing consumer prepared real content.
    }
}
