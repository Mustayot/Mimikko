#!/usr/bin/env python3
"""Exercise the applied pinned Folder rename callbacks and existing writer dispatch."""
import argparse
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory


def method(source, name):
    import re
    start = re.search(r"^    (?:(?:private|protected|public) )?[A-Za-z][^\n{]*? " + name + r"\(", source, re.M)
    assert start, name
    return source[start.start():source.index("\n    }", start.end()) + len("\n    }")]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path, help="applied pinned Folder.java")
    args = parser.parse_args()
    source = args.folder.read_text(encoding="utf-8")
    names = ("isEditingName", "startEditingFolderName", "onBackKey", "onEditorAction",
             "getActiveTextView", "onFocusChange", "handleClose", "onDetachedFromWindow")
    for optional in ("retireFolderNameEdit", "showBoundFolderName"):
        if optional + "(" in source:
            names += (optional,)
    field = next(line for line in source.splitlines()
                 if line.startswith(("    private boolean mIsEditingName",
                                     "    private FolderInfo mNameEditOwner")))
    bind = method(source, "bind")
    rebind_start = bind.index("        mInfo = info;")
    if "retireFolderNameEdit();" in bind[:rebind_start]:
        rebind_start = bind.index("        retireFolderNameEdit();")
    bind_owner = bind[rebind_start:bind.index("        ArrayList<ShortcutInfo> children")]
    template = Path(__file__).with_name("FolderNameOwnerProbe.java.in").read_text(encoding="utf-8")
    harness = template.replace("/* NATIVE METHODS */", "\n".join(method(source, n) for n in names))
    harness = harness.replace("/* NATIVE FIELD */", field)
    harness = harness.replace("/* NATIVE BIND OWNER */", bind_owner)
    with TemporaryDirectory(prefix="mimikko-folder-name-") as scratch:
        path = Path(scratch) / "FolderNameOwnerProbe.java"
        path.write_text(harness, encoding="utf-8")
        subprocess.run(["java", str(path)], check=True)


if __name__ == "__main__":
    main()
