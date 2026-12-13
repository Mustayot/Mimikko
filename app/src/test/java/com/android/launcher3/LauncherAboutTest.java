package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

public class LauncherAboutTest {
    @Test public void websiteTapAcceptsFirstClickImmediatelyAndUsesHalfSecondWindow() {
        LauncherAbout.WebsiteTap gate = new LauncherAbout.WebsiteTap();
        assertTrue(gate.accept(0));
        assertFalse(gate.accept(0));
        assertFalse(gate.accept(499));
        assertTrue(gate.accept(500));
        assertFalse(gate.accept(999));
        assertTrue(gate.accept(1000));
    }

    @Test public void separateAboutScreenDoesNotInheritPreviousWindow() {
        LauncherAbout.WebsiteTap previous = new LauncherAbout.WebsiteTap();
        assertTrue(previous.accept(10_000));
        assertFalse(previous.accept(10_100));
        assertTrue(new LauncherAbout.WebsiteTap().accept(10_100));
    }
}
