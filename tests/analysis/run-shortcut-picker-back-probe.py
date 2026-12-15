#!/usr/bin/env python3
"""Check the native Back bridge methods with ordinary synthetic dialog and key doubles."""
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
APP = HERE.parents[1] / "app/src/main/java/com/android/launcher3"
EDITOR = (APP / "HomeShortcutEditor.java").read_text(encoding="utf-8")
assert "setOnCancelListener" not in EDITOR, "a generic cancel must not commit an edited slot"
assert "ShortcutPickerBack.attach(owner, confirmedBack)" in EDITOR
assert ".setPositiveButton(android.R.string.ok, (owner, which) -> finishDraft(owner, offered))" in EDITOR
assert EDITOR.index("retirePickerBack();", EDITOR.index("private void closeChildren(")) < EDITOR.index(
    "previous.dismiss();", EDITOR.index("private void closeChildren("))
with tempfile.TemporaryDirectory(prefix="mimikko-shortcut-back-") as folder:
    root = Path(folder)
    files = {}
    bundle = (HERE / "ShortcutPickerBackProbe.java.in").read_text(encoding="utf-8")
    for part in bundle.split("\n// SOURCE ")[1:]:
        path, source = part.split("\n", 1)
        file = root / path
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_text(source, encoding="utf-8")
        files[path] = file
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                    str(APP / "ShortcutPickerBack.java"), *map(str, files.values())], check=True)
    subprocess.run(["java", "-cp", folder, "com.android.launcher3.ShortcutPickerBackProbe"], check=True)
