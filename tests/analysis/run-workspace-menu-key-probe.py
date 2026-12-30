#!/usr/bin/env python3
"""Execute the actual Launcher.onKeyUp with synthetic native window and page owners."""
from pathlib import Path
import subprocess
import sys
import tempfile


def extract(source, signature, optional=False):
    start = source.find("    " + signature + " {")
    if optional and start < 0:
        return ""
    assert start >= 0, signature
    return source[start:source.index("\n    }", start) + len("\n    }")]


def run(native):
    launcher = (native / "Launcher.java").read_text()
    required = extract(launcher, "public boolean onKeyUp(int keyCode, KeyEvent event)")
    helpers = "\n".join(extract(launcher, name, optional=True) for name in (
        "private boolean canHandleWorkspaceMenuKey()",
        "private CellLayout menuKeyOverviewPage()",
        "public long companionScreenId()",
    ))
    topology = (Path(__file__).resolve().parents[2]
                / "app/src/main/java/com/android/launcher3/CompanionPageTopology.java").read_text()
    topology = topology[topology.index("final class CompanionPageTopology"):]
    template = Path(__file__).with_name("WorkspaceMenuKeyProbe.java.in").read_text()
    with tempfile.TemporaryDirectory(prefix="mimikko-workspace-menu-key-") as scratch:
        java_source = Path(scratch, "WorkspaceMenuKeyProbe.java")
        java_source.write_text(template.replace("@CALLBACKS@", required + "\n" + helpers)
                               .replace("@TOPOLOGY@", topology))
        subprocess.run(["java", str(java_source)], check=True, timeout=30)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-workspace-menu-key-probe.py patched/src/com/android/launcher3")
    run(Path(sys.argv[1]))
