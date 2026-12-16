#!/usr/bin/env python3
"""Exercise the pinned and locally applied FolderPagedView with synthetic rows."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
NATIVE = "src/com/android/launcher3/folder/FolderPagedView.java"


def extract(source, name):
    start = source.index(name)
    end = source.index("{", start) + 1
    depth = 1
    while depth:
        depth += (source[end] == "{") - (source[end] == "}")
        end += 1
    return source[start:end]


def run():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3_root", type=Path, help="unmodified pinned Launcher3 source root")
    parser.add_argument("--stock", action="store_true", help="exercise the expected red stock configuration")
    args = parser.parse_args()
    pin = (args.launcher3_root / NATIVE).read_bytes()
    with tempfile.TemporaryDirectory(prefix="mimikko-folder-page-") as tmp:
        work = Path(tmp)
        path = work / NATIVE
        path.parent.mkdir(parents=True)
        path.write_bytes(pin)
        if not args.stock:
            sections = re.split(r"(?=^diff --git )", (ROOT / "app/launcher3.patch").read_text(), flags=re.M)
            patch, = [s for s in sections if s.startswith("diff --git a/" + NATIVE + " ")]
            (work / "folder.patch").write_text(patch)
            subprocess.run(["git", "apply", "--unidiff-zero", "--ignore-space-change", "folder.patch"],
                           check=True, cwd=work)
        source = path.read_text()
        methods = "\n\n".join(extract(source, name) for name in (
            "public FolderPagedView(Context context, AttributeSet attrs)", "public static void calculateGridSize(",
            "public void setupContentDimensions(int count)", "public ArrayList<ShortcutInfo> bindItems(",
            "public void allocateSpaceForRank(int rank)", "public int allocateRankForNewItem()",
            "public View createAndAddViewForRank(", "public void addViewForRank(",
            "public void arrangeChildren(ArrayList<View> list, int itemCount)",
            "private void arrangeChildren(ArrayList<View> list, int itemCount, boolean saveChanges)",
            "public int getItemCount()", "public int findNearestArea(", "public boolean rankOnCurrentPage(",
            "public int itemsPerPage()",
        ))
        rule = (ROOT / "app/src/main/java/com/android/launcher3/folder/ClassicFolderPreviewLayoutRule.java").read_text()
        template = Path(__file__).with_name("FixedFolderPageProbe.java.in").read_text()
        out = work / "FixedFolderPageProbe.java"
        constant = re.search(r"(?m)^    private static final int CLASSIC_PAGE_SIDE = [0-9]+;", source)
        out.write_text(template.replace("$METHODS", methods)
                       .replace("$DIMENSIONS", constant.group() if constant else "")
                       .replace("$MODE", extract(rule, "static boolean usesGrid()")))
        subprocess.run(["java", str(out)], check=True)


if __name__ == "__main__":
    run()
