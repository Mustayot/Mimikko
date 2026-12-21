#!/usr/bin/env python3
"""Exercise the pinned native drawer model, span lookup and scroll origin with Java doubles."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile
from xml.etree import ElementTree

ROOT = Path(__file__).resolve().parents[2]
PIN = "51722a312d590cd591ae53a87dcf13c113e8407d"
NATIVE = "src/com/android/launcher3/allapps/"
NAMES = ("AlphabeticalAppsList", "AllAppsGridAdapter", "AllAppsRecyclerView")
CONTAINER = NATIVE + "AllAppsContainerView.java"
PROFILE = "src/com/android/launcher3/DeviceProfile.java"
LAYOUT = "res/layout/all_apps.xml"
NATIVE_FILES = [NATIVE + name + ".java" for name in NAMES] + [CONTAINER, PROFILE, LAYOUT]
DIMENSIONS = ROOT / "app/src/main/res/values/drawer.xml"
ANDROID_ATTR = "{http://schemas.android.com/apk/res/android}"
DECORATION = ROOT / "app/src/main/java/com/android/launcher3/allapps/DrawerGridSectionDecoration.java"


def grab(source, signature, indent=4):
    start = source.index(" " * indent + signature)
    return source[start: source.index("\n" + " " * indent + "}", start) + indent + 2]


def run():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("launcher3", type=Path)
    args.add_argument("--patch", type=Path, default=ROOT / "app/launcher3.patch")
    opts = args.parse_args()
    with tempfile.TemporaryDirectory(prefix="mimikko-drawer-grid-") as folder:
        work = Path(folder)
        target = work / NATIVE
        target.mkdir(parents=True)
        for path in NATIVE_FILES:
            output = work / path
            output.parent.mkdir(parents=True, exist_ok=True)
            output.write_bytes(subprocess.check_output(
                ["git", "-C", str(opts.launcher3), "show", f"{PIN}:{path}"]))
        patch = work / "apps.patch"
        patch.write_text("".join(part for part in re.split(
            r"(?=^diff --git )", opts.patch.read_text(), flags=re.M)
            if any(part.startswith(f"diff --git a/{path} ") for path in NATIVE_FILES)))
        for extra in (("--check",), (), ("-R", "--check")):
            subprocess.run(["git", "apply", "--unidiff-zero", *extra, str(patch)], cwd=work, check=True)
        model, grid, recycler = [(target / (name + ".java")).read_text() for name in NAMES]
        decoration = DECORATION.read_text()
        profile = (work / PROFILE).read_text()
        container = (work / CONTAINER).read_text()
        native_insets = grab(container, "public void setInsets(Rect insets)")
        pad_drawer = native_insets[native_insets.index("\n", native_insets.index("DeviceProfile grid")):
                                 native_insets.index("\n\n        if (grid.isVerticalBarLayout())")]
        layout_drawer = profile[profile.index("        // Layout the AllAppsRecyclerView"):
                                profile.index("\n\n        if (notifyListeners)")]
        group = ElementTree.parse(work / LAYOUT).getroot()
        laid_out = next(view for view in group.iter()
                        if view.attrib.get(ANDROID_ATTR + "id") == "@+id/apps_list_view")
        dims = {d.attrib["name"]: d.text for d in ElementTree.parse(DIMENSIONS).iter("dimen")}

        def dp(value):
            assert value.endswith("dp"), value
            return value[:-2] + "f"

        enable = "mAppsRecyclerView.enableClassicSectionPadding();"
        bind = grab(container, "protected void onFinishInflate()")
        has_gutter_owner = "    void enableClassicSectionPadding()" in recycler
        if has_gutter_owner:
            assert (bind.index("mAppsRecyclerView = findViewById(R.id.apps_list_view);")
                    < bind.index(enable)
                    < bind.index("mAppsRecyclerView.addItemDecoration(new DrawerGridSectionDecoration"))
        replacements = {
            "$LAYOUT_DRAWER": layout_drawer,
            "$INSET_DRAWER": pad_drawer,
            "$ENABLE_GUTTER": enable if enable in bind else "",
            "$GUTTER_METHODS": ("    private boolean mUseClassicSectionPadding;\n"
                                + grab(recycler, "void enableClassicSectionPadding()") + "\n"
                                + grab(recycler, "public boolean applyClassicSectionPadding("))
                               if has_gutter_owner else "",
            "$XML_START": dp(laid_out.attrib.get(ANDROID_ATTR + "paddingStart", "0dp")),
            "$XML_END": dp(laid_out.attrib.get(ANDROID_ATTR + "paddingEnd", "0dp")),
            "$RESOURCE_START": dp(dims.get("drawer_section_start_gutter", "-1dp")),
            "$RESOURCE_END": dp(dims.get("drawer_section_end_gutter", "-1dp")),
            "$ITEM": grab(model, "public static class AdapterItem"),
            "$SECTION": grab(model, "public static class FastScrollSectionInfo"),
            "$FILTER": grab(model, "private List<AppInfo> getFiltersAppInfos()"),
            "$REFILL": grab(model, "private void refillAdapterItems()"),
            "$VIEW_TYPES": grid[grid.index("    // A normal icon"):grid.index("    public interface BindViewCallback")],
            "$DIVIDER": grab(grid, "public static boolean isDividerViewType("),
            "$ICON": grab(grid, "public static boolean isIconViewType("),
            "$TYPE": grab(grid, "public static boolean isViewType("),
            "$ACCESSIBILITY": grab(grid, "public class AppsGridLayoutManager").replace(
                "List<AdapterItem>", "List<AlphabeticalAppsList.AdapterItem>"),
            "$DECORATION": decoration[decoration.index("final class "):].replace(
                "final class ", "static final class ", 1),
            "$SPANS": grab(grid, "public class GridSpanSizer").replace(
                "AdapterItem item =", "AlphabeticalAppsList.AdapterItem item ="),
            "$OFFSET": grab(recycler, "public int getCurrentScrollY(int"),
        }
        fixture = (ROOT / "tests/analysis/NativeDrawerGridProbe.java.in").read_text()
        for key, source in replacements.items():
            fixture = fixture.replace(key, source)
        java = work / "NativeDrawerGridProbe.java"
        java.write_text(fixture)
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work, java],
                       check=True)
        subprocess.run(["java", "-cp", work, "NativeDrawerGridProbe"], check=True)


if __name__ == "__main__":
    run()
