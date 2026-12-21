package com.android.launcher3.pageindicators;

import java.util.function.IntToLongFunction;
import java.util.function.IntUnaryOperator;

/** Map native physical pager offsets to the original half-step desktop marker positions. */
final class WorkspaceMarkerTravel {
    static final float NONE = -1f;

    static float sample(int pageCount, int currentPage, boolean rtl, boolean ready, int scrollX,
            IntToLongFunction screenIds, IntUnaryOperator scrollForPage) {
        int settled = -1;
        int dot = 0;
        for (int page = 0; page < pageCount; page++) {
            if (screenIds.applyAsLong(page) < 0) continue;
            if (page == currentPage) settled = dot;
            dot++;
        }
        if (!ready || pageCount < 2 || dot == 0) return settled;

        long direction = rtl ? -1L : 1L;
        long scroll = direction * scrollX;
        long priorOffset = direction * scrollForPage.applyAsInt(0);
        int priorDot = screenIds.applyAsLong(0) < 0 ? -1 : 0;
        int lastDesktop = priorDot;
        // Clamp before the leading native page, including the unmarked Services page.
        float position = scroll <= priorOffset ? priorDot : NONE;
        for (int page = 1; page < pageCount; page++) {
            long offset = direction * scrollForPage.applyAsInt(page);
            if (offset <= priorOffset) return settled; // Unlaid or stale offsets; no motion.
            int nextDot = screenIds.applyAsLong(page) < 0 ? -1 : ++lastDesktop;
            if (scroll > priorOffset && scroll <= offset) {
                position = segment(priorDot, nextDot, scroll - priorOffset, offset - priorOffset);
            }
            priorOffset = offset;
            priorDot = nextDot;
        }
        return scroll > priorOffset ? priorDot : position;
    }

    private static float segment(int start, int end, long fromStart, long span) {
        if (fromStart * 10 < span) return start;
        if (fromStart * 10 > 9 * span) return end;
        // The negative pages do not own a dot. Never stretch over their positions.
        return start >= 0 && end >= 0 ? start + 0.5f : NONE;
    }

    private WorkspaceMarkerTravel() {}
}
