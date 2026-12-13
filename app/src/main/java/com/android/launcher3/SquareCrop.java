package com.android.launcher3;

/** M213 → M304. Immutable crop center and edge length in source pixels, independent of the view. */
final class SquareCrop {
    private final int width, height;
    final double x, y, span;
    private final double angle, cos, sin;

    SquareCrop(int width, int height) {
        this(width, height, width / 2.0, height / 2.0, Math.min(width, height), 0, 0, 0);
    }

    private SquareCrop(int width, int height, double focusX, double focusY, double requested,
            double angle, double anchorX, double anchorY) {
        this.width = width;
        this.height = height;
        this.angle = angle % 360;
        cos = Math.cos(Math.toRadians(this.angle));
        sin = Math.sin(Math.toRadians(this.angle));
        // Inverse-project the four corners. Their symmetric bounds give one clamp per axis.
        double extent = Math.abs(cos) + Math.abs(sin);
        double cover = Math.min(width, height) / extent;
        // For extreme aspect ratios the nominal 10x ceiling cannot cover the fixed frame.
        span = Math.min(cover, Math.max(Math.max(width, height) / 10.0, requested));
        double margin = span * extent / 2;
        x = clamp(focusX - span * (cos * anchorX + sin * anchorY), margin, width - margin);
        y = clamp(focusY - span * (cos * anchorY - sin * anchorX), margin, height - margin);
    }

    private static double clamp(double value, double low, double high) {
        return Math.max(low, Math.min(high, value));
    }

    // Points are offsets from the frame center in units of one frame edge.
    SquareCrop change(double fromX, double fromY, double toX, double toY, double zoom, double turn) {
        if (zoom <= 0 || !Double.isFinite(zoom + turn + fromX + fromY + toX + toY)) return this;
        double focusX = x + span * (cos * fromX + sin * fromY);
        double focusY = y + span * (cos * fromY - sin * fromX);
        return new SquareCrop(width, height, focusX, focusY, span / zoom,
                angle + turn, toX, toY);
    }

    SquareCrop turn(int degrees) { return change(0, 0, 0, 0, 1, degrees); }

    SquareCrop doubleTap(double u, double v) {
        return change(u, v, u, v, Math.pow(10, .2), 0);
    }

    SquareCrop zoom(int direction) {
        // One tenth of the scale range, not a fixed percentage of the current zoom.
        return change(0, 0, 0, 0, 1 + direction * .9 * span / Math.max(width, height), 0);
    }

    int outputSize() {
        return Math.max(1, Math.min(200, (int) Math.round(span)));
    }

    // Android Matrix row-major order. Both preview and output use this same projection.
    float[] projection(float side, float cx, float cy) {
        double a = cos * side / span, b = sin * side / span;
        return new float[]{(float) a, (float) -b, (float) (cx - a * x + b * y),
                (float) b, (float) a, (float) (cy - b * x - a * y), 0, 0, 1};
    }

    // Pointer indices are local to an event. Use the same directed pair across reordering.
    static final class Drag {
        private int first = -1, second = -1;
        private double focusX, focusY, distance, angle;

        void reset() {
            first = second = -1;
        }

        SquareCrop move(SquareCrop crop, int id, double x, double y) {
            return update(crop, id, -1, x, y, 0, 0);
        }

        SquareCrop move(SquareCrop crop, int a, double ax, double ay, int b, double bx, double by) {
            double dx = a < b ? bx - ax : ax - bx;
            double dy = a < b ? by - ay : ay - by;
            return update(crop, Math.min(a, b), Math.max(a, b), (ax + bx) / 2, (ay + by) / 2,
                    Math.hypot(dx, dy), Math.toDegrees(Math.atan2(dy, dx)));
        }

        private SquareCrop update(SquareCrop crop, int a, int b, double x, double y,
                double length, double turn) {
            if (a == first && b == second) {
                boolean twist = distance > 0 && length > 0;
                crop = crop.change(focusX, focusY, x, y, twist ? length / distance : 1,
                        twist ? turn - angle : 0);
            }
            first = a;
            second = b;
            focusX = x;
            focusY = y;
            distance = length;
            angle = turn;
            return crop;
        }
    }
}
