#!/usr/bin/env python3
"""Exercise the exact pinned Launcher3 Drawer Add action through the Home return."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
NATIVE = Path("src/com/android/launcher3/accessibility/LauncherAccessibilityDelegate.java")
BLOB = "a0ad07aeb169150e31056939ebb6d1e48aeee25d"


def method(source, signature):
    start = source.find("    " + signature)
    if start < 0:
        return ""
    return source[start:source.index("\n    }", start) + len("\n    }")]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher3", type=Path, help="root of the pinned upstream Launcher3 source")
    options = parser.parse_args()
    pinned = options.launcher3 / NATIVE
    assert subprocess.check_output(["git", "hash-object", pinned], text=True).strip() == BLOB
    with tempfile.TemporaryDirectory(prefix="mimikko-drawer-pin-") as tmp:
        work = Path(tmp)
        native = work / NATIVE
        native.parent.mkdir(parents=True)
        native.write_bytes(pinned.read_bytes())
        change = work / "delegate.patch"
        patch, = [part for part in re.split(r"(?=^diff --git )", (ROOT / "app/launcher3.patch").read_text(), flags=re.M)
                  if part.startswith(f"diff --git a/{NATIVE} ")]
        change.write_text(patch)
        subprocess.run(["git", "apply", "--unidiff-zero", "--whitespace=error", str(change)], cwd=work, check=True)
        source = native.read_text()
        start = source.index("        } else if (action == ADD_TO_WORKSPACE) {")
        end = source.index("        } else if (action == MOVE_TO_WORKSPACE) {", start)
        add = source[start:end].replace("        } else if", "        if", 1) + "        }"
        methods = "\n".join(method(source, signature) for signature in (
            "private boolean addDrawerAppToWorkspace(", "private boolean ownsDrawerPinPage(",
            "protected long findSpaceOnWorkspace(",
        ))
        test = work / "AccessibleDrawerPinProbe.java"
        test.write_text(Path(__file__).with_name("AccessibleDrawerPinProbe.java.in").read_text()
                        .replace("$ACTION", add).replace("$METHODS", methods))
        subprocess.run(["java", str(test)], cwd=work, check=True)


if __name__ == "__main__":
    main()
