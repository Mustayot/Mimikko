package org.mimikko.launcher;

/** The donor pager retains the current page and one neighbor on either side. No saved profile. */
final class GuideViewport {
    static final class Visit {
        final int page, outer, reader;

        private Visit(int page, int outer, int reader) {
            this.page = page;
            this.outer = outer;
            this.reader = reader;
        }
    }

    private final int[] outer = new int[GuidePresenter.Page.values().length];
    private final int[] reader = new int[outer.length];
    private Visit current;

    Visit enter(GuidePresenter.Page page, int outgoingOuter, int outgoingReader) {
        int target = page.ordinal();
        if (current != null) {
            if (Math.abs(current.page - target) > 1) {
                clear();
            } else {
                outer[current.page] = Math.max(0, outgoingOuter);
                reader[current.page] = Math.max(0, outgoingReader);
            }
        }
        for (int i = 0; i < outer.length; i++) {
            if (Math.abs(i - target) > 1) {
                outer[i] = 0;
                reader[i] = 0;
            }
        }
        current = new Visit(target, outer[target], reader[target]);
        return current;
    }

    boolean owns(Visit visit) { return visit != null && current == visit; }

    void clear() {
        current = null;
        java.util.Arrays.fill(outer, 0);
        java.util.Arrays.fill(reader, 0);
    }
}
