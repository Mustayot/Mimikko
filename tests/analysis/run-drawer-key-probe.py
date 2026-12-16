#!/usr/bin/env python3
"""Exercise the maintained drawer and Launcher keyboard boundaries with framework doubles."""
from pathlib import Path
import re
import subprocess
import sys
import tempfile


def method(source, name):
    start = re.search(rf"^    (?:private|public) boolean {name}\(", source, re.M)
    if start is None:
        start = re.search(rf"^    public void {name}\(", source, re.M)
    if start is None:
        raise ValueError(f"Production method missing: {name}")
    end = source.index("\n    }", start.end())
    return source[start.start():end + len("\n    }")]


def main(tree):
    source = (tree / "Launcher.java").read_text(encoding="utf-8")
    search = (tree / "allapps/search/AppsSearchContainerLayout.java").read_text(encoding="utf-8")
    template = Path(__file__).with_name("DrawerKeyProbe.java.in").read_text(encoding="utf-8")
    code = template.replace("$LAUNCHER_KEYS", "\n\n".join(
        method(source, name) for name in ("acceptFilter", "onKeyDown")))
    code = code.replace("$DRAWER_KEYS", method(search, "preDispatchKeyEvent"))
    with tempfile.TemporaryDirectory(prefix="mimikko-drawer-key-") as work:
        probe = Path(work) / "DrawerKeyProbe.java"
        probe.write_text(code, encoding="utf-8")
        subprocess.run(["java", str(probe)], check=True)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: run-drawer-key-probe.py path/to/patched/src/com/android/launcher3")
    main(Path(sys.argv[1]))
