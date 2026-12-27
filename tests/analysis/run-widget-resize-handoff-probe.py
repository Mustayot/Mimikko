#!/usr/bin/env python3
"""Exercise the exact Workspace drop-to-resize callback with Android ownership doubles."""
from pathlib import Path
import subprocess
import sys
import tempfile


def method(source, signature, optional=False, indent="    "):
    start = source.find("\n" + indent + signature) + 1
    if optional and not start:
        return ""
    assert start, signature
    closing = "\n" + indent + "}"
    return source[start:source.index(closing, start) + len(closing)]


def run(workspace):
    source = workspace.read_text()
    start = source.index("                    if (container != LauncherSettings.Favorites.CONTAINER_HOTSEAT &&\n"
                         "                            cell instanceof LauncherAppWidgetHostView) {")
    end = source.index("                    mLauncher.getModelWriter().modifyItemInDatabase", start)
    helpers = "\n".join(method(source, key, optional=True) for key in (
        "private Runnable widgetResizeAfterDrop(",
        "private void retireWidgetResizeHandoff()",
    ))
    if not helpers.strip():
        helpers = "    private void retireWidgetResizeHandoff() {}"
    widget = (workspace.parent / "LauncherAppWidgetInfo.java").read_text()
    permit_resize = method(widget, "public static boolean permitsResize(", optional=True)
    cases = Path(__file__).with_name("WidgetResizeHandoffProbe.java.in").read_text()
    launcher = (workspace.parent / "Launcher.java").read_text()
    drag_controller = (workspace.parent / "dragndrop/DragController.java").read_text()
    same = source.index("                if (droppedOnOriginalCellDuringTransition) {", end)
    complete = source.index("        if (!isFlingToDelete) {", source.index("    public void onDropCompleted("))
    listener = source[source.index("private class StateTransitionListener"):]
    callbacks = {
        "DROP": source[start:end],
        "PERMITS_RESIZE": permit_resize,
        "HELPERS": helpers + "\n" + method(source, "private void drainWidgetResizeHandoff()", optional=True),
        "FOCUS": method(source, "public void onWindowFocusChanged(boolean hasWindowFocus)"),
        "SAME_CELL": source[same:source.index("\n                }", same) + len("\n                }")],
        "DROP_COMPLETED": source[complete:source.index("\n        }", complete) + len("\n        }")],
        "STATE_END": method(source, "public void onEndStateTransition()"),
        "CANCEL_RETURN": method(listener, "public void onAnimationCancel(Animator animation)",
                                optional=True, indent="        ") or "void onAnimationCancel(Animator event) {}",
        "PAGE_END": method(source, "protected void onPageEndTransition()"),
        "NATIVE_DRAG": method(drag_controller, "public void animateDragViewToOriginalPosition("),
        "NATIVE_EXIT": "\n".join(method(launcher, key) for key in (
            "public void exitSpringLoadedDragModeDelayed(",
            "boolean isStateSpringLoaded()", "public void exitSpringLoadedDragMode()")),
    }
    probe = cases
    for token, code in callbacks.items():
        probe = probe.replace("@" + token + "@", code)
    with tempfile.TemporaryDirectory(prefix="mimikko-widget-resize-handoff-") as work:
        path = Path(work, "WidgetResizeHandoffProbe.java")
        path.write_text(probe)
        subprocess.run(["java", str(path)], check=True, timeout=30)
    for entry in ("public void onDragStart(", "public void removeAllWorkspaceScreens()",
                  "protected void onDetachedFromWindow()", "protected void onWindowVisibilityChanged ("):
        assert "retireWidgetResizeHandoff();" in method(source, entry), entry
    for entry in ("public void onEndStateTransition()", "protected void onPageEndTransition()",
                  "public void onDragEnd()"):
        assert "drainWidgetResizeHandoff();" in method(source, entry), entry
    assert "retireWidgetResizeHandoff();" in method(source, "public Animator setStateWithAnimation(")
    print("native state/page/drag settlement, mode-change and lifecycle retirement wiring PASS")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-widget-resize-handoff-probe.py patched/Workspace.java")
    run(Path(sys.argv[1]))
