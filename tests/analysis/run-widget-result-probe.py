#!/usr/bin/env python3
"""Exercise the actual maintained Launcher widget result boundary without Android hardware.

Pass Launcher.java from a Launcher3 tree with app/launcher3.patch already applied.
"""
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]


def method(text, name, access):
    start = re.search(rf"^    {access} [^\n]*\b{name}\(", text, re.M)
    if not start:
        raise ValueError(f"Production method missing: {name}")
    # Production class members close at exactly four spaces. Nested blocks are indented.
    end = text.index("\n    }", start.end())
    return text[start.start():end + len("\n    }")]


def main(launcher):
    launcher = Path(launcher).read_text()
    hosted = (ROOT / "app/src/main/java/com/android/launcher3/HostedWidgets.java").read_text()
    source = Path(__file__).with_name("WidgetResultProbe.java.in").read_text()
    launcher_methods = "\n\n".join(method(launcher, name, access) for name, access in (
        ("handleActivityResult", "private"), ("restoreState", "private"),
        ("onSaveInstanceState", "protected"), ("finishBindingItems", "public"),
        ("setWaitingForResult", "public"), ("setWorkspaceLoading", "private"),
    ))
    try:
        # The old image lacks this member; its tests must fail at behavior, not compilation.
        snapshot = method(hosted, "snapshotResult", "static")
    except ValueError:
        snapshot = ""
    source = (source.replace("$LAUNCHER_METHODS", launcher_methods)
              .replace("$RESULT_SNAPSHOT", snapshot)
              .replace("$RESULT_HANDLES", method(hosted, "handles", "static")))
    java = shutil.which("java")
    with tempfile.TemporaryDirectory(prefix="mimikko-widget-result-") as tmp:
        path = Path(tmp) / "WidgetResultProbe.java"
        path.write_text(source)
        subprocess.run([java, str(path)], check=True)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-widget-result-probe.py path/to/patched/Launcher.java")
    main(sys.argv[1])
