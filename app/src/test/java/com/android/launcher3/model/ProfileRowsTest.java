package com.android.launcher3.model;

import static org.junit.Assert.*;

import org.junit.Test;

public class ProfileRowsTest {
    @Test public void unknownSerialDefersTheWholeFolderNotAnUnrelatedUser() {
        ProfileRows rows = new ProfileRows();
        rows.observe(22, 5, true);
        rows.observe(5, -100, true);
        rows.observe(23, 5, false);
        rows.observe(42, -101, false);
        assertFalse(rows.complete());
        assertTrue(rows.skip(5, -100));
        assertTrue(rows.skip(22, 5));
        assertTrue(rows.skip(23, 5));
        assertTrue(rows.skip(42, -101));
        assertFalse(rows.skip(6, -100));
        assertFalse(rows.skip(24, 6));
        ProfileRows refreshed = new ProfileRows();
        refreshed.observe(23, 5, true);
        assertTrue(refreshed.complete());
        assertFalse(refreshed.skip(5, -100));
    }

    @Test public void cachedProfileDoesNotGuaranteeCurrentAccess() {
        assertFalse(ProfileRows.canResolve(false, () -> { throw new AssertionError(); }));
        assertFalse(ProfileRows.canResolve(true, () -> { throw new SecurityException(); }));
        assertFalse(ProfileRows.canResolve(true, () -> false));
        assertTrue(ProfileRows.canResolve(true, () -> true));
    }
}
