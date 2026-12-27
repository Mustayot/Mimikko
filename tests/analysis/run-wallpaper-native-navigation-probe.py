#!/usr/bin/env python3
"""Run the applied native Workspace/PagedView navigation against disposable view owners."""
from pathlib import Path
import subprocess
import sys
import tempfile


def extract(source, signature, optional=False):
    start = source.find("    " + signature + " {")
    if optional and start < 0:
        return ""
    assert start >= 0, signature
    return source[start:source.index("\n    }", start) + 6]


def run(native):
    workspace = (native / "Workspace.java").read_text()
    pager = (native / "PagedView.java").read_text()
    root = Path(__file__).resolve().parents[2]
    owner = (root / "app/src/main/java/com/android/launcher3/WallpaperPageTurn.java").read_text()
    code = Path(__file__).with_name("WallpaperNativeNavigationProbe.java.in").read_text()
    code = code.replace("$OWNER", "static " + owner[owner.index("final class "):])
    code = code.replace("$WORKSPACE", "\n".join(extract(workspace, method, optional)
                       for method, optional in (
                           ("public boolean dispatchUnhandledMove(View focused, int direction)", False),
                           ("public boolean performAccessibilityAction(int action, Bundle arguments)", True),
                           ("private boolean dispatchWallpaperNavigation(int destination, BooleanSupplier dispatch)", True),
                           ("protected void snapToPage(int whichPage, int delta, int duration, boolean immediate,\n"
                            "            TimeInterpolator interpolator)", False),
                           ("protected void dispatchDraw(Canvas canvas)", False))))
    code = code.replace("$PAGER", "\n".join(extract(pager, method) for method in (
        "public boolean dispatchUnhandledMove(View focused, int direction)",
        "public boolean performAccessibilityAction(int action, Bundle arguments)",
        "public void scrollLeft()", "public void scrollRight()")))
    with tempfile.TemporaryDirectory(prefix="mimikko-wallpaper-native-") as temp:
        source = Path(temp, "WallpaperNativeNavigationProbe.java")
        source.write_text(code)
        subprocess.run(["java", str(source)], check=True, timeout=40)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-wallpaper-native-navigation-probe.py patched/src/com/android/launcher3")
    run(Path(sys.argv[1]))
