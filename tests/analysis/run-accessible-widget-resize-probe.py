#!/usr/bin/env python3
"""Run the applied native widget Resize with pinned Launcher3 grid operations."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
SRC = Path("src/com/android/launcher3")
DELEGATE = SRC / "accessibility/LauncherAccessibilityDelegate.java"
GRID = SRC / "util/GridOccupancy.java"
BLOBS = {
    DELEGATE: "a0ad07aeb169150e31056939ebb6d1e48aeee25d",
    GRID: "6a10b0aa5f59a4dbe5c6486c3999fd13fe734c97",
}


def method(source, signature, optional=False):
    start = source.find("    " + signature)
    if optional and start < 0:
        return ""
    assert start >= 0, signature
    return source[start:source.index("\n    }", start) + len("\n    }")]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3", type=Path, help="root of the pinned upstream Launcher3 source")
    args = parser.parse_args()
    for relative, sha in BLOBS.items():
        assert subprocess.check_output(["git", "hash-object", args.launcher3 / relative],
                                       text=True).strip() == sha
    with tempfile.TemporaryDirectory(prefix="mimikko-accessible-resize-") as tmp:
        work = Path(tmp)
        delegate = work / DELEGATE
        delegate.parent.mkdir(parents=True)
        delegate.write_bytes((args.launcher3 / DELEGATE).read_bytes())
        patch, = [part for part in re.split(r"(?=^diff --git )", (ROOT / "app/launcher3.patch").read_text(),
                                          flags=re.M) if part.startswith(f"diff --git a/{DELEGATE} ")]
        change = work / "delegate.patch"
        change.write_text(patch)
        subprocess.run(["git", "apply", "--unidiff-zero", "--whitespace=error", str(change)],
                       cwd=work, check=True)
        source = delegate.read_text()
        confirm = method(source, "public boolean performAction(")
        assert "performResizeAction(actions.get(which), host, info);" in confirm
        methods = "\n".join((method(source, "private CellLayout ownedWidgetResizeLayout(", optional=True),
                             method(source, "private ArrayList<Integer> getSupportedResizeActions("),
                             method(source, "@Thunk void performResizeAction(").replace("@Thunk ", "")))
        grid = (args.launcher3 / GRID).read_text()
        operations = "\n".join(method(grid, sig) for sig in (
            "public GridOccupancy(", "public boolean isRegionVacant(",
            "public void markCells(int cellX, int cellY, int spanX, int spanY, boolean value)",
        ))
        probe = work / "AccessibleWidgetResizeProbe.java"
        probe.write_text(Path(__file__).with_name("AccessibleWidgetResizeProbe.java.in").read_text()
                         .replace("$RESIZE", methods).replace("$OCCUPANCY", operations))
        subprocess.run(["java", str(probe)], cwd=work, check=True)


if __name__ == "__main__":
    main()
