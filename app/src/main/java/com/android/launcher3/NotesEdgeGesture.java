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

    static int openingPixels(float offset, int width) {
        return Math.round(offset * width);
    }

    static boolean settleOpening(float offset, int width, float xVelocity, float density, boolean rtl) {
        return Float.isFinite(offset) && width > 0
                && settleOpen(openingPixels(offset, width) > width / 2, xVelocity, density, rtl);
    }

    static boolean settleOpen(float offset, float xVelocity, float density, boolean rtl) {
        return Float.isFinite(offset) && settleOpen(offset > .5f, xVelocity, density, rtl);
    }

    private static boolean settleOpen(boolean beyondHalf, float xVelocity, float density, boolean rtl) {
        if (!Float.isFinite(xVelocity) || !(density > 0)) return false;
        return Math.abs(xVelocity) >= MIN_FLING_DP_PER_SECOND * density
                ? logical(xVelocity, rtl) > 0 : beyondHalf;
    }

    /** L3 drag helper's horizontal-axis duration, independent of list scroll velocity. */
    static int settleDuration(float distance, int width, float xVelocity, float density) {
        if (!Float.isFinite(distance) || distance <= 0 || width <= 0) return 0;
        int pixels = Math.min(width, Math.max(1, Math.round(distance)));
        float fraction = (float) pixels / width;
        int velocity = Float.isFinite(xVelocity) ? Math.abs((int) xVelocity) : 0;
        if (velocity == 0 || velocity < (int) (MIN_FLING_DP_PER_SECOND * density)) {
            return Math.min(600, (int) ((1 + fraction) * 256));
        }
        float half = width / 2;
        float influence = half + (float) Math.sin((fraction - .5f) * .47123894f) * half;
        return (int) Math.max(1L, Math.min(600L, 4L * Math.round(1000f * influence / velocity)));
    }

    /** The L3 tension curve without extending the secure sheet beyond its window. */
    static float settleProgress(float time) {
        float end = time - 1f;
        return Math.max(0f, Math.min(1f, 1f + end * end * (2.3f * end + 1.3f)));
    }

    private static float logical(float horizontal, boolean rtl) {
        return rtl ? -horizontal : horizontal;
    }
}
