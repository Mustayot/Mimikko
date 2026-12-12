package com.android.launcher3.compat;

import static org.junit.Assert.assertEquals;
import org.junit.Test;

public class ProfileSerialTest {
    @Test public void missingProfileIsNeverOwner() {
        assertEquals(-1L, UserManagerCompatVL.cachedSerial(null));
        assertEquals(0L, UserManagerCompatVL.cachedSerial(0L));
        assertEquals(27L, UserManagerCompatVL.cachedSerial(27L));
    }
}
