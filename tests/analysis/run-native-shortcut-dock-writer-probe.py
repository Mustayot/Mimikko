#!/usr/bin/env python3
"""Run the native M115 dock worker, writer, provider transaction and synthetic SQLite."""
from pathlib import Path
import argparse
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"


def method(source, signature):
    start = source.index(signature)
    depth = 0
    for i in range(source.index("{", start), len(source)):
        if source[i] == "{":
            depth += 1
        elif source[i] == "}":
            depth -= 1
            if depth == 0:
                return source[start:i + 1]
    raise ValueError(signature)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("native", type=Path, help="strictly patched native com/android/launcher3")
    parser.add_argument("sqlite_jdbc", type=Path, help="local pinned synthetic SQLite JDBC driver")
    args = parser.parse_args()
    native = args.native
    writer = (native / "model/ModelWriter.java").read_text()
    item = (native / "ItemInfo.java").read_text()
    provider = (native / "LauncherProvider.java").read_text()
    transaction = (native / "provider/LauncherDbUtils.java").read_text()
    data = (native / "model/BgDataModel.java").read_text()
    base = (native / "model/BaseModelUpdateTask.java").read_text()
    looper = (native / "util/LooperExecutor.java").read_text()
    profile = (native / "InvariantDeviceProfile.java").read_text()
    dock = (APP / "ShortcutDockDestination.java").read_text()
    task = (APP / "model/ManualShortcutDockTask.java").read_text()
    new_task = (APP / "model/ManualNewPageShortcutTask.java").read_text()
    page = (APP / "WidgetPinDestination.java").read_text()
    batch = (APP / "model/PlacementBatch.java").read_text()
    source = Path(__file__).with_name("NativeShortcutDockWriterProbe.java.in").read_text()
    parts = {
        "WRITER": "\n".join(method(writer, signature) for signature in (
            "private void updateItemInfoProps(", "public void addItemToDatabase(",
            "public boolean addConfirmedDockShortcut(", "public boolean addConfirmedPinOnNewPage("
        )).replace("com.android.launcher3.ConfirmedShortcutPin", "ConfirmedShortcutPin")
          .replace("com.android.launcher3.InvariantDeviceProfile", "InvariantDeviceProfile")
          .replace("com.android.launcher3.config.FeatureFlags", "FeatureFlags")
          .replace("com.android.launcher3.ConfirmedWidgetPin", "ConfirmedWidgetPin")
          .replace("org.mimikko.launcher.HomeChoice", "HomeChoice"),
        "ITEM": "\n".join(method(item, signature) for signature in (
            "public void writeToValues(", "public void onAddToDatabase("
        )),
        "PROVIDER": method(provider, "public ContentProviderResult[] applyBatch("),
        "TRANSACTION": method(transaction, "public static class SQLiteTransaction"),
        "MODEL_ADD": method(data, "public synchronized void addItem("),
        "BASE": "\n".join(method(base, signature) for signature in (
            "public void init(", "public final void run()", "public ModelWriter getModelWriter("
        )),
        "EXECUTOR": method(looper, "public void execute(Runnable runnable)"),
        "PROFILE": method(profile, "public int getAllAppsButtonRank()"),
        "DESTINATION": "\n".join(method(dock, signature) for signature in (
            "private ShortcutDockDestination(", "public boolean matches("
        )),
        "TASK": "static " + task[task.index("public final class ManualShortcutDockTask"):],
        "NEW_TASK": "static " + new_task[new_task.index("public final class ManualNewPageShortcutTask"):],
        "NEW_DESTINATION": "static " + page[page.index("public final class WidgetPinDestination"):],
        "BATCH": "static " + batch[batch.index("final class PlacementBatch"):],
    }
    for marker, code in parts.items():
        source = source.replace("$" + marker, code)
    with tempfile.TemporaryDirectory(prefix="mimikko-m115-dock-writer-") as tmp:
        test = Path(tmp) / "NativeShortcutDockWriterProbe.java"
        test.write_text(source)
        subprocess.run(["java", "-cp", str(args.sqlite_jdbc.resolve()), str(test)],
                       check=True, timeout=60)


if __name__ == "__main__":
    main()
