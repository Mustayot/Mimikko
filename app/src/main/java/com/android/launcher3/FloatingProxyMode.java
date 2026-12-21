package com.android.launcher3;

/** Supported L3 modes in donor menu order, not in numeric ID order. */
enum FloatingProxyMode {
    SERVANT(0), MUTE(2), MEMORY(1);

    static final String KEY = "key_float_ball_type";
    static final String MEMORY_SELECTED = "floating.memory.selected";
    final int proxyId;

    FloatingProxyMode(int proxyId) {
        this.proxyId = proxyId;
    }


    static FloatingProxyMode saved(int proxyId, boolean memorySelected) {
        // Previously unsupported numeric values did not start system reads.
        if (proxyId == MEMORY.proxyId && memorySelected) return MEMORY;
        return proxyId == MUTE.proxyId ? MUTE : SERVANT;
    }
}
