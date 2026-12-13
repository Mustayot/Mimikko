package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.*;

public class BackgroundTapTest {
    @Test public void closesForARealOutsideTapOnce() {
        BackgroundTap tap = new BackgroundTap();
        tap.start(11, 8, false);
        assertTrue(tap.finish(11, 9, 2));
        assertFalse(tap.finish(11, 9, 2));
    }

    @Test public void overridingInsideDownDisarmsAnInterceptedStream() {
        BackgroundTap tap = new BackgroundTap();
        tap.start(100, 90, false);
        // Child interception may cause an earlier UP to bypass the parent entirely.
        tap.start(101, 90, true);
        assertFalse(tap.finish(101, 91, 6));
    }

    @Test public void slopAndCancellationNeverDismiss() {
        BackgroundTap tap = new BackgroundTap();
        tap.start(0, 0, false);
        assertFalse(tap.finish(3, 4, 5));
        tap.start(9, 10, false);
        tap.cancel();
        assertFalse(tap.finish(9, 10, 5));
    }
}
