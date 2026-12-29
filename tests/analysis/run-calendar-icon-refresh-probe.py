#!/usr/bin/env python3
"""Run patched calendar dispatch and Launcher binding with Android/model doubles."""
import argparse
from pathlib import Path
import subprocess
import tempfile

FIXTURE = Path(__file__).with_name("CalendarIconRefreshProbe.java.in")


def extract(path, signatures):
    text = path.read_text(encoding="utf-8")
    result = []
    for signature in signatures:
        start = text.index("    " + signature)
        end = text.index("\n    }", start) + len("\n    }")
        result.append(text[start:end])
    return "\n\n".join(result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="Applied Launcher3 src/com/android/launcher3 directory")
    args = parser.parse_args()
    blocks = {
        "CACHE": ("IconCache.java", [
            "private boolean isPersonalAppComponent(",
            "private synchronized void evictPersonalIconPackEntries(",
            "String localIconPackSelection(",
            "void onLocalIconPackDateChanged(",
            "private void reloadLocalIcons(",
            "public synchronized void remove(ComponentName",
        ]),
        "MODEL": ("LauncherModel.java", [
            "public void onReceive(Context",
            "public void forceReload(",
            "public void startLoaderFromBackground(",
            "public void onPackageIconsUpdated(",
        ]),
        "BINDING": ("Launcher.java", ["public void startBinding() {"]),
        "TASK": ("model/CacheDataUpdatedTask.java", [
            "public void execute(LauncherAppState",
            "public boolean isValidShortcut(",
        ]),
    }
    java = FIXTURE.read_text(encoding="utf-8")
    for marker, (name, signatures) in blocks.items():
        java = java.replace("$" + marker, extract(args.source / name, signatures))
    with tempfile.TemporaryDirectory() as temp:
        path = Path(temp) / "CalendarIconRefreshProbe.java"
        path.write_text(java, encoding="utf-8")
        subprocess.run(["java", str(path)], check=True, timeout=30)


if __name__ == "__main__":
    main()
