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
