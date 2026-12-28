#!/usr/bin/env python3
"""Exercise production Overview entry/interrupt methods with a synthetic view queue."""
from pathlib import Path
import subprocess
import sys
import tempfile


def method(text, signature, *, optional=False):
    token = "    " + signature + " {\n"
    start = text.find(token)
    if start < 0 and optional:
        return ""
    if start < 0:
        raise AssertionError("Missing method: " + signature)
    end = text.index("\n    }", start) + len("\n    }")
    return text[start:end]


def main(folder):
    launcher = Path(folder, "Launcher.java").read_text()
    paged_view = Path(folder, "PagedView.java").read_text()
    hover = paged_view.split("mSidePageHoverRunnable = new Runnable() {", 1)[1]
    hover = hover.split("public void run() {", 1)[1]
    hover_entry = hover.split("// Setup the scroll", 1)[0]
    java_source = TEMPLATE
    for key, value in {
        "$START": method(paged_view, "public boolean startReordering(View v)"),
        "$CANCEL_HOVER": method(paged_view, "void cancelPendingReorderingHover()", optional=True),
        "$HOVER_ENTRY": hover_entry,
        "$FOCUS_CHANGED": method(launcher, "public void onWindowFocusChanged(boolean hasFocus)"),
        "$BEGIN_DROP": method(launcher, "void beginOverviewPageDrop()"),
        "$CANCEL_DROP": method(launcher, "void cancelOverviewPageDrop()"),
        "$INTERRUPT_DROP": method(launcher, "private void interruptOverviewPageDrop()", optional=True),
    }.items():
        java_source = java_source.replace(key, value)
    with tempfile.TemporaryDirectory(prefix="mimikko-overview-reorder-") as folder:
        java = Path(folder, "OverviewReorderProbe.java")
        java.write_text(java_source)
        subprocess.run(["java", str(java)], check=True)

    pause = method(launcher, "protected void onPause()")
    home = method(launcher, "protected void onNewIntent(Intent intent)")
    rebind = method(launcher, "public void startBinding()")
    assert pause.index("interruptOverviewPageDrop();") < pause.index("super.onPause();")
    assert home.index("if (isActionMain) {") < home.index("interruptOverviewPageDrop();")
    assert home.index("interruptOverviewPageDrop();") < home.index("mWorkspace.exitWidgetResizeMode();")
    assert rebind.index("interruptOverviewPageDrop();") < rebind.index("mWorkspace.removeAllWorkspaceScreens();")
    print("OverviewReorderProbe: pause/Home/model rebind invalidate before native teardown")


