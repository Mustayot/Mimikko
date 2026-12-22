#!/usr/bin/env python3
"""Execute the patched native Back callback against controlled Workspace bindings."""
from pathlib import Path
import subprocess
import sys
import tempfile


def method(file, signature, optional=False):
    source = file.read_text()
    start = source.find("    " + signature + " {")
    if start < 0 and optional:
        return ""
    assert start >= 0, signature
    return source[start:source.index("\n    }", start) + 6]


def run(native):
    template = Path(__file__).with_name("WorkspaceBackAnchorProbe.java.in").read_text()
    callback = method(native / "Launcher.java", "public void onBackPressed()")
    anchor = "\n".join(method(native / "Workspace.java", s, True) for s in
                       ("void snapToClassicBackAnchor()", "private boolean boundBackPage(int index)"))
    probe = template.replace("@CALLBACK@", callback).replace("@ANCHOR@", anchor)
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp, "WorkspaceBackAnchorProbe.java")
        path.write_text(probe)
        subprocess.run(["java", str(path)], check=True, timeout=30)


if __name__ == "__main__":
    run(Path(sys.argv[1]))
