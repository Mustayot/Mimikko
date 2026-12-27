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

choice = (SOURCE / "ShortcutChoiceGrid.java").read_text()
assert "new ShortcutSpanGrid(context)" in choice and "view.getTag() != item" in choice
assert "draft.exchange(index, item)" in choice and "pool.finish(" not in choice and "dismiss()" not in choice
assert "cancel.setOnClickListener(v -> finishDraft(offered, false))" in editor
assert "setOnClickListener(v -> finishDraft(offered, true))" in editor
assert "panel.setCanceledOnTouchOutside(false);" in editor
assert "ShortcutPickerBack.attach(panel, () -> ownsDraft(offered)," in editor
assert "owns.getAsBoolean()" in choice and "transition.swap(outgoing, edit, false" in editor
assert "ShortcutPickerBack.attach(panel, this::exitEdit)" in editor
assert "normal.setVisibility(View.GONE)" in host and "normal.setVisibility(View.VISIBLE)" in host
assert "container.addView(incoming" in editor and "container.removeView(choices)" in editor
assert "setOnCancelListener" not in editor
finish = editor.split("private void finishDraft(", 1)[1].split("\n    }", 1)[0]
assert finish.index("!ownsDraft(offered)") < finish.index("pool.finish(offered)")
assert "offered.cancel();" in finish and "showEdit();" in finish
assert finish.index("draft = null;") < finish.index("pool.finish(offered)")
close = editor.split("void close()", 1)[1].split("\n    }", 1)[0]
assert close.index("draft.cancel()") < close.index("previous.dismiss()")
assert close.index("picker = null;") < close.index("previous.dismiss()")
assert "return rows.size() + (showAdd ? 1 : 0);" in grid
assert "showAdd = add != null && offer.hasAdd(rows);" in grid
assert "current == rows.size() && showAdd && add != null" in grid
assert "if (closed || awaitingRefresh || drag != null) return;" in grid
assert "tiles.notifyItemInserted(rows.size());" in grid and "tiles.notifyItemRemoved(rows.size());" in grid
assert "validPosition(to)" in grid and "position < rows.size()" in grid
assert "result == ShortcutDraft.Result.SAVED) save(state);" in pool
assert "this::openEditorSettings" in host and "previewRows(selected, prefs.showsLabels()" in host
print("ShortcutDraftProbe: New editor preview, return/cancel, virtual Add, and settings ownership passed")
