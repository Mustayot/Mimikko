#!/usr/bin/env python3
"""Exercise the production page-reorder entry method without Android touch or data."""
from pathlib import Path
import subprocess
import sys
import tempfile


def main(source):
    text = Path(source).read_text()
    start = text.index("    public boolean startReordering(View v) {")
    end = text.index("\n    }", start) + len("\n    }")
    with tempfile.TemporaryDirectory(prefix="mimikko-overview-reorder-") as folder:
        java = Path(folder, "OverviewReorderProbe.java")
        java.write_text(TEMPLATE.replace("$START", text[start:end]))
        subprocess.run(["java", str(java)], check=True)


TEMPLATE = """
final class OverviewReorderProbe {
    static final class View {
        final int i;
        View(int i) { this.i = i; }
        View animate() { return this; }
        View scaleX(float x) { return this; }
        View scaleY(float y) { return this; }
        View setDuration(int duration) { return this; }
        void start() { }
        int getLeft() { return 30; }
    }

    static final int TOUCH_STATE_REST = 0;
    int mTouchState, mDragViewBaselineLeft, mSidePageHoverIndex = 4, canceled, starts;
    boolean mReorderingStarted;
    final int[] mTempVisiblePagesRange = new int[2];
    final Runnable mSidePageHoverRunnable = () -> { };
    View mDragView;
    int indexOfChild(View child) { return child.i; }
    int getPageCount() { return 5; }
    void getReorderingPageRange(int[] range) { range[0] = 2; range[1] = 3; }
    View getChildAt(int index) { return new View(index); }
    void removeCallbacks(Runnable work) { canceled++; }
    void snapToPage(int page) { }
    int getPageNearestToCenterOfScreen() { return 2; }
    void disableFreeScroll() { }
    void onStartReordering() { starts++; }

$START

    private static void check(boolean good, String why) {
        if (!good) throw new AssertionError(why);
    }

    public static void main(String[] args) {
        var view = new OverviewReorderProbe();
        for (int bad : new int[]{-1, 0, 1, 4}) {
            check(!view.startReordering(new View(bad)), "reject out-of-range page");
            check(!view.mReorderingStarted && view.mDragView == null && view.starts == 0,
                  "no teardown flag or view when start is rejected");
        }
        view.mTouchState = 2;
        check(!view.startReordering(new View(2)) && !view.mReorderingStarted, "busy gesture");
        view.mTouchState = TOUCH_STATE_REST;
        check(view.startReordering(new View(2)), "ordinary page can reorder");
        check(view.mReorderingStarted && view.mDragView.i == 2 && view.starts == 1,
              "acquire the exact accepted page");
        check(view.canceled == 1 && view.mSidePageHoverIndex == -1, "drop stale hover state");
        System.out.println("OverviewReorderProbe: accepted and rejected native starts passed");
    }
}
"""


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-overview-reorder-probe.py path/to/patched/PagedView.java")
    main(sys.argv[1])