TEMPLATE = """
final class OverviewReorderProbe extends FocusOwner {
    static class View {
        final int i;
        View(int i) { this.i = i; }
        View animate() { return this; }
        View scaleX(float x) { return this; }
        View scaleY(float y) { return this; }
        View setDuration(int duration) { return this; }
        void start() { }
        int getLeft() { return 30; }
    }

    static final class CellLayout extends View { CellLayout(int i) { super(i); } }
    static final class DragLayer { }

    static final class Drop {
        boolean active;
        void begin() { active = true; }
        void cancel() { active = false; }
    }

    static final class Header {
        boolean shown;
        void showTarget(boolean visible) { shown = visible; }
        void captureDropPage(DragLayer layer, CellLayout page) { shown = true; }
    }

    static final class Menu {
        Menu touch = this;
        Menu drawerBatchAdd() { return this; }
        void cancel() { }
        void dismiss() { }
    }

    static final int TOUCH_STATE_REST = 0;
    int mTouchState, mDragViewBaselineLeft, mSidePageHoverIndex = -1, moves, starts;
    boolean mReorderingStarted, mHasFocus;
    Runnable mSidePageHoverRunnable, mPendingOverviewDrop;
    final java.util.Set<Runnable> queue = new java.util.HashSet<>();
    final int[] mTempVisiblePagesRange = new int[2];
    final Drop mOverviewPageDrop = new Drop();
    final DragLayer mDragLayer = new DragLayer();
    final boolean mHomeResumed = true;
    boolean canUseOverview() { return true; }
    boolean isReordering(boolean touch) { return mReorderingStarted; }
    final Header mOverviewHeader = new Header();
    final OverviewReorderProbe mWorkspace = this, mLauncherCallbacks = null;
    final Menu mWorkspaceMenu = new Menu();
    View mDragView;
    int indexOfChild(View child) { return child.i; }
    int getPageCount() { return 5; }
    int lastOrdinaryPage = 3;
    void getReorderingPageRange(int[] range, View source) {
        range[0] = 2;
        range[1] = lastOrdinaryPage;
    }
    View getChildAt(int index) { return new CellLayout(index); }
    void removeCallbacks(Runnable work) { queue.remove(work); }
    void snapToPage(int page) { }
    int getPageNearestToCenterOfScreen() { return 2; }
    void disableFreeScroll() { }
    void onStartReordering() { starts++; beginOverviewPageDrop(); }
    void cancelNotesDrawerTouch() { }
    void cancelCompanionWorkspaceTouch() { }
    Runnable hover() {
        final int pageUnderPointIndex = 3;
        mSidePageHoverIndex = 3;
        mSidePageHoverRunnable = new Runnable() {
            public void run() {
$HOVER_ENTRY
                moves++;
                mSidePageHoverIndex = -1;
            }
        };
        queue.add(mSidePageHoverRunnable);
        return mSidePageHoverRunnable;
    }

$START
$CANCEL_HOVER
$FOCUS_CHANGED
$BEGIN_DROP
$CANCEL_DROP
$INTERRUPT_DROP

    private static void check(boolean good, String why) {
        if (!good) throw new AssertionError(why);
    }

    public static void main(String[] args) {
        var view = new OverviewReorderProbe();
        Runnable stale = view.hover();
        for (int bad : new int[]{-1, 0, 1, 4}) {
            check(!view.startReordering(new View(bad)), "reject out-of-range page");
            check(!view.mReorderingStarted && view.mDragView == null && view.starts == 0,
                  "no teardown flag or view when start is rejected");
        }
        view.mTouchState = 2;
        check(!view.startReordering(new View(2)) && !view.mReorderingStarted, "busy gesture");
        check(view.queue.contains(stale), "rejected starts do not change the active queue");
        view.mTouchState = TOUCH_STATE_REST;
        view.onWindowFocusChanged(true);
        check(view.startReordering(new View(2)), "ordinary page can reorder");
        check(view.mReorderingStarted && view.mDragView.i == 2 && view.starts == 1,
              "acquire the exact accepted page");
        check(!view.queue.contains(stale) && view.mSidePageHoverIndex == -1, "drop stale hover");
        check(view.mOverviewHeader.shown && view.mOverviewPageDrop.active,
              "accepted start activates the intended delete target");
        Runnable normal = view.hover();
        view.onWindowFocusChanged(true);
        check(view.queue.remove(normal), "focus gain must not clear live native hover");
        normal.run();
        check(view.moves == 1, "uninterrupted side hover still reorders");
        Runnable retiredTarget = view.hover();
        view.lastOrdinaryPage = 2;
        check(view.queue.remove(retiredTarget), "test lost its queued hover");
        retiredTarget.run();
        check(view.moves == 1 && view.mSidePageHoverIndex == -1,
              "queued hover moved past a changed role boundary");
        view.lastOrdinaryPage = 3;
        Runnable interrupted = view.hover();
        view.mPendingOverviewDrop = () -> {};
        view.queue.add(view.mPendingOverviewDrop);
        view.onWindowFocusChanged(false);
        check(view.queue.isEmpty() && view.mSidePageHoverIndex == -1,
              "focus loss must revoke queued native hover and posted delete");
        check(!view.mOverviewHeader.shown && !view.mOverviewPageDrop.active,
              "focus loss must also revoke the visible delete target");
        check(view.mReorderingStarted && view.mDragView.i == 2,
              "canceling pending work alone must not end native reorder");
        interrupted.run();
        check(view.moves == 1, "a late canceled hover must not reorder any view");
        System.out.println("OverviewReorderProbe: rejected/accepted starts, focus loss, live/late hover passed");
    }
}
class FocusOwner {
    public void onWindowFocusChanged(boolean focused) { }
}
"""


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-overview-reorder-probe.py path/to/patched/launcher3")
    main(sys.argv[1])
