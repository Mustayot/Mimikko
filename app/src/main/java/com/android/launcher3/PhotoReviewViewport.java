package com.android.launcher3;

/** M301: fit first; only horizontal motion beyond the photo edge belongs to the pager. */
final class PhotoReviewViewport {
    private final int width, height, imageWidth, imageHeight;
    private final float fit, minimum;
    private float zoom = 1, left, top, overflow, vertical;
    private boolean dragging;

    PhotoReviewViewport(int width, int height, int imageWidth, int imageHeight) {
        this(width, height, imageWidth, imageHeight, 1f);
    }

    PhotoReviewViewport(int width, int height, int imageWidth, int imageHeight, float minimum) {
        this.minimum = minimum;
        this.width = width;
        this.height = height;
        this.imageWidth = imageWidth;
        this.imageHeight = imageHeight;
        fit = Math.min((float) width / imageWidth, (float) height / imageHeight);
        clamp();
    }

    float zoom() { return zoom; }
    float scale() { return fit * zoom; }
    float left() { return left; }
    float top() { return top; }
    float nextZoom() { return zoom < 1.75f ? 1.75f : zoom < 3 ? 3 : minimum; }

    void zoom(float target, float x, float y) {
        zoomTo(target, x, y, minimum);
    }

    void pinch(float factor, float x, float y) {
        if (!Float.isFinite(factor) || factor <= 0 || (zoom <= minimum && factor <= 1)) return;
        // L3 tests the scale before multiplying. A closing pinch can cross fit once,
        // but cannot keep shrinking below it. Keep even an extreme sample drawable.
        float minimumVisible = Math.min(minimum, 1f / (fit * Math.max(imageWidth, imageHeight)));
        zoomTo(zoom * factor, x, y, minimumVisible);
    }

    boolean belowFit() { return zoom < minimum; }
    float fitZoom() { return minimum; }

    void rebound(float target) {
        // Below-fit geometry is centered on both axes. Keep that center while settling.
        zoomTo(target, width * .5f, height * .5f, zoom);
    }

    private void zoomTo(float target, float x, float y, float lower) {
        cancel();
        if (!Float.isFinite(target) || !Float.isFinite(x) || !Float.isFinite(y)) return;
        float next = Math.min(3, Math.max(lower, target));
        left = x + (left - x) * (next / zoom);
        top = y + (top - y) * (next / zoom);
        zoom = next;
        clamp();
    }

    void begin() {
        dragging = true;
        vertical = overflow = 0;
    }

    void drag(float dx, float dy) {
        if (!dragging) return;
        vertical += dy;
        float desired = left + dx;
        left = desired;
        top += dy;
        clamp();
        // A reversal first reclaims the page for the current photo.
        if (dx * overflow < 0) overflow = 0;
        overflow += desired - left;
    }

    void cancel() { dragging = false; }

    int release(float threshold) {
        if (!dragging) return 0;
        cancel();
        if (Math.abs(overflow) < threshold || Math.abs(overflow) <= Math.abs(vertical)) return 0;
        return overflow < 0 ? 1 : -1;
    }

    boolean atHorizontalEdge(float dx) {
        float space = width - imageWidth * scale();
        return space >= 0 || (dx >= 1 && left >= 0) || (dx <= -1 && left <= space);
    }

    int horizontalRange() { return Math.max(0, Math.round(imageWidth * scale() - width)); }
    int verticalRange() { return Math.max(0, Math.round(imageHeight * scale() - height)); }

    // Scroller uses positive content coordinates. A fitting axis stays centered.
    void setPan(int x, int y) {
        left = -x;
        top = -y;
        clamp();
    }

    private void clamp() {
        left = bound(left, width - imageWidth * scale());
        top = bound(top, height - imageHeight * scale());
    }

    private static float bound(float offset, float space) {
        return space >= 0 ? space / 2 : Math.max(space, Math.min(offset, 0));
    }
}
