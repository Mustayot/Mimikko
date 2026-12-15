package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.assertEquals;

public final class FloatingProxyModeTest {
    @Test public void preservesOriginalModeIdsAndFallsBackForUnavailableProxies() {
        assertEquals(FloatingProxyMode.SERVANT, FloatingProxyMode.saved(0));
        assertEquals(FloatingProxyMode.MUTE, FloatingProxyMode.saved(2));
        assertEquals(0, FloatingProxyMode.SERVANT.proxyId);
        assertEquals(2, FloatingProxyMode.MUTE.proxyId);
        for (int unavailable : new int[] {-1, 1, 3, Integer.MAX_VALUE}) {
            assertEquals(FloatingProxyMode.SERVANT, FloatingProxyMode.saved(unavailable));
        }
    }
}
