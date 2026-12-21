#!/usr/bin/env python3
"""Exercise the pinned native drawer model, span lookup and scroll origin with Java doubles."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
PIN = "51722a312d590cd591ae53a87dcf13c113e8407d"
NATIVE = "src/com/android/launcher3/allapps/"
NAMES = ("AlphabeticalAppsList", "AllAppsGridAdapter", "AllAppsRecyclerView")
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
        for name in NAMES:
            (target / (name + ".java")).write_bytes(subprocess.check_output(
                ["git", "-C", str(opts.launcher3), "show", f"{PIN}:{NATIVE}{name}.java"]))
        patch = work / "apps.patch"
        patch.write_text("".join(part for part in re.split(
            r"(?=^diff --git )", opts.patch.read_text(), flags=re.M)
            if any(part.startswith(f"diff --git a/{NATIVE}{name}.java ") for name in NAMES)))
        for extra in (("--check",), (), ("-R", "--check")):
            subprocess.run(["git", "apply", "--unidiff-zero", *extra, str(patch)], cwd=work, check=True)
        model, grid, recycler = [(target / (name + ".java")).read_text() for name in NAMES]
        decoration = DECORATION.read_text()
        replacements = {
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
