package com.android.launcher3.pageindicators;

import android.graphics.Canvas;
import android.graphics.Paint;

import java.util.function.IntToLongFunction;
import java.util.function.IntUnaryOperator;

/** Draw the classic portrait Home dots without changing the real drawer handle. */
final class ClassicWorkspaceMarkers {
    // L3 k6: 10 dp diameter in a 12 dp band; the pinned portrait caret occupies a 32 dp strip.
    private static final float RADIUS_DP = 5f;
    private static final float BAND_DP = 12f;
    private static final float MIN_HEIGHT_DP = 28f;
    private static final int INACTIVE_ALPHA = 0x34000000;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final WorkspaceMarkerTravel.Motion motion = new WorkspaceMarkerTravel.Motion();
    private long[] screens = new long[0];
    private int[] offsets = new int[0];
    private boolean wasRtl;
    private int oldWidth;
    private int oldHeight;
    private float oldDensity;

    boolean draw(Canvas canvas, int width, int height, float density, boolean rtl, int ink,
            int pageCount, int activePage, IntToLongFunction boundScreen, boolean ready,
            int scrollX, IntUnaryOperator scrollForPage, boolean animate, long frameTime,
            Runnable invalidateFrame) {
        if (density <= 0f || width <= 0 || height < MIN_HEIGHT_DP * density) {
            reset();
            return false;
        }
        boolean changed = screens.length != pageCount;
        if (changed) {
            screens = new long[pageCount];
            offsets = new int[pageCount];
        }
        changed |= oldWidth != width || oldHeight != height || oldDensity != density || wasRtl != rtl;
        oldWidth = width;
        oldHeight = height;
        oldDensity = density;
        wasRtl = rtl;
        int count = 0;
        for (int page = 0; page < pageCount; page++) {
            long screen = boundScreen.applyAsLong(page);
            int offset = ready ? scrollForPage.applyAsInt(page) : 0;
            changed |= screens[page] != screen || offsets[page] != offset;
            screens[page] = screen;
            offsets[page] = offset;
            // Services and transient pages do not occupy a dot.
            if (screen >= 0) count++;
        }
        boolean geometryReady = ready;
        for (int page = 1; page < pageCount; page++) {
            if (rtl ? offsets[page] >= offsets[page - 1] : offsets[page] <= offsets[page - 1]) {
                geometryReady = false;
                break;
            }
        }
        if (changed || !geometryReady) reset();
        if (count == 0) return true;

        float radius = Math.min(RADIUS_DP * density, width / (3f * count + 1f));
        if (radius < 1f) {
            reset();
            return false;
        }
        float progress = WorkspaceMarkerTravel.sample(pageCount, activePage, rtl, geometryReady, scrollX,
                slot -> screens[slot], slot -> offsets[slot]);
        float position = motion.update(progress, frameTime, animate && geometryReady);
        if (motion.running()) invalidateFrame.run();
        float step = 3f * radius * (rtl ? -1f : 1f);
        float start = width / 2f - step * (count - 1) / 2f;
        // Keep the separate legacy Drawer caret directly above this bottom band.
        float y = height - BAND_DP * density / 2f;
        int rgb = ink & 0x00ffffff;
        for (int dot = 0; dot < count; dot++) {
            paint.setColor(rgb | (dot == position ? 0xff000000 : INACTIVE_ALPHA));
            canvas.drawCircle(start + dot * step, y, radius, paint);
        }
        if (position >= 0f && position != (int) position) {
            int page = (int) position;
            float fraction = position - page;
            // The leading edge moves first, then the trailing edge. Mirror the complete shape.
            float from = start + step * (page + Math.max(0f, 2f * fraction - 1f));
            float to = start + step * (page + Math.min(1f, 2f * fraction));
            paint.setColor(rgb | 0xff000000);
            canvas.drawRoundRect(Math.min(from, to) - radius, y - radius,
                    Math.max(from, to) + radius, y + radius, radius, radius, paint);
        }
        return true;
    }

    void reset() {
        motion.reset();
    }
}
