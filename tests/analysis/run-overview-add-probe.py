#!/usr/bin/env python3
"""Execute the maintained Overview add/leave methods with synthetic pages."""
from pathlib import Path
import subprocess
import sys
import tempfile


def method(source, signature):
    token = "    " + signature + " {\n"
    start = source.index(token)
    return source[start:source.index("\n    }", start) + len("\n    }")]


def main(path):
    source = path.read_text()
    methods = {
        "$READY": "private boolean canActivateOverviewAddPage(CellLayout page)",
        "$ADD": "private void addOverviewBlankPage(CellLayout page)",
        "$REMOVE": "private void removeOverviewAddPage()",
    }
    with tempfile.TemporaryDirectory(prefix="mimikko-overview-add-") as folder:
        java = Path(folder, "OverviewAddPageProbe.java")
        code = Path(__file__).with_name("OverviewAddPageProbe.java.in").read_text()
        for mark, signature in methods.items():
            code = code.replace(mark, method(source, signature))
        java.write_text(code)
        subprocess.run(["java", str(java)], check=True)
    native = path.with_name("WorkspaceStateTransitionAnimation.java").read_text()
    source_methods = method(source, "public Animator setStateWithAnimation(State toState, boolean animated,\n            AnimationLayerSet layerViews)") + "\n" + method(source, "private void removeOverviewAddPage()") + "\n" + method(source, "private boolean canActivateOverviewAddPage(CellLayout page)")
    names = (
        "private boolean prepareOverviewAddExit()",
        "private int overviewAddExitTarget()",
        "void startOverviewAddExitScroll()",
        "int overviewAddExitTarget(int fallback)",
        "boolean animateOverviewAddExit(CellLayout page, AnimatorSet stateAnimator)",
        "private void finishOverviewAddExit(CellLayout page)",
        "private void retireOverviewAddExit()",
        "public boolean isFinishedSwitchingState()",
    )
    # The untouched parent has no exit owner; keep its actual state and animation hooks.
    fields = "    private CellLayout mOverviewAddExit, mOverviewAddExitPredecessor;"
    for signature in names:
        if "    " + signature in source:
            source_methods += "\n" + method(source, signature)
    pager = path.with_name("PagedView.java").read_text()
    pager_methods = (
        "protected void updateCurrentPageScroll()",
        "private void abortScrollerAnimation(boolean resetNextPage)",
        "private void forceFinishScroller(boolean resetNextPage)",
        "private int validateNewPage(int newPage)",
        "public void setCurrentPage(int currentPage)",
        "protected void pageBeginTransition()",
        "protected void pageEndTransition()",
        "protected boolean isPageInTransition()",
        "private boolean retainCommittedRemovalScroll()",
        "protected final void stopCommittedRemovalScroll()",
        "private static int viewportScrollX(int scrollerX, float scale, boolean logicalRemoval)",
        "protected boolean computeScrollHelper(boolean shouldInvalidate)",
        "protected void snapToPage(int whichPage, int duration)",
        "protected void snapToPage(int whichPage, int duration, boolean immediate,\n            TimeInterpolator interpolator)",
        "protected void snapToPage(int whichPage, int delta, int duration, boolean immediate,\n            TimeInterpolator interpolator)",
        "private void snapToPageInternal(int whichPage, int delta, int duration, boolean immediate,\n            TimeInterpolator interpolator, BooleanSupplier removalOwner)",
    )
    source_methods += "\n" + "\n".join(method(pager, signature) for signature in pager_methods)
    for signature in ("protected final long latestNativeSnapSerial()",
                      "protected final long ownedNativeSnapAfter(long previous, int target)",
                      "protected final void finishOwnedNativeSnap(long receipt, int target)"):
        if "    " + signature in pager:
            source_methods += "\n" + method(pager, signature)
    if "private long mNativeSnapSerial, mActiveNativeSnapSerial, mClaimedNativeSnapSerial;" in pager:
        fields += "\n    private long mNativeSnapSerial, mActiveNativeSnapSerial, mClaimedNativeSnapSerial;"
    if "private long mOverviewAddExitSnap;" in source:
        fields += "\n    private long mOverviewAddExitSnap;"

    native_free_scroll = native[native.index("        if (states.oldStateIsOverview) {"):native.index("\n\n        if (!states.stateIsNormal) {")]
    native_target = native[native.index("        int toPage = "):native.index("\n        // TODO: Animate the celllayout alpha")]
    native_fade = native[native.index("            final CellLayout cl = (CellLayout) mWorkspace.getChildAt(i);") + len("            final CellLayout cl = (CellLayout) mWorkspace.getChildAt(i);"):native.index("            float initialAlpha = cl.getShortcutsAndWidgets().getAlpha();")]
    with tempfile.TemporaryDirectory(prefix="mimikko-overview-exit-") as folder:
        java = Path(folder, "OverviewAddExitProbe.java")
        template = Path(__file__).with_name("OverviewAddExitProbe.java.in").read_text()
        java.write_text(("import java.util.function.BooleanSupplier;\n" + template).replace("$METHODS", fields + "\n" + source_methods)
                        .replace("$NATIVE_FREE_SCROLL", native_free_scroll)
                        .replace("$NATIVE_TARGET", native_target)
                        .replace("$NATIVE_FADE", native_fade))
        subprocess.run(["java", str(java)], check=True)
    assert "retireOverviewAddExit();" in method(source, "public void onWindowFocusChanged(boolean hasWindowFocus)")
    assert "retireOverviewAddExit();" in method(source, "protected void onWindowVisibilityChanged (int visibility)")
    assert "retireOverviewAddExit();" in method(source, "protected void onDetachedFromWindow()")
    assert "mOverviewAddExit = mOverviewAddExitPredecessor = null;" in method(source, "public void removeAllWorkspaceScreens()")
    assert "page.disableDragTarget();" in method(source, "void ensureOverviewAddPage()")
    assert "dropTargetLayout == getOverviewAddPage()" in method(
        source, "public boolean acceptDrop(DragObject d)"
    )
    assert "if (id != OVERVIEW_ADD_SCREEN_ID" in method(source, "public void stripEmptyScreens()")
    print("OverviewAddPageProbe: placeholder can scroll, never enters item drop or empty-page prune")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-overview-add-probe.py path/to/generated/Workspace.java")
    main(Path(sys.argv[1]))
