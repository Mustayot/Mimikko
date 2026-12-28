#!/usr/bin/env python3
"""Execute the native Overview move delegate, pointer callbacks and Back entry on hosts."""
from pathlib import Path
import runpy
import subprocess
import sys
import tempfile

extract = runpy.run_path(str(Path(__file__).with_name(
    "run-overview-input-owner-probe.py")))["extract"]

# These methods are absent on the red checkpoint.
NOVEL = {
    "void cancelPointerPageReorder()", "protected final boolean hasPointerPageReorder()",
    "public boolean isOverviewPageReorderInProgress()", "private void writeOverviewPageOrder()",
    "public boolean moveOverviewPageForAccessibility(View page, int destination)",
}


def methods(body, signatures):
    return "\n".join(extract(body, name, required=name not in NOVEL) for name in signatures)


def main(native, cases):
    paged = (native / "PagedView.java").read_text()
    workspace = (native / "Workspace.java").read_text().replace("    @Override protected ", "    protected ")
    launcher = (native / "Launcher.java").read_text()
    delegate = (native / "accessibility/OverviewScreenAccessibilityDelegate.java").read_text()
    hover = paged.split("mSidePageHoverRunnable = new Runnable() {", 1)[1]
    hover = hover.split("public void run() {", 1)[1].split("// Setup the scroll", 1)[0]
    java = Path(__file__).with_name("OverviewMoveOwnershipProbe.java.in").read_text()
    for marker, body in {
        "$PAGED": methods(paged, (
            "public boolean startReordering(View v)", "void endReordering()",
            "boolean isReordering(boolean testTouchState)", "public void onStartReordering()",
            "public void onEndReordering()", "private void resetTouchState()",
            "@Thunk void onPostReorderingAnimationCompleted()", "void cancelPendingReorderingHover()",
            "void cancelPointerPageReorder()", "protected final boolean hasPointerPageReorder()",
            "protected void getReorderingPageRange(int[] range, View source)",
        )),
        "$WORKSPACE": methods(workspace, (
            "public void onStartReordering()", "public void onEndReordering()",
            "public boolean canMoveOverviewPage(int from, int to)",
            "public boolean isOverviewPageReorderInProgress()",
            "private boolean isOverviewReorderPage(int index)",
            "protected void getReorderingPageRange(int[] range, View source)",
            "protected void cancelReorderingDrop()", "private void writeOverviewPageOrder()",
            "public boolean moveOverviewPageForAccessibility(View page, int destination)",
        )),
        "$LAUNCHER": methods(launcher, (
            "public void onBackPressed()", "private void interruptOverviewPageDrop()",
        )),
        "$HOVER_CHECK": hover,
        "$DELEGATE": delegate[delegate.index("public class OverviewScreenAccessibilityDelegate"):],
    }.items():
        java = java.replace(marker, body)
    with tempfile.TemporaryDirectory(prefix="mimikko-overview-move-owner-") as scratch:
        source = Path(scratch) / "OverviewMoveOwnershipProbe.java"
        source.write_text(java)
        subprocess.run(["java", str(source), *cases], check=True, timeout=30)


if __name__ == "__main__":
    main(Path(sys.argv[1]), sys.argv[2:])
