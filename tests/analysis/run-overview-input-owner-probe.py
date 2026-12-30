#!/usr/bin/env python3
"""Exercise the native long-press, tap and reorder admission callbacks."""
from pathlib import Path
import subprocess
import sys
import tempfile


def extract(source, signature, required=True):
    start = source.find(f"    {signature} {{")
    if start < 0:
        if not required:
            return ""
        raise ValueError(f"Missing native method: {signature}")
    return source[start:source.index("\n    }", start) + len("\n    }")]


def run(native, modes):
    launcher = (native / "Launcher.java").read_text()
    paged = (native / "PagedView.java").read_text()
    workspace = (native / "Workspace.java").read_text().replace("    @Override protected ", "    protected ")
    methods = "\n".join(extract(launcher, signature) for signature in (
        "public void onClick(View v)", "public boolean onLongClick(View v)",
        "private boolean canUseOverview()", "private boolean canActivateOverviewHeader()",
        "boolean canOpenHomeMenu()", "boolean isHomeWorkspaceReady()",
    ))
    methods += "\n" + "\n".join(extract(launcher, signature, required=False) for signature in (
        "private int overviewInputPage(View source)", "private boolean ownsOverviewInput(View source)",
        "private boolean openOverviewFromLongPress(View source, boolean ignore)",
    ))
    native_reorder = extract(paged, "public boolean startReordering(View v)")
    range_signature = ("protected void getReorderingPageRange(int[] range, View source)"
                       if "getReorderingPageRange(int[] range, View source)" in paged
                       else "protected void getReorderingPageRange(int[] range)")
    work = "\n".join(extract(workspace, signature) for signature in (
        "protected void getFreeScrollPageRange(int[] range)", "private void getOverviewModePages(int[] range)",
        range_signature, "public boolean canMoveOverviewPage(int from, int to)", "public void onEndReordering()"
    ))
    work += "\n" + extract(workspace, "private boolean isOverviewReorderPage(int index)", required=False)
    work += "\n" + "\n".join(extract(workspace, name, required=False) for name in (
        "private void writeOverviewPageOrder()", "public boolean isOverviewPageReorderInProgress()",
    ))
    work += "\n" + extract(paged, "private int getNearestHoverOverPageIndex()")
    topo_path = Path(__file__).resolve().parents[2] / "app/src/main/java/com/android/launcher3/CompanionPageTopology.java"
    topology = topo_path.read_text()
    topology = "static " + topology[topology.index("final class CompanionPageTopology"):]
    java_root = topo_path.parent
    menu_source = (java_root / "WorkspaceMenu.java").read_text()
    menu_queries = "\n".join(extract(menu_source, method, required=False) for method in (
        "boolean hasShowingQuickMenu()", "boolean hasFloatingModeMenu()",
    ))
    note_query = extract((java_root / "NotesDrawerTouch.java").read_text(),
                         "boolean hasHomeIntentOverlay()")
    secure_query = extract((java_root / "SecureNotesDrawer.java").read_text(), "boolean isOpen()")
    template = Path(__file__).with_name("OverviewInputOwnerProbe.java.in").read_text()
    with tempfile.TemporaryDirectory(prefix="mimikko-overview-input-") as scratch:
        source = Path(scratch) / "OverviewInputOwnerProbe.java"
        source.write_text(template.replace("$CALLBACKS", methods + "\n"
                                          + extract(launcher, "public long companionScreenId()"))
                          .replace("$REORDER", native_reorder).replace("$RANGE", extract(paged, range_signature))
                          .replace("$WORKSPACE", work).replace("$TOPOLOGY", topology)
                          .replace("$MENU_QUERIES", menu_queries)
                          .replace("$NOTES_QUERY", note_query)
                          .replace("$SECURE_QUERY", secure_query)
                          .replace("$READ_RANGE", "getReorderingPageRange(mTempVisiblePagesRange, mDragView);"
                                   if "View source" in range_signature
                                   else "getReorderingPageRange(mTempVisiblePagesRange);"))
        subprocess.run(["java", str(source), *modes], check=True, timeout=30)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        raise SystemExit("usage: run-overview-input-owner-probe.py patched/src/com/android/launcher3 [case...]")
    run(Path(sys.argv[1]), sys.argv[2:])
