package org.mimikko.launcher;

/** The L3 pager keeps the welcome view alive while Agreement is its immediate neighbor. */
final class GuideWelcome {
    static final int TOP_PX = 130;
    static final int LOGO_DP = 150;
    static final int NEXT_BOTTOM_DP = 60;
    static final int LIFT_MS = 1200;
    static final int FADE_MS = 700;
    private static final int REVEAL_MS = GuidePresenter.LOGO_MS + LIFT_MS + FADE_MS;

    private long createdAt = -1;

    void onPage(GuidePresenter.Page page, long now) {
        if (page != GuidePresenter.Page.WELCOME && page != GuidePresenter.Page.AGREEMENT) {
            createdAt = -1;
        } else if (createdAt == -1) {
            createdAt = now;
        }
    }

    // A positive offset is time to wait; a negative offset seeks an already running stage.
    long untilLift(long now) { return GuidePresenter.LOGO_MS - (now - createdAt); }
    long untilVersion(long now) { return untilLift(now) + LIFT_MS; }

    // qk is one-shot. Rebuilding the view must not restart it at frame zero.
    int frame(long now) {
        long elapsed = GuidePresenter.LOGO_MS - untilLift(now);
        return (int) (Math.max(0L, Math.min(elapsed, GuidePresenter.LOGO_MS - 1)) / GuidePresenter.LOGO_FRAME_MS);
    }

    long untilNextFrame(long now) {
        int current = frame(now);
        long end = (current + 1L) * GuidePresenter.LOGO_FRAME_MS;
        if (end >= GuidePresenter.LOGO_MS) return 0;
        return end - (GuidePresenter.LOGO_MS - untilLift(now));
    }

    long untilNext(long now) { return REVEAL_MS - (now - createdAt); }
}
