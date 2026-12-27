"""Execute the materialized pinned native receiver, shortcut query, and model accounting."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[2]


def method(source, marker):
    start = source.index(marker)
    depth = 0
    for idx in range(source.index("{", start), len(source)):
        depth += (source[idx] == "{") - (source[idx] == "}")
        if not depth:
            return source[start:idx + 1]
    raise ValueError(marker)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("native", type=Path, help="Launcher3 source directory after strict overlay")
    parser.add_argument("json_jar", type=Path, help="local org.json implementation jar")
    parser.add_argument("cases", nargs="*")
    args = parser.parse_args()
    native = args.native / "src/com/android/launcher3"
    app = ROOT / "app/src/main/java/com/android/launcher3"
    receiver = (native / "InstallShortcutReceiver.java").read_text(encoding="utf-8")
    queue = (app / "dragndrop/ClassicShortcutPinActivity.java").read_text(encoding="utf-8")
    queue_method, = re.findall(r"InstallShortcutReceiver\.(queue\w+)\(", queue)
    deep = (native / "shortcuts/DeepShortcutManager.java").read_text(encoding="utf-8")
    flags, = re.findall(r"FLAG_GET_ALL\s*=\s*([^;]+);", deep)
    full_query = "\n".join(method(deep, marker) for marker in (
        "public List<ShortcutInfoCompat> queryForFullDetails(",
        "public List<ShortcutInfoCompat> queryForPinnedShortcuts(",
        "private List<ShortcutInfoCompat> query(",
        "private List<String> extractIds(",
        "public void pinShortcut("))
    model = (native / "model/BgDataModel.java").read_text(encoding="utf-8")
    add_workspace = (native / "model/AddWorkspaceItemsTask.java").read_text(encoding="utf-8")
    guard = re.search(r"if \(item instanceof ConfirmedShortcutPin\b[^;]+continue;", add_workspace)
    pin_file = app / "ConfirmedShortcutPin.java"
    pin = pin_file.read_text(encoding="utf-8") if pin_file.exists() else ""
    template = (ROOT / "tests/analysis/NativeShortcutPinQueueProbe.java.in").read_text(encoding="utf-8")
    source = template.replace("$RECEIVER", "static " + receiver[receiver.index("public class "):])
    source = (source.replace("$ALL_FLAGS", flags.replace("ShortcutQuery.", "LauncherApps.ShortcutQuery."))
              .replace("$DEEP_METHODS", re.sub(r"\bShortcutInfo\b", "PlatformShortcut",
                                     full_query.replace("ShortcutQuery", "LauncherApps.ShortcutQuery")))
              .replace("$ADD_ITEM", method(model, "public synchronized void addItem("))
              .replace("$QUEUE_METHOD", queue_method)
              .replace("$FINAL_MODEL_FENCE", guard.group().replace("continue;", "return false;") if guard else "")
              .replace("$CONFIRMED_PIN", "static " + pin[pin.index("public final class "):]
                       .replace("android.content.pm.ShortcutInfo", "PlatformShortcut")
                       .replace("ShortcutQuery", "LauncherApps.ShortcutQuery") if pin else ""))
    causes = args.cases or ["disabled", "dynamic", "late-disabled", "late-dynamic", "wrong-profile",
                            "wrong-package", "wrong-id", "ambiguous", "denied", "locked",
                            "no-host", "package", "false-pinned-result", "wrong-persisted-profile",
                            "missing-persisted-profile", "unknown-persisted-profile", "malformed-origin",
                            "conflicting-origin", "valid", "before-write", "legacy"]
    with tempfile.TemporaryDirectory() as tmp:
        java = Path(tmp) / "NativeShortcutPinQueueProbe.java"
        java.write_text(source, encoding="utf-8")
        subprocess.run(["java", "-cp", str(args.json_jar), str(java), *causes], check=True, timeout=50)


if __name__ == "__main__":
    main()
