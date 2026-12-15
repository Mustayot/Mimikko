package org.mimikko.launcher;

/** L3 hv slot geometry and navigation art choice, independent of Android drawing. */
final class GuideNavArtwork {
    enum Label { BACK, NEXT, CONFIRM_BACK, CONFIRM_NEXT }

    private GuideNavArtwork() {}

    static Label label(GuidePresenter.Page page, boolean back) {
        switch (page) {
            case WELCOME: return back ? null : Label.NEXT;
            case AGREEMENT: return null; // No original Agreement action wording is implied.
            case CAREER:
            case BIRTHDAY:
            case NAME:
            case DEFAULT:
                return back ? Label.BACK : Label.NEXT;
            case CONFIRM: return back ? Label.CONFIRM_BACK : Label.CONFIRM_NEXT;
            default: return null;
        }
    }

    static final float WIDTH = 80;
    static final float ARROW = 20;
    static final float LABEL_WIDTH = 50;
    static final float LABEL_HEIGHT = 17;

    static float labelLeft(boolean back) { return back ? WIDTH - LABEL_WIDTH : 0; }
    static float arrowLeft(boolean back) { return back ? 0 : WIDTH - ARROW; }
}
