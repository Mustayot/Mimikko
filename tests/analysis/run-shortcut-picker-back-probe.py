#!/usr/bin/env python3
"""Check the native Back bridge methods with ordinary synthetic dialog and key doubles."""
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
APP = HERE.parents[1] / "app/src/main/java/com/android/launcher3"
EDITOR = (APP / "HomeShortcutEditor.java").read_text(encoding="utf-8")
assert "setOnCancelListener" not in EDITOR, "a generic cancel must not commit an edited slot"
assert "ShortcutPickerBack.attach(panel, () -> ownsDraft(offered)," in EDITOR
assert "transition.swap(edit, incoming, true" in EDITOR
assert "transition.swap(outgoing, edit, false" in EDITOR
assert ".setOnClickListener(v -> finishDraft(offered, true))" in EDITOR
assert EDITOR.index("retirePickerBack();", EDITOR.index("void close(")) < EDITOR.index(
    "previous.dismiss();", EDITOR.index("void close("))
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
    methods = []
    for signature in ("private void showEdit()", "private void exitEdit()", "private boolean active()",
                      "private void openDraft(", "private boolean ownsDraft(", "private boolean windowFocused()",
                      "private void blockTransitInput(",
                      "private void finishDraft(", "private void retirePickerBack()", "void close()",
                      "boolean beforeTouch(", "void afterTouch(", "Runnable captureBackdrop()"):
        start = EDITOR.index("    " + signature)
        methods.append(EDITOR[start:EDITOR.index("\n    }", start) + 6])
    inline = (HERE / "ShortcutInlineProbe.java.in").read_text().replace("$METHODS", "\n".join(methods))
    files["inline"] = root / "ShortcutInlineProbe.java"
    files["inline"].write_text(inline)
    for name in ("ShortcutDraft", "ShortcutPresets", "ShortcutSelection", "ShortcutProjection",
                 "ShortcutPoolTransition"):
        files[name] = APP / (name + ".java")
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                    str(APP / "ShortcutPickerBack.java"), *map(str, files.values())], check=True)
    subprocess.run(["java", "-cp", folder, "com.android.launcher3.ShortcutPickerBackProbe"], check=True)
    subprocess.run(["java", "-cp", folder, "com.android.launcher3.ShortcutInlineProbe"], check=True)
