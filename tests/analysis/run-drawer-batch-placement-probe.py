#!/usr/bin/env python3
"""Exercise the production drawer submit, native writer and queued placement batch."""
from pathlib import Path
import argparse
import subprocess
import tempfile


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + len("\n    }")]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3", type=Path, help="applied pinned com/android/launcher3 directory")
    args = parser.parse_args()
    owner = Path("app/src/main/java/com/android/launcher3")
    drawer = (owner / "DrawerBatchAdd.java").read_text()
    writer = (args.launcher3 / "model/ModelWriter.java").read_text()
    item = (args.launcher3 / "ItemInfo.java").read_text()
    cell = (args.launcher3 / "CellLayout.java").read_text()
    batch = (owner / "model/PlacementBatch.java").read_text().split("final class PlacementBatch", 1)[1]
    probe = Path(__file__).with_name("DrawerBatchPlacementProbe.java.in").read_text()
    substitutions = {
        "DRAWER": "\n".join(method(drawer, signature) for signature in (
            "boolean active()", "private void confirm()", "void dismiss()",
            "private boolean submit(", "private boolean ownsPage(", "private boolean canPlace(",
            "private List<DrawerBatchPlan.Cell> checkedCells(", "private void placeFolder(",
            "private static List<DrawerBatchPlan.Cell> cells("
        )),
        "OCCUPANCY": method(cell, "public boolean isOccupied("),
        "WRITER": "\n".join(method(writer, signature) for signature in (
            "public void editPlacement(", "private void updateItemInfoProps(", "public void addItemToDatabase("
        )),
        "ITEM": "\n".join(method(item, signature) for signature in (
            "public void writeToValues(", "public void onAddToDatabase("
        )),
        "BATCH": "static final class PlacementBatch" + batch,
    }
    for name, value in substitutions.items():
        probe = probe.replace("$" + name, value)
    with tempfile.TemporaryDirectory(prefix="mimikko-drawer-placement-") as tmp:
        tmp = Path(tmp)
        (tmp / "DrawerBatchPlacementProbe.java").write_text(probe)
        (tmp / "DrawerBatchPlan.java").write_text((owner / "DrawerBatchPlan.java").read_text()
                                                .removeprefix("package com.android.launcher3;\n"))
        (tmp / "DrawerBatchSelection.java").write_text((owner / "DrawerBatchSelection.java").read_text()
                                                .removeprefix("package com.android.launcher3;\n"))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                        "DrawerBatchPlacementProbe.java", "DrawerBatchPlan.java", "DrawerBatchSelection.java"], cwd=tmp, check=True)
        subprocess.run(["java", "-cp", str(tmp), "DrawerBatchPlacementProbe"], check=True)


if __name__ == "__main__":
    main()
