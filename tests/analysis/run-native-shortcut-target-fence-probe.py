#!/usr/bin/env python3
"""Execute exact native M115 source-only target and hover fences."""
from pathlib import Path
import argparse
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
            if not level:
                return source[start:end+1]
    raise ValueError(marker)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("native", type=Path)
    parser.add_argument("cases", nargs="*")
    args = parser.parse_args()
    folder = (args.native / "folder/Folder.java").read_text()
    workspace = (args.native / "Workspace.java").read_text()
    hover = method(workspace, "public void onDragOver(DragObject d)")
    hover = hover[:hover.index("        // Handle the drag over")] + "        genericHover++;\n    }"
    start = method(workspace, "public void onDragStart(")
    start = start[start.index("boolean manualWidget ="):start.index("        if (addNewPage)")]
    source = Path(__file__).with_name("ManualShortcutTargetFenceProbe.java.in").read_text()
    source = source.replace("$FOLDER", "\n".join(method(folder, signature) for signature in (
        "public boolean acceptDrop(DragObject d)", "public void onDrop(DragObject d)",
        "public void onDragEnter(DragObject d)", "public void onDragOver(DragObject d)",
        "public void onDragExit(DragObject d)")))
    source = source.replace("$HOVER", hover).replace("$EXTRA_PAGE", start)
    source = source.replace("$WORKSPACE_DROP", method(workspace, "public void onDrop(final DragObject d)"))
    with tempfile.TemporaryDirectory(prefix="mimikko-m115-target-fence-") as tmp:
        test = Path(tmp) / "ManualShortcutTargetFenceProbe.java"
        test.write_text(source)
        subprocess.run(["java", str(test), *(args.cases or ["folder","hover","extra"])], check=True, timeout=40)


if __name__ == "__main__":
    main()
