#!/usr/bin/env python3
"""Exercise exact native P4 eligibility/geometry/commit-gate snippets with synthetic rows."""
import argparse
import re
from pathlib import Path
import subprocess
import tempfile


def method(source, marker):
    start = source.index(marker)
    opening = source.index("{", start)
    level = 0
    for end in range(opening, len(source)):
        if source[end] == "{":
            level += 1
        elif source[end] == "}":
            level -= 1
            if level == 0:
                return source[start:end + 1]
    raise ValueError(marker)


# Exact ordinary alreadyPinned method from ae1910c5's checked overlay (name adapted below).
PARENT_PIN = """    public boolean alreadyPinned(ItemInfo candidate) {
        if (!(candidate instanceof AppInfo)) return false;
        AppInfo app = (AppInfo) candidate;
        boolean[] found = {false};
        mapOverItems(MAP_RECURSE, (item, view) -> {
            found[0] = item instanceof ShortcutInfo
                    && item.itemType == LauncherSettings.Favorites.ITEM_TYPE_APPLICATION
                    && app.user.equals(item.user)
                    && app.componentName.equals(item.getTargetComponent());
            return found[0];
        });
        if (found[0]) android.widget.Toast.makeText(mLauncher, R.string.menu_pinned,
                android.widget.Toast.LENGTH_SHORT).show();
        return found[0];
    }
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("native", type=Path)
    args = parser.parse_args()
    workspace = (args.native / "Workspace.java").read_text(encoding="utf-8")
    pinned = "\n".join(method(workspace, signature) for signature in (
        "public boolean hasPinnedDrawerTarget(ItemInfo candidate)",
        "public boolean alreadyPinned(ItemInfo candidate)"))
    geometry = "\n".join(method(workspace, signature) for signature in (
        "void mapPointFromSelfToChild(View v, float[] xy)",
        "public boolean isExplicitDrawerCopy(DragObject drag)",
        "private int[] explicitDrawerCopyCell(DragObject drag, CellLayout page)",
        "private int[] vacantOrdinaryDropCell(DragObject drag, CellLayout page)"))
    accept = method(workspace, "public boolean acceptDrop(DragObject d)")
    accept = accept[:accept.index("        CellLayout dropTargetLayout = mDropToLayout;")] + "        return true;\n    }"
    explicit = "        if (isExplicitDrawerCopy(d)) return explicitDrawerCopyCell(d, mDropToLayout) != null;\n"
    assert accept.count(explicit) == 1
    assert "        if (alreadyPinned(d.dragInfo)) return false;\n" in accept
    parent_accept = accept.replace(explicit, "").replace("acceptDrop(", "acceptDropParent(")
    parent_accept = parent_accept.replace("alreadyPinned(", "alreadyPinnedParent(")
    external = method(workspace, "private void onDropExternal(final int[] touchXY, final CellLayout cellLayout, DragObject d)")
    entry_start = external.index("        final boolean explicitDrawerCopy = isExplicitDrawerCopy(d);")
    entry_end = external.index("\n        }\n", entry_start) + len("\n        }")
    choice_start = external.index("                if (explicitDrawerCopy) {", entry_end)
    choice_end = external.index("                } else {", choice_start) + len("                } else {")
    assert "info = ((AppInfo) info).makeShortcut();" in external[entry_end:choice_start]
    assert "mLauncher.createShortcut(cellLayout, (ShortcutInfo) info)" in external[entry_end:choice_start]
    assert not re.search(r'\bd\.dragInfo\s*=(?!=)', external[entry_end:choice_start]), (
        "native external view preparation mutates the exact Drawer origin")
    # Assert the new branch falls through to the existing native terminal rather than a new writer.
    tail = external[choice_end:]
    assert "mLauncher.getModelWriter().addOrMoveItemInDatabase(" in tail
    assert "addInScreen(view," in tail and "animateViewIntoPosition(d.dragView, view," in tail
    assert tail.index("mLauncher.getModelWriter().addOrMoveItemInDatabase(") < tail.index("addInScreen(view,")
    assert tail.index("addInScreen(view,") < tail.index("animateViewIntoPosition(d.dragView, view,")
    source = Path(__file__).with_name("DrawerCopyPlacementProbe.java.in").read_text(encoding="utf-8")
    for marker, replacement in {
        "$NATIVE_PINNED": pinned,
        "$OLD_PINNED": PARENT_PIN.replace("alreadyPinned(", "alreadyPinnedParent("),
        "$NATIVE_GEOMETRY": geometry,
        "$NATIVE_ACCEPT": accept,
        "$OLD_ACCEPT": parent_accept,
        "$NATIVE_EXTERNAL_ENTRY": external[entry_start:entry_end],
        "$NATIVE_EXTERNAL_CHOICE": external[choice_start:choice_end],
    }.items():
        assert source.count(marker) == 1, marker
        source = source.replace(marker, replacement)
    source = source.replace("android.widget.Toast", "Toast")
    with tempfile.TemporaryDirectory(prefix="mimikko-p4-copy-placement-") as folder:
        probe = Path(folder) / "DrawerCopyPlacementProbe.java"
        probe.write_text(source, encoding="utf-8")
        # The actual old eligibility branch has a dedicated expected-failure control.
        red = subprocess.run(["java", str(probe), "parent-red"], capture_output=True, text=True, timeout=45)
        expected = "AssertionError: P4 exact parent RED: deliberate pinned Drawer copy refused"
        if red.returncode == 0 or expected not in red.stderr:
            raise AssertionError("exact old gate did not reproduce the expected refusal")
        print("P4 exact parent eligibility projection RED: deliberate prior pin refused")
        subprocess.run(["java", str(probe)], check=True, timeout=45)


if __name__ == "__main__":
    main()
