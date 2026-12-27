#!/usr/bin/env python3
"""Exercise the native long-press, tap and reorder admission callbacks."""
from pathlib import Path
import subprocess
import sys
import tempfile


def extract(source, signature, required=True):
    start = source.find(f"    {signature} {{")
    if start < 0:
        if not required:
            return ""
        raise ValueError(f"Missing native method: {signature}")
    return source[start:source.index("\n    }", start) + len("\n    }")]


def run(native, modes):
    launcher = (native / "Launcher.java").read_text()
    paged = (native / "PagedView.java").read_text()
    methods = "\n".join(extract(launcher, signature) for signature in (
        "public void onClick(View v)", "public boolean onLongClick(View v)",
        "private boolean canUseOverview()", "private boolean canActivateOverviewHeader()",
        "boolean canOpenHomeMenu()", "boolean isHomeWorkspaceReady()",
    ))
    methods += "\n" + "\n".join(extract(launcher, signature, required=False) for signature in (
        "private int overviewInputPage(View source)", "private boolean ownsOverviewInput(View source)",
        "private boolean openOverviewFromLongPress(View source, boolean ignore)",
    ))
    native_reorder = extract(paged, "public boolean startReordering(View v)")
    template = Path(__file__).with_name("OverviewInputOwnerProbe.java.in").read_text()
    with tempfile.TemporaryDirectory(prefix="mimikko-overview-input-") as scratch:
        source = Path(scratch) / "OverviewInputOwnerProbe.java"
        source.write_text(template.replace("$CALLBACKS", methods).replace("$REORDER", native_reorder))
        subprocess.run(["java", str(source), *modes], check=True, timeout=30)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        raise SystemExit("usage: run-overview-input-owner-probe.py patched/src/com/android/launcher3 [case...]")
    run(Path(sys.argv[1]), sys.argv[2:])
