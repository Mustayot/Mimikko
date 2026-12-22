package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.assertEquals;

public final class FloatingProxyModeTest {
    @Test public void preservesOriginalModeIdsAndFallsBackForUnavailableProxies() {
        assertEquals(FloatingProxyMode.SERVANT, FloatingProxyMode.saved(0, false));
        assertEquals(FloatingProxyMode.MUTE, FloatingProxyMode.saved(2, false));
        assertEquals(0, FloatingProxyMode.SERVANT.proxyId);
        assertEquals(2, FloatingProxyMode.MUTE.proxyId);
        for (int unavailable : new int[] {-1, 1, 3, Integer.MAX_VALUE}) {
            assertEquals(FloatingProxyMode.SERVANT, FloatingProxyMode.saved(unavailable, false));
        }
    }

    @Test public void memoryNeedsItsExplicitChoiceAndKeepsTheOriginalId() {
        assertEquals(1, FloatingProxyMode.MEMORY.proxyId);
        assertEquals(FloatingProxyMode.SERVANT, FloatingProxyMode.saved(1, false));
        assertEquals(FloatingProxyMode.MEMORY, FloatingProxyMode.saved(1, true));
        assertEquals(FloatingProxyMode.MUTE, FloatingProxyMode.saved(2, true));
    }
}
