#!/usr/bin/env python3
"""Exercise the exact Workspace drop-to-resize callback with Android ownership doubles."""
from pathlib import Path
import subprocess
import sys
import tempfile


def method(source, signature, optional=False):
    start = source.find("    " + signature)
    if optional and start < 0:
        return ""
    assert start >= 0, signature
    return source[start:source.index("\n    }", start) + len("\n    }")]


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
    cases = Path(__file__).with_name("WidgetResizeHandoffProbe.java.in").read_text()
    probe = cases.replace("@DROP@", source[start:end]).replace("@HELPERS@", helpers).replace(
        "@FOCUS@", method(source, "public void onWindowFocusChanged(boolean hasWindowFocus)"))
    with tempfile.TemporaryDirectory(prefix="mimikko-widget-resize-handoff-") as work:
        path = Path(work, "WidgetResizeHandoffProbe.java")
        path.write_text(probe)
        subprocess.run(["java", str(path)], check=True, timeout=30)
    for entry in ("public void onDragStart(", "public void removeAllWorkspaceScreens()",
                  "protected void onDetachedFromWindow()", "protected void onWindowVisibilityChanged ("):
        assert "retireWidgetResizeHandoff();" in method(source, entry), entry
    print("native drag-start, rebind, detach and visibility retirement wiring PASS")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-widget-resize-handoff-probe.py patched/Workspace.java")
    run(Path(sys.argv[1]))
