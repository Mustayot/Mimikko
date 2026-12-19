package org.mimikko.launcher;

/** Sampled pager coordinate and exact frame ownership for a swipe-less guide. */
final class GuidePageTravel {
    static final class Trip {
        private final float start;
        private final int target;

        private Trip(float start, int target) {
            this.start = start;
            this.target = target;
        }

        boolean moves() { return start != target; }

        boolean traverses(int page) {
            return page >= Math.min(start, target) - .5f && page <= Math.max(start, target) + .5f;
        }
    }

    private float position;
    private Trip owner;

    Trip retarget(int page) {
        owner = new Trip(position, page);
        return owner;
    }

    boolean move(Trip trip, float fraction) {
        if (owner != trip || !Float.isFinite(fraction)) return false;
        float progress = Math.max(0f, Math.min(1f, fraction));
        position = trip.start + progress * (trip.target - trip.start);
        return true;
    }

    float offset(int page) { return page - position; }

    void reset(int page) {
        position = page;
        stop();
    }

    void stop() { owner = null; }
}
