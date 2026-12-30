package com.android.launcher3;

import java.util.Objects;

/** Exact ordinary-page widget drop. It never chooses another rectangle or creates a screen. */
public final class WidgetPinDestination {
    public final long screen;
    public final int cellX, cellY, columns, rows, spanX, spanY;

    public WidgetPinDestination(long screen, int cellX, int cellY, int columns, int rows,
            int spanX, int spanY) {
        if (screen <= 0 || !fits(cellX, cellY, columns, rows, spanX, spanY)) {
            throw new IllegalArgumentException();
        }
        this.screen = screen;
        this.cellX = cellX;
        this.cellY = cellY;
        this.columns = columns;
        this.rows = rows;
        this.spanX = spanX;
        this.spanY = spanY;
    }

    private static boolean fits(int x, int y, int cols, int rows, int sx, int sy) {
        return x >= 0 && y >= 0 && cols > 0 && rows > 0 && sx > 0 && sy > 0
                && sx <= cols && sy <= rows && x <= cols - sx && y <= rows - sy;
    }

    /**
     * Project the native drag visual center to the nearest full rectangle in the laid-out
     * grid. Reject a point or rectangle outside either the physical grid or the viewport;
     * in particular do not clamp a clipped drop into an edge cell.
     */
    public static WidgetPinDestination fromCenter(long screen, float centerX, float centerY,
            int left, int top, int right, int bottom, int pageWidth, int pageHeight,
            int cellWidth, int cellHeight, int columns, int rows,
            boolean inverted, int spanX, int spanY) {
        if (screen <= 0 || cellWidth <= 0 || cellHeight <= 0
                || !fits(0, 0, columns, rows, spanX, spanY)) return null;
        double x = centerX - (double) left;
        double y = centerY - (double) top;
        // The positive tests also reject non-finite visual centers.
        if (!(x >= 0 && y >= 0 && x < (long) columns * cellWidth
                && y < (long) rows * cellHeight && centerX >= 0 && centerY >= 0
                && centerX < Math.min(right, pageWidth) && centerY < Math.min(bottom, pageHeight))) {
            return null;
        }
        long physicalX = Math.round(x / cellWidth - spanX / 2.0);
        long physicalY = Math.round(y / cellHeight - spanY / 2.0);
        if (physicalX < 0 || physicalY < 0 || physicalX > columns - spanX
                || physicalY > rows - spanY) return null;
        long rectLeft = left + physicalX * cellWidth;
        long rectTop = top + physicalY * cellHeight;
        long rectRight = rectLeft + (long) spanX * cellWidth;
        long rectBottom = rectTop + (long) spanY * cellHeight;
        if (rectLeft < 0 || rectTop < 0 || rectRight > Math.min(right, pageWidth)
                || rectBottom > Math.min(bottom, pageHeight)) return null;
        int logicalX = inverted ? columns - (int) physicalX - spanX : (int) physicalX;
        return new WidgetPinDestination(screen, logicalX, (int) physicalY,
                columns, rows, spanX, spanY);
    }

    @Override public boolean equals(Object other) {
        if (!(other instanceof WidgetPinDestination)) return false;
        WidgetPinDestination d = (WidgetPinDestination) other;
        return screen == d.screen && cellX == d.cellX && cellY == d.cellY
                && columns == d.columns && rows == d.rows && spanX == d.spanX && spanY == d.spanY;
    }

    @Override public int hashCode() {
        return Objects.hash(screen, cellX, cellY, columns, rows, spanX, spanY);
    }
}
