package com.android.launcher3;

/** Recovered P5 edge and release arithmetic, separate from maintained Home arbitration. */
final class NotesEdgeGesture {
    static final int EDGE_DP = 20;
    static final int PEEK_DELAY_MS = 160;
    private static final float MIN_FLING_DP_PER_SECOND = 400;

    private NotesEdgeGesture() {}

    static boolean startEdge(float x, int left, int right, float density, boolean rtl) {
        if (!Float.isFinite(x) || x < left || x >= right || !(density > 0)) return false;
        int width = Math.round(EDGE_DP * density);
        int pixel = (int) x;
        return rtl ? pixel > right - width : pixel < left + width;
    }

    static boolean meetsSourceSlop(float deltaX, int slop) {
        return Float.isFinite(deltaX) && Math.abs(deltaX) > slop;
    }

    static boolean mayTakeUnclaimedMove(float dx, float dy, int slop, boolean rtl) {
        // The maintained Home gives the outward/system direction and vertical owners priority.
        return meetsSourceSlop(dx, slop) && Float.isFinite(dy)
                && logical(dx, rtl) > 0 && Math.abs(dx) >= Math.abs(dy);
    }

    static float offset(float dx, int width, boolean rtl) {
        return width > 0 && Float.isFinite(dx)
                ? Math.min(1f, Math.max(0f, logical(dx, rtl) / width)) : 0f;
    }

    static boolean settleOpen(float offset, float xVelocity, float density, boolean rtl) {
        if (!Float.isFinite(offset) || !Float.isFinite(xVelocity) || !(density > 0)) return false;
        return Math.abs(xVelocity) >= MIN_FLING_DP_PER_SECOND * density
                ? logical(xVelocity, rtl) > 0 : offset > .5f;
    }

    private static float logical(float horizontal, boolean rtl) {
        return rtl ? -horizontal : horizontal;
    }
}
