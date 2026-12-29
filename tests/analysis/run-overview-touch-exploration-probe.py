#!/usr/bin/env python3
"""Run native two-finger Home and Overview callbacks with synthetic Android dispatch."""
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[2]

def method(source, name):
    match = re.search(r"^    (?:public|private) [^\n]+ " + name + r"\(", source, re.M)
    assert match, name
    return source[match.start():source.index("\n    }", match.end()) + 6]

def main():
    source = Path(sys.argv[1]).read_text(encoding="utf-8")
    controller = (ROOT / "app/src/main/java/com/android/launcher3/WorkspaceOverviewPinch.java").read_text()
    callbacks = "\n".join(method(source, name) for name in (
        "dispatchTouchEvent", "requestDisallowInterceptTouchEvent", "onWindowFocusChanged",
        "onTouchEvent", "cancelOverviewPagerTouch", "overviewPinchMode", "updateOverviewPinch",
        "onInterceptTouchEvent",
    ))
    fixture = Path(__file__).with_name("OverviewTouchExplorationProbe.java.in").read_text()
    code = fixture.replace("$WORKSPACE", callbacks).replace(
        "$CONTROLLER", controller[controller.index("/** One admitted"):])
    with TemporaryDirectory(prefix="mimikko-overview-touch-") as root:
        path = Path(root, "OverviewTouchExplorationProbe.java")
        path.write_text(code, encoding="utf-8")
        subprocess.run(["java", str(path), *sys.argv[2:]], timeout=35, check=True)

if __name__ == "__main__":
    main()
