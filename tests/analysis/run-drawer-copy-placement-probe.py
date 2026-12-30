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


def require_native(condition, label, *snippets):
    if condition:
        return
    relevant = re.compile(r"\b(?:NO_ID|id|container|spanX|spanY|user|itemType|copyFrom|"
                          r"getTargetComponent|getComponent|makeShortcut|ShortcutInfo|PendingAddShortcutInfo|dragInfo|super|"
                          r"addOrMoveItemInDatabase|addInScreen|animateViewIntoPosition)\b")
    for part in snippets:
        lines = [" ".join(line.split())[:180] for line in part.splitlines() if relevant.search(line)]
        print("native evidence:", " | ".join(lines[:8]), flush=True)
    raise AssertionError("pinned native copy contract: " + label)


def constructor(source, owner, parameter):
    pattern = r"\b" + re.escape(owner) + r"\s*\(\s*" + re.escape(parameter) + r"\s+(\w+)\s*\)\s*\{"
    match = re.search(pattern, source)
    require_native(match is not None, owner + " copy constructor absent", source)
    return match.group(1), method(source, match.group(0))


def native_copy_contract(root):
    app = (root / "AppInfo.java").read_text(encoding="utf-8")
    shortcut = (root / "ShortcutInfo.java").read_text(encoding="utf-8")
    icon = (root / "ItemInfoWithIcon.java").read_text(encoding="utf-8")
    item = (root / "ItemInfo.java").read_text(encoding="utf-8")
    make = method(app, "public ShortcutInfo makeShortcut()")
    require_native(re.search(r"\breturn\s+new\s+ShortcutInfo\s*\(\s*this\s*\)\s*;", make),
                   "AppInfo must construct a fresh native ShortcutInfo", make)
    param, body = constructor(shortcut, "ShortcutInfo", "AppInfo")
    require_native(re.search(r"\bsuper\s*\(\s*" + param + r"\s*\)\s*;", body)
                   and re.search(r"\bnew\s+Intent\s*\(\s*" + param + r"\.(?:intent|getIntent\(\))\s*\)", body),
                   "shortcut must copy original item/intent", body)
    param, icon_body = constructor(icon, "ItemInfoWithIcon", "ItemInfoWithIcon")
    require_native(re.search(r"\bsuper\s*\(\s*" + param + r"\s*\)\s*;", icon_body),
                   "icon item must delegate exact base item", icon_body)
    param, item_body = constructor(item, "ItemInfo", "ItemInfo")
    copy = re.search(r"\bvoid\s+copyFrom\s*\(\s*ItemInfo\s+(\w+)\s*\)\s*\{", item)
    if copy is not None and re.search(r"\bcopyFrom\s*\(\s*" + param + r"\s*\)", item_body):
        param, item_body = copy.group(1), method(item, copy.group(0))
    for field in ("id", "container", "itemType", "spanX", "spanY", "user"):
        require_native(re.search(r"\b(?:this\.)?" + field + r"\s*=\s*" + param + r"\." + field + r"\s*;", item_body),
                       "exact copied field " + field, item_body)
    require_native(re.search(r"\bNO_ID\s*=\s*-1\b", item), "NO_ID default must be -1", item)
    for field in ("id", "container"):
        require_native(re.search(r"\b(?:this\.)?" + field + r"\s*=\s*(?:(?:[\w.]+\.)?NO_ID|-1L?)\s*;", item),
                       "fresh " + field + " default", item)
    require_native(re.search(r"\bitemType\s*=\s*(?:[\w.]*ITEM_TYPE_APPLICATION|0)\s*;", app)
                   and ".setComponent(" in app and ".getComponentName(" in app,
                   "ordinary AppInfo application/component identity", app)
    targets = []
    for source in (item, shortcut):
        match = re.search(r"\bComponentName\s+getTargetComponent\s*\(\s*\)\s*\{", source)
        if match is not None:
            targets.append(method(source, match.group(0)))
    require_native(any(".getComponent(" in part for part in targets),
                   "target component reads the copied intent", *targets)
    print("Pinned native AppInfo conversion, constructor copy, fresh defaults and component/profile fields confirmed.")
    return make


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
        "private AllAppsContainerView explicitDrawerCopySource(DragObject drag)",
        "public boolean isExplicitDrawerCopy(DragObject drag)",
        "private void rejectExplicitDrawerCopy(AllAppsContainerView source, DragObject drag)",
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
    entry_start = external.index("        final AllAppsContainerView explicitCopySource = explicitDrawerCopySource(d);")
    entry_end = external.index("\n        }\n", entry_start) + len("\n        }")
    choice_start = external.index("                if (explicitDrawerCopy) {", entry_end)
    choice_end = external.index("                } else {", choice_start) + len("                } else {")
    prep = external[entry_end:choice_start]
    make = "info = ((AppInfo) info).makeShortcut();"
    remember = "explicitCopySource.rememberExplicitDrawerCopyShortcut(d, (ShortcutInfo) info)"
    create = "mLauncher.createShortcut(cellLayout, (ShortcutInfo) info)"
    require_native(make in prep and remember in prep and create in prep
                   and prep.index(make) < prep.index(remember) < prep.index(create),
                   "native makeShortcut -> exact receipt -> view order", prep)
    make_pos, view_pos = prep.index(make), prep.index(create)
    mutation_pattern = r"\bd\.dragInfo\s*=(?!=)[^;]*;"
    all_assignments = [" ".join(match.group().split())[:180]
                       for match in re.finditer(mutation_pattern, prep)]
    print("native external view-preparation assignments:", all_assignments[:6], flush=True)
    before = prep[:make_pos]
    earlier = list(re.finditer(mutation_pattern, before))
    if earlier:
        print("native pre-AppInfo assignments:",
              [" ".join(match.group().split())[:180] for match in earlier[:4]], flush=True)
        # The original native pending-shortcut conversion is disjoint from an ordinary AppInfo.
        pending = re.search(r"if\s*\(\s*d\.dragInfo\s+instanceof\s+PendingAddShortcutInfo\s*\)\s*\{", before)
        require_native(pending is not None, "unexpected pre-AppInfo mutation guard", before)
        pending_body = method(before, pending.group(0))
        require_native(all(pending.start() <= match.start() < pending.start() + len(pending_body)
                           for match in earlier), "pre-AppInfo mutation must be in pending-shortcut branch", pending_body)
    in_conversion = prep[make_pos:view_pos]
    mutations = list(re.finditer(mutation_pattern, in_conversion))
    actual = [" ".join(match.group().split())[:180] for match in mutations]
    if actual not in ([], ["d.dragInfo = info;"]):
        print("native AppInfo dragInfo assignment:", actual[:4], flush=True)
        raise AssertionError("unexpected native AppInfo conversion assignment")
    if mutations:
        require_native(in_conversion.index(remember) < mutations[0].start(),
                       "exact converted receipt must bind before stock assignment", in_conversion)
    require_native(not re.search(mutation_pattern, prep[view_pos:]),
                   "no later native replacement after the exact conversion", prep[view_pos:])
    fresh = r"info\.container\s*==\s*(?:(?:[\w.]+\.)?NO_ID|-1L?)"
    app_info = r"info\s+instanceof\s+AppInfo"
    fresh_guard = r"if\s*\(\s*(?:" + fresh + r"\s*&&\s*" + app_info + r"|" + app_info + r"\s*&&\s*" + fresh + r")\s*\)\s*\{\s*$"
    before_code = re.sub(r"//[^\n]*|/\*.*?\*/", " ", before, flags=re.S)
    require_native(re.search(fresh_guard, before_code), "stock conversion requires fresh AppInfo", before)
    conversion_start = prep.rfind("\n", 0, make_pos) + 1
    remember_start = in_conversion.index("if (explicitDrawerCopy")
    remember_end = remember_start + len(method(in_conversion, "if (explicitDrawerCopy"))
    conversion_end = max(remember_end, mutations[0].end() if mutations else 0)
    conversion = prep[conversion_start:make_pos + conversion_end]
    print("Pinned native external AppInfo: makeShortcut -> exact local receipt -> "
          + ("d.dragInfo = info -> " if mutations else "original dragInfo unchanged -> ")
          + "createShortcut.")
    native_make = native_copy_contract(args.native)
    # Assert the new branch falls through to the existing native terminal rather than a new writer.
    tail = external[choice_end:]
    writer = "mLauncher.getModelWriter().addOrMoveItemInDatabase("
    bind = "addInScreen(view,"
    animate = "animateViewIntoPosition(d.dragView, view,"
    require_native(writer in tail and bind in tail and animate in tail
                   and tail.index(writer) < tail.index(bind) < tail.index(animate),
                   "unchanged native writer -> bind -> animation terminal", tail)
    source = Path(__file__).with_name("DrawerCopyPlacementProbe.java.in").read_text(encoding="utf-8")
    for marker, replacement in {
        "$NATIVE_PINNED": pinned,
        "$NATIVE_MAKE_SHORTCUT": native_make,
        "$NATIVE_CONVERSION": conversion,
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
            print("\n".join(line[:220] for line in red.stderr.splitlines()[:12]), flush=True)
            raise AssertionError("exact old gate did not reproduce the expected refusal")
        print("P4 exact parent eligibility projection RED: deliberate prior pin refused")
        subprocess.run(["java", str(probe)], check=True, timeout=45)


if __name__ == "__main__":
    main()
