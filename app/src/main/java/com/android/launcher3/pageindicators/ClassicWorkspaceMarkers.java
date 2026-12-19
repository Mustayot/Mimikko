package com.android.launcher3.pageindicators;

import android.graphics.Canvas;
import android.graphics.Paint;

import java.util.function.IntToLongFunction;

/** Draw the settled classic Home dots without changing the workspace pages or drawer handle. */
final class ClassicWorkspaceMarkers {
    // L3 k6: 10 dp diameter in a 12 dp band; the pinned portrait caret occupies a 32 dp strip.
    private static final float RADIUS_DP = 5f;
    private static final float BAND_DP = 12f;
    private static final float MIN_HEIGHT_DP = 28f;
    private static final int INACTIVE_ALPHA = 0x34000000;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

    boolean draw(Canvas canvas, int width, int height, float density, boolean rtl, int ink,
            int pageCount, int activePage, IntToLongFunction boundScreen) {
        if (density <= 0f || width <= 0 || height < MIN_HEIGHT_DP * density) return false;
        int count = 0, selected = -1;
        for (int slot = 0; slot < pageCount; slot++) {
            // In this port Services is -301, companion is 0, and persisted desktops are
            // positive. Other negative IDs are auxiliary; never assign them a desktop dot.
            if (boundScreen.applyAsLong(slot) < 0) continue;
            if (slot == activePage) selected = count;
            count++;
        }
        if (count == 0) return true;

        float radius = Math.min(RADIUS_DP * density, width / (3f * count + 1f));
        if (radius < 1f) return false;
        float spacing = 3f * radius;
        float direction = rtl ? -1f : 1f;
        float x = width / 2f - direction * spacing * (count - 1) / 2f;
        // Keep the separate legacy Drawer caret directly above this bottom band.
        float y = height - BAND_DP * density / 2f;
        int rgb = ink & 0x00ffffff;
        for (int dot = 0; dot < count; dot++) {
            paint.setColor(rgb | (dot == selected ? 0xff000000 : INACTIVE_ALPHA));
            canvas.drawCircle(x, y, radius, paint);
            x += direction * spacing;
        }
        return true;
    }
}
