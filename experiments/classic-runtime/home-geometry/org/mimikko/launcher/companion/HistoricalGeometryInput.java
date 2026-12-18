package org.mimikko.launcher.companion;

/** One admitted workspace pointer, local to one presented private texture. UI writer, GL reader. */
final class HistoricalGeometryInput {
    static final class Point {
        final float x, y;

        private Point(float x, float androidY) {
            this.x = x;
            // Same pre-transform convention as ClassicGesture.gazeY (L3 TouchManager).
            this.y = -androidY;
        }
    }

    private volatile Point point;
    private long downTime;
    private int finger;
    private boolean tracking;

    Point point() { return point; }

    void down(long time, int id, float x, float y, int width, int height) {
        cancel();
        if (!(x >= 0 && x < width && y >= 0 && y < height)) return;
        downTime = time;
        finger = id;
        tracking = true;
        point = new Point(x, y);
    }

    void move(long time, int id, float x, float y) {
        if (!owns(time, id)) return;
        if (!Float.isFinite(x) || !Float.isFinite(y)) cancel();
        else point = new Point(x, y);
    }

    void up(long time, int id) {
        if (owns(time, id)) cancel();
    }

    void cancel() {
        tracking = false;
        point = null;
    }

    private boolean owns(long time, int id) {
        return tracking && time == downTime && id == finger;
    }
}
