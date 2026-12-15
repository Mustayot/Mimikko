#!/usr/bin/env python3
"""Exercise native PagedView layout, clamp and selection with synthetic pages."""
from pathlib import Path
import subprocess
import sys
import tempfile


METHODS = (
    "protected void onLayout(boolean changed, int left, int top, int right, int bottom)",
    "void updateFreescrollBounds()",
    "private void setEnableFreeScroll(boolean freeScroll)",
    "protected void updateCurrentPageScroll()",
    "private int validateNewPage(int newPage)",
    "public void setCurrentPage(int currentPage)",
    "public int getNextPage()",
    "public int getScrollForPage(int index)",
    "protected int computeMaxScrollX()",
    "public void scrollTo(int x, int y)",
    "public void onChildViewAdded(View parent, View child)",
    "public void onChildViewRemoved(View parent, View child)",
)


def method(source, signature):
    start = source.index("    " + signature + " {\n")
    return source[start:source.index("\n    }", start) + len("\n    }")]


JAVA = r"""
import java.util.ArrayList;

final class OverviewFreeScrollProbe extends ViewGroup {
    static final class LayoutParams {
        boolean isFullScreenPage;
    }
    static final class View {
        static final int GONE = 8;
        final LayoutParams params = new LayoutParams();
        int width = 100;
        int getVisibility() { return 0; }
        Object getLayoutParams() { return params; }
        int getMeasuredWidth() { return width; }
        int getMeasuredHeight() { return 100; }
        void layout(int left, int top, int right, int bottom) { }
    }
    static final class LayoutTransition {
        interface TransitionListener {
            void startTransition(LayoutTransition t, ViewGroup group, View view, int type);
            void endTransition(LayoutTransition t, ViewGroup group, View view, int type);
        }
        boolean isRunning() { return false; }
        void addTransitionListener(TransitionListener listener) { }
        void removeTransitionListener(TransitionListener listener) { }
    }
    static final class Rect {
        int left, right, top, bottom;
        void offset(int dx, int dy) { }
    }
    static final class Utilities {
        static int boundToRange(int value, int min, int max) {
            return Math.max(min, Math.min(max, value));
        }
    }
    static final class Log {
        static void d(String tag, String msg) { }
    }
    static final class Indicator {
        void addMarker() { }
    }
    static final class Scroller {
        boolean finished = true;
        boolean isFinished() { return finished; }
        void setFinalX(int x) { }
    }

    static final int INVALID_PAGE = -1;
    static final boolean DEBUG = false;
    static final String TAG = "PagedView";
    final boolean mIsRtl;
    final ArrayList<View> children = new ArrayList<>();
    final Rect mViewport = new Rect(), mInsets = new Rect();
    final Scroller mScroller = new Scroller();
    final int[] mTempVisiblePagesRange = new int[2];
    final Indicator mPageIndicator = null;
    int mFreeScrollMinScrollX = -1, mFreeScrollMaxScrollX = -1;
    int mCurrentPage = 1, mNextPage = INVALID_PAGE, mChildCountOnLastLayout, mPageSpacing;
    int mUnboundedScrollX, mMaxScrollX, mOverScrollX, dragUpdates;
    float mParentDownMotionX, mParentDownMotionY, mLastMotionX, mLastMotionY;
    int viewport = 100;
    int[] mPageScrolls;
    boolean mFreeScroll, mFirstLayout = true, mAllowOverScroll, mWasInOverscroll, reordering;

    OverviewFreeScrollProbe(boolean rtl) { mIsRtl = rtl; }
    int getChildCount() { return children.size(); }
    int getPageCount() { return getChildCount(); }
    int getCurrentPage() { return mCurrentPage; }
    View getPageAt(int index) { return children.get(index); }
    View getChildAt(int index) { return children.get(index); }
    int getViewportOffsetX() { return 0; }
    int getViewportOffsetY() { return 0; }
    int getViewportWidth() { return viewport; }
    int getViewportHeight() { return viewport; }
    int getPaddingLeft() { return 0; }
    int getPaddingRight() { return 0; }
    int getPaddingTop() { return 0; }
    int getPaddingBottom() { return 0; }
    int getChildGap() { return 0; }
    LayoutTransition getLayoutTransition() { return null; }
    boolean isReordering(boolean testTouchState) { return reordering; }
    void updateDragViewTranslationDuringDrag() { dragUpdates++; }
    void updateMaxScrollX() { mMaxScrollX = computeMaxScrollX(); }
    float[] mapPointFromParentToView(ViewGroup view, float x, float y) { return new float[]{x, y}; }
    void overScroll(int x) { }
    void getFreeScrollPageRange(int[] range) {
        // Workspace's pre-existing custom left page is not included in Overview.
        range[0] = Math.min(1, Math.max(0, getChildCount() - 1));
        range[1] = Math.max(0, getChildCount() - 1);
    }
    void snapToPage(int page) { setCurrentPage(page); } // synchronous model of the native snap
    void setEnableOverscroll(boolean enable) { mAllowOverScroll = enable; }
    void abortScrollerAnimation(boolean reset) { forceFinishScroller(reset); }
    void forceFinishScroller(boolean reset) {
        mScroller.finished = true;
        if (reset) mNextPage = INVALID_PAGE;
    }
    void notifyPageSwitchListener(int prev) { }
    void invalidate() { }

    $METHODS

    View insert(int index) {
        View child = new View();
        children.add(index, child);
        onChildViewAdded(null, child);
        return child;
    }
    void remove(View child) {
        children.remove(child);
        onChildViewRemoved(null, child);
    }
    void layout() { onLayout(true, 0, 0, 100, 100); }
    void assertX(String step, int wanted) {
        if (visibleX != wanted) {
            throw new AssertionError((mIsRtl ? "RTL " : "LTR ") + step
                    + ": scrollX=" + visibleX + ", expected " + wanted);
        }
    }
    void assertPage(int index, View page) {
        if (getNextPage() != index || getPageAt(index) != page) {
            throw new AssertionError("Expected selected page " + index);
        }
    }
    void bounds(String step, int min, int max) {
        scrollTo(-150, 0);
        assertX(step + " minimum", min);
        scrollTo(700, 0);
        assertX(step + " maximum", max);
    }
    static void run(boolean rtl) {
        var p = new OverviewFreeScrollProbe(rtl);
        p.insert(0); // unavailable in free scroll
        p.insert(1); // ordinary Home
        p.insert(2); // last page before Overview adds the action
        p.layout();
        p.setEnableFreeScroll(true);

        View action = p.insert(3);
        p.bounds("old coordinates before layout", rtl ? 0 : 100, 100);
        p.layout();
        p.bounds("rebuilt first Add range", rtl ? 0 : 100, rtl ? 200 : 300);
        p.setCurrentPage(3);
        p.assertPage(3, action);
        p.assertX("browse first Add", rtl ? 0 : 300);

        View first = p.insert(3);
        p.setCurrentPage(3);
        p.layout();
        p.assertPage(3, first);
        p.assertX("select first ordinary page", rtl ? 100 : 300);

        p.setCurrentPage(4);
        p.assertPage(4, action);
        p.assertX("browse second Add", rtl ? 0 : 400);
        View second = p.insert(4);
        p.setCurrentPage(4);
        p.layout();
        p.assertPage(4, second);
        p.assertX("select second ordinary page", rtl ? 100 : 400);

        // A count-neutral rebind/measure changes offsets without a hierarchy-driven correction.
        for (View page : p.children) page.width = 120;
        p.viewport = 0;
        p.onLayout(true, 0, 0, 0, 0);
        p.bounds("invalid layout must not republish bounds", rtl ? 0 : 100, rtl ? 400 : 500);
        p.viewport = 100;
        p.layout();
        p.bounds("rebuilt count-neutral range", rtl ? 0 : 120, rtl ? 480 : 600);

        p.remove(action);
        p.setEnableFreeScroll(false);
        p.layout();
        p.assertPage(4, second);
        p.assertX("return to the selected ordinary page", rtl ? 0 : 480);
        p.setCurrentPage(0);
        p.assertX("normal selection may reach custom page", rtl ? 480 : 0);

        // Native reordering disables free-scroll; a relayout must not refresh its bounds,
        // retarget the settled page, or terminate its motion.
        p.reordering = true;
        p.mScroller.finished = false;
        p.mNextPage = 2;
        int min = p.mFreeScrollMinScrollX, max = p.mFreeScrollMaxScrollX;
        int dragUpdates = p.dragUpdates;
        p.children.get(0).width = 150;
        p.children.get(4).width = 150;
        p.layout();
        if (p.mFreeScrollMinScrollX != min || p.mFreeScrollMaxScrollX != max
                || p.mScroller.finished || p.mNextPage != 2 || p.dragUpdates != dragUpdates + 1) {
            throw new AssertionError("Normal drag/reorder layout altered paging state");
        }
        System.out.println((rtl ? "RTL" : "LTR")
                + ": before-layout clamp, first/second Add, rebind, return and drag");
    }

    public static void main(String[] args) {
        run(args[0].equals("RTL"));
    }
}

class ViewGroup {
    int visibleX;
    public void scrollTo(int x, int y) { visibleX = x; }
}
"""


def main(source):
    java_source = JAVA.replace("$METHODS", "\n\n".join(
        method(source, signature) for signature in METHODS
    ))
    with tempfile.TemporaryDirectory(prefix="mimikko-overview-scroll-") as directory:
        path = Path(directory, "OverviewFreeScrollProbe.java")
        path.write_text(java_source)
        results = [subprocess.run(["java", str(path), direction], check=False)
                   for direction in ("LTR", "RTL")]
    return any(result.returncode for result in results)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-overview-freescroll-probe.py path/to/generated/PagedView.java")
    raise SystemExit(main(Path(sys.argv[1]).read_text()))
