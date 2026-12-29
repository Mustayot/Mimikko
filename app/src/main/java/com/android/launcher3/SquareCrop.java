package com.android.launcher3;

/** Immutable M304 crop shared by M213 (square) and M202 (screen aspect). */
final class SquareCrop {
    private final int width, height;
    final double x, y, span;
    // Axes relative to the frame's longer edge; span is that edge in source pixels.
    final double frameX, frameY;
    private final double angle, cos, sin, zoomFloor;

    private enum Bounds { RAW, ADJUST, SETTLE }

    SquareCrop(int width, int height) {
        this(width, height, 1, 1, width / 2.0, height / 2.0,
                Math.min(width, height), 0, 0, 0, Bounds.ADJUST);
    }

    static SquareCrop screen(int width, int height, int screenWidth, int screenHeight) {
        if (screenWidth <= 0 || screenHeight <= 0) throw new IllegalArgumentException();
        double longest = Math.max(screenWidth, screenHeight);
        return new SquareCrop(width, height, screenWidth / longest, screenHeight / longest,
                width / 2.0, height / 2.0, Math.max(width, height), 0, 0, 0, Bounds.ADJUST);
    }

    private SquareCrop(int width, int height, double frameX, double frameY,
            double focusX, double focusY, double requested,
            double angle, double anchorX, double anchorY, Bounds bounds) {
        this.width = width;
        this.height = height;
        this.frameX = frameX;
        this.frameY = frameY;
        // Durban caps at ten times the smallest frame/image axis ratio.
        // In source-span units this is the longer image edge over ten shorter frame edges.
        zoomFloor = Math.max(width, height) / (10 * Math.min(frameX, frameY));
        this.angle = angle % 360;
        cos = Math.cos(Math.toRadians(this.angle));
        sin = Math.sin(Math.toRadians(this.angle));
        // Inverse-project the four corners. Their symmetric bounds give one clamp per axis.
        double extentX = frameX * Math.abs(cos) + frameY * Math.abs(sin);
        double extentY = frameY * Math.abs(cos) + frameX * Math.abs(sin);
        double cover = Math.min(width / extentX, height / extentY);
        // The adjustment floor limits zoom controls, not release/export of a valid gesture.
        double wantedSpan = bounds == Bounds.ADJUST
                ? Math.max(zoomFloor, requested) : requested;
        span = bounds == Bounds.RAW ? wantedSpan : Math.min(cover, wantedSpan);
        double mx = span * extentX / 2, my = span * extentY / 2;
        double wantedX = focusX - span * (cos * anchorX + sin * anchorY);
        double wantedY = focusY - span * (cos * anchorY - sin * anchorX);
        x = bounds == Bounds.RAW ? wantedX : clamp(wantedX, mx, width - mx);
        y = bounds == Bounds.RAW ? wantedY : clamp(wantedY, my, height - my);
    }

    private static double clamp(double value, double low, double high) {
        return Math.max(low, Math.min(high, value));
    }

    // Points are offsets from the frame center in units of the longer frame edge.
    SquareCrop change(double fromX, double fromY, double toX, double toY, double zoom, double turn) {
        return change(fromX, fromY, toX, toY, zoom, turn, true);
    }

    private SquareCrop change(double fromX, double fromY, double toX, double toY,
            double zoom, double turn, boolean covered) {
        if (zoom <= 0 || !Double.isFinite(zoom + turn + fromX + fromY + toX + toY)) return this;
        double focusX = x + span * (cos * fromX + sin * fromY);
        double focusY = y + span * (cos * fromY - sin * fromX);
        if (covered) {
            double requested = span / zoom;
            Bounds bounds = Bounds.ADJUST;
            if (frameX != frameY) {
                // Coverage after a twist can leave a rectangle already tighter than the
                // ceiling. Do not enlarge it on a move, a turn, or a request to zoom in.
                requested = Math.max(Math.min(span, zoomFloor), requested);
                bounds = Bounds.SETTLE;
            }
            return new SquareCrop(width, height, frameX, frameY, focusX, focusY, requested,
                    angle + turn, toX, toY, bounds);
        }
        double longest = Math.max(width, height);
        // A portrait panorama may start tighter than the scale floor. A pan
        // must never change scale merely because its source was already tighter.
        double nextSpan = clamp(span / zoom, Math.min(span, zoomFloor), longest);
        SquareCrop pose = new SquareCrop(width, height, frameX, frameY, focusX, focusY,
                nextSpan, angle + turn, toX, toY, Bounds.RAW);
        return new SquareCrop(width, height, frameX, frameY,
                clamp(pose.x, -longest, width + longest), clamp(pose.y, -longest, height + longest),
                nextSpan, angle + turn, 0, 0, Bounds.RAW);
    }

