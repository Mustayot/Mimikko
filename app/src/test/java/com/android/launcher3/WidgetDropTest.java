package com.android.launcher3;

import static com.android.launcher3.WidgetDrop.*;
import static com.android.launcher3.WidgetDrop.Next.*;
import static org.junit.Assert.*;

import org.junit.Test;

public class WidgetDropTest {
    @Test public void onlyAnExplicitPlatformGrantSkipsTheBindingDialog() {
        assertTrue(bindWithGrant(() -> true));
        assertFalse(bindWithGrant(() -> false));
        assertFalse(bindWithGrant(() -> { throw new SecurityException(); }));
    }

    @Test(expected = IllegalStateException.class)
    public void failedServiceDoesNotTriggerAnotherBindAttempt() {
        bindWithGrant(() -> { throw new IllegalStateException(); });
    }

    @Test public void consentIsNotConfiguration() {
        assertEquals(CONFIGURE, afterResult(11, 11, true, true, true, true, false));
        assertEquals(PLACE, afterResult(11, 11, true, true, true, true, true));
        assertEquals(PLACE, afterResult(11, 11, true, true, true, false, false));
    }

    @Test public void cancelOrLostSlotAtEitherStageCannotCommit() {
        for (boolean second : new boolean[]{false, true}) {
            assertEquals(CANCEL, afterResult(11, 11, false, true, true, true, second));
            assertEquals(CANCEL, afterResult(11, 12, true, true, true, true, second));
            assertEquals(CANCEL, afterResult(11, 11, true, false, true, true, second));
            assertEquals(CANCEL, afterResult(11, 11, true, true, false, true, second));
            assertEquals(CANCEL, afterResult(0, 0, true, true, true, true, second));
        }
    }

    @Test public void requireHostProviderAndCurrentProfileTogether() {
        int[] owned = {3, 12};
        assertTrue(matches(12, owned, "clock", "clock", 0, 0, 0));
        assertFalse(matches(13, owned, "clock", "clock", 0, 0, 0));
        assertFalse(matches(12, owned, "clock", "weather", 0, 0, 0));
        assertFalse(matches(12, owned, "clock", null, 0, 0, 0));
        assertFalse(matches(12, owned, "clock", "clock", 0, 1, 0));
        assertFalse(matches(12, owned, "clock", "clock", 1, 0, 0));
        assertFalse(matches(12, owned, "clock", "clock", 1, 1, 0));
    }
}
