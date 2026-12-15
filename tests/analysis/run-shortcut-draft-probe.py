#!/usr/bin/env python3
"""Compile the New shortcut choice transaction without Android or a launcher database."""
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3"
with tempfile.TemporaryDirectory(prefix="mimikko-shortcut-draft-") as folder:
    probe = Path(folder, "ShortcutDraftProbe.java")
    probe.write_text(Path(__file__).with_name("ShortcutDraftProbe.java.in").read_text())
    inputs = [SOURCE / (name + ".java") for name in
              ("ShortcutDraft", "ShortcutProjection", "ShortcutPresets", "ShortcutSelection")]
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                    *map(str, inputs), str(probe)], check=True)
    subprocess.run(["java", "-cp", folder, "com.android.launcher3.ShortcutDraftProbe"], check=True)

editor = (SOURCE / "HomeShortcutEditor.java").read_text()
grid = (SOURCE / "ShortcutDragGrid.java").read_text()
pool = (SOURCE / "HomeShortcutPool.java").read_text()
host = (SOURCE / "HomeMenuDialog.java").read_text()

stage = editor.split(".setSingleChoiceItems(names, checked,", 1)[1].split(".create();", 1)[0]
clicked = stage.split(".setNegativeButton", 1)[0]
assert "offered.stage(" in clicked and "pool.finish(" not in clicked and "dismiss()" not in clicked
assert ".setNegativeButton(android.R.string.cancel, null)" in stage
assert ".setPositiveButton(android.R.string.ok, (owner, which) -> finishDraft(owner, offered))" in stage
assert "dialog.setCanceledOnTouchOutside(false);" in editor
assert "showPicker(dialog, () -> finishDraft(dialog, offered));" in editor
assert "setOnCancelListener" not in editor
finish = editor.split("private void finishDraft(", 1)[1].split("\n    }", 1)[0]
assert finish.index("owner != picker") < finish.index("pool.finish(offered)")
assert finish.index("draft = null;") < finish.index("pool.finish(offered)")
close = editor.split("private void closeChildren()", 1)[1].split("\n    }", 1)[0]
assert close.index("draft.cancel()") < close.index("previous.dismiss()")
assert close.index("picker = null;") < close.index("previous.dismiss()")
assert "return rows.size() + (add == null ? 0 : 1);" in grid
assert "validPosition(to)" in grid and "position < rows.size()" in grid
assert "result == ShortcutDraft.Result.SAVED) save(state);" in pool
assert "this::openEditorSettings" in host and "previewRows(selected, prefs.showsLabels()" in host
print("ShortcutDraftProbe: New editor preview, return/cancel, virtual Add, and settings ownership passed")
