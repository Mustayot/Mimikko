package com.android.launcher3;

/** The two live local modes, using the L3 proxy IDs rather than dialog positions. */
enum FloatingProxyMode {
    SERVANT(0), MUTE(2);

    static final String KEY = "key_float_ball_type";
    final int proxyId;

    FloatingProxyMode(int proxyId) {
        this.proxyId = proxyId;
    }

    static FloatingProxyMode saved(int proxyId) {
        return proxyId == MUTE.proxyId ? MUTE : SERVANT;
    }
}