    /** Never publish the transient uncovered gesture pose to an editor or bitmap export. */
    SquareCrop covered() {
        SquareCrop fit = new SquareCrop(width, height, frameX, frameY, x, y, span,
                angle, 0, 0, Bounds.SETTLE);
        if (fit.span < span) {
            // When translation alone cannot fill the frame, Durban centers
            // the image before applying the necessary scale correction.
            return new SquareCrop(width, height, frameX, frameY, width / 2.0, height / 2.0,
                    fit.span, angle, 0, 0, Bounds.SETTLE);
        }
        return x == fit.x && y == fit.y && span == fit.span ? this : fit;
    }

    SquareCrop returningTo(SquareCrop fit, float time) {
        if (time <= 0) return this;
        if (time >= 1) return fit;
        double remaining = 1 - time;
        double translation = 1 - remaining * remaining * remaining;
        double scale = scaleProgress(time);
        double scaledSpan = span == fit.span ? span : 1 / ((1 - scale) / span + scale / fit.span);
        return new SquareCrop(width, height, frameX, frameY, x + (fit.x - x) * translation,
                y + (fit.y - y) * translation, scaledSpan, angle, 0, 0, Bounds.RAW);
    }

    private static double scaleProgress(float time) {
        double remaining = 1 - time;
        return time < .5 ? 4 * time * time * time : 1 - 4 * remaining * remaining * remaining;
    }

    /** One square-crop zoom step at the tapped source pixel, before bounds settlement. */
    SquareCrop zoomTap(double u, double v, float time) {
        if (time <= 0 || !Float.isFinite(time)) return this;
        double targetFactor = Math.min(Math.pow(10, .2), span / zoomFloor);
        if (targetFactor <= 1) return this; // A rotated panorama can already be tighter than the floor.
        double scale = time < 1 ? scaleProgress(time) : 1;
        return change(u, v, u, v, 1 + (targetFactor - 1) * scale, 0, false);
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

    int outputWidth(int limit) {
        return Math.max(1, (int) Math.round(frameX * Math.min(limit, Math.round(span))));
    }

    int outputHeight(int limit) {
        return Math.max(1, (int) Math.round(frameY * Math.min(limit, Math.round(span))));
    }

    float[] outputProjection(int limit) {
        int w = outputWidth(limit), h = outputHeight(limit);
        // Cover both rounded dimensions without stretching or exposing empty edge pixels.
        return projection((float) Math.max(w / frameX, h / frameY), w / 2f, h / 2f);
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
            return move(crop, id, x, y, true);
        }

        SquareCrop move(SquareCrop crop, int id, double x, double y, boolean covered) {
            return update(crop, id, -1, x, y, 0, 0, covered);
        }

        SquareCrop move(SquareCrop crop, int a, double ax, double ay, int b, double bx, double by) {
            return move(crop, a, ax, ay, b, bx, by, true);
        }

        SquareCrop move(SquareCrop crop, int a, double ax, double ay, int b, double bx, double by,
                boolean covered) {
            double dx = a < b ? bx - ax : ax - bx;
            double dy = a < b ? by - ay : ay - by;
            return update(crop, Math.min(a, b), Math.max(a, b), (ax + bx) / 2, (ay + by) / 2,
                    Math.hypot(dx, dy), Math.toDegrees(Math.atan2(dy, dx)), covered);
        }

        private SquareCrop update(SquareCrop crop, int a, int b, double x, double y,
                double length, double turn, boolean covered) {
            if (a == first && b == second) {
                boolean twist = distance > 0 && length > 0;
                crop = crop.change(focusX, focusY, x, y, twist ? length / distance : 1,
                        twist ? turn - angle : 0, covered);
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
