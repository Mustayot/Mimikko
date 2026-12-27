#!/usr/bin/env python3
"""Project exact pinned FocusHelper/FocusLogic and Workspace receipt callbacks onto host views."""
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]


def method(source, marker, required=True):
    start = source.find(marker)
    if start < 0:
        assert not required, marker
        return ""
    start = source.rfind("\n", 0, start) + 1
    brace = source.index("{", start)
    level = 1
    for end in range(brace + 1, len(source)):
        level += (source[end] == "{") - (source[end] == "}")
        if not level:
            return source[start:end + 1]
    raise AssertionError(marker)


def run(native, modes):
    workspace = (native / "Workspace.java").read_text()
    pager = (native / "PagedView.java").read_text()
    helper = (native / "FocusHelper.java").read_text()
    logic = (native / "util/FocusLogic.java").read_text()
    owner = (ROOT / "app/src/main/java/com/android/launcher3/WallpaperPageTurn.java").read_text()
    code = Path(__file__).with_name("WallpaperFocusedKeyProbe.java.in").read_text()
    code = code.replace("$OWNER", "static " + owner[owner.index("final class "):])
    code = code.replace("$LOGIC", "static " + logic[logic.index("public class FocusLogic"):])
    code = code.replace("$LISTENERS", "\n".join("static " + method(helper, signature) for signature in (
        "class IconKeyEventListener", "class HotseatIconKeyEventListener")))
    code = code.replace("$FOCUS", "\n".join(method(helper, signature, required) for signature, required in (
        ("static boolean dispatchWallpaperKey(", False),
        ("static boolean handleHotseatButtonKeyEvent(", True),
        ("static boolean handleIconKeyEvent(", True),
        ("static ShortcutAndWidgetContainer getCellLayoutChildrenForIndex(", True),
        ("static void playSoundEffect(", True),
        ("private static View handlePreviousPageLastItem(", True),
        ("private static View handleNextPageFirstItem(", True),
        ("private static View getFirstFocusableIconInReadingOrder(", True),
        ("private static View getFirstFocusableIconInReverseReadingOrder(", True))))
    code = code.replace("$PAGER", "\n".join(method(pager, signature) for signature in (
        "public void requestChildFocus(",)))
    code = code.replace("$WORKSPACE", "\n".join(method(workspace, signature, required) for signature, required in (
        ("boolean dispatchFocusedWallpaperNavigation(", False),
        ("private View wallpaperNavigationPage(", False),
        ("protected void snapToPage(int whichPage, int delta, int duration, boolean immediate,", True),
        ("protected void dispatchDraw(Canvas canvas)", True))))
    with tempfile.TemporaryDirectory(prefix="mimikko-focused-home-key-") as temp:
        source = Path(temp, "WallpaperFocusedKeyProbe.java")
        source.write_text(code)
        subprocess.run(["java", str(source), *modes], check=True, timeout=45)


if __name__ == "__main__":
    if len(sys.argv) not in (2, 3):
        raise SystemExit("usage: run-wallpaper-focused-key-probe.py patched/src/com/android/launcher3 [hotseat|occupied]")
    run(Path(sys.argv[1]), sys.argv[2:])
