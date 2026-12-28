#!/usr/bin/env python3
"""Exercise the native package-removal UI callback on synthetic profile-specific rows."""
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]


def method(text, sig):
    start = text.index("    public void " + sig)
    return text[start:text.index("\n    }", start) + 6]


def main():
    native = Path(sys.argv[1]) / "src/com/android/launcher3"
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        source = (ROOT / "tests/analysis/WorkspacePackageRemoval.java.in").read_text()
        source = source.replace("$CALL", method((native / "Launcher.java").read_text(),
                                                "bindWorkspaceComponentsRemoved("))
        source = source.replace("$REMOVE", method((native / "Workspace.java").read_text(),
                                                  "removeItemsByMatcher("))
        check = work / "WorkspacePackageRemoval.java"
        check.write_text(source)
        subprocess.run(["java", str(check)], check=True, timeout=45)


if __name__ == "__main__":
    main()
