#!/usr/bin/env python3
"""Compile the exact Old Quick Menu model and exercise its six-slot journey."""
from pathlib import Path
import subprocess
import tempfile
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3"
attr = "{http://schemas.android.com/apk/res-auto}"
catalog = ET.parse(ROOT / "archived/decoded/res/xml/x.xml")
wallpaper = [row for row in catalog.getroot() if row.get(attr + "r1") == "wallpaper"]
assert len(wallpaper) == 1 and wallpaper[0].get(attr + "r3") == r"\@Router=/wallpaper/main"
assert wallpaper[0].get(attr + "r4") is None
assistant = [row for row in catalog.getroot() if row.get(attr + "r1") == "my_servant"]
assert len(assistant) == 1 and assistant[0].get(attr + "r3") == r"\@Router=/servant/my"
with tempfile.TemporaryDirectory(prefix="mimikko-old-menu-") as directory:
    probe = Path(directory, "OldQuickMenuProbe.java")
    probe.write_text(Path(__file__).with_name("OldQuickMenuProbe.java.in").read_text())
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", directory,
                    str(SOURCE / "OldQuickMenu.java"), str(SOURCE / "OldQuickMenuCatalog.java"), str(probe)],
                   check=True)
    subprocess.run(["java", "-cp", directory, "com.android.launcher3.OldQuickMenuProbe"], check=True)

# Native Back belongs to the nested picker. The negative action never calls the
# write-through model, and parent teardown revokes the retained picker owner.
dialog = (SOURCE / "HomeMenuDialog.java").read_text()
bridge = (SOURCE / "HomeOldQuickMenu.java").read_text()
workspace = (SOURCE / "WorkspaceMenu.java").read_text()
exchange = dialog.split("private void openOldExchange", 1)[1].split("\n    }", 1)[0]
assert ".setNegativeButton(android.R.string.cancel, null)" in exchange
assert "if (dialog != exchange || !oldMenuOwns(anchor)) return;" in exchange
assert "oldMenu.exchange(offer, offer.options.get(index))" in exchange
stop = dialog.split("protected void onStop()", 1)[1].split("\n    }", 1)[0]
assert stop.index("exchange = null;") < stop.index("oldExchange.dismiss();")
assert "return oldMenu.previewRows();" in dialog
assert "owner.oldMenu, owner.shortcuts" in workspace
assert "new HomeMenuDialog(home, oldMenu, shortcuts, direction)" in workspace
preview = bridge.split("BaseAdapter previewRows()", 1)[1].split("\n    }", 1)[0]
assert "return rowAdapter(rows(), true)" in preview
adapter = bridge.split("boolean readOnly, OldQuickMenuWheel wheel)", 1)[1].split("\n    }", 1)[0]
assert "setClickable(false)" in adapter and "setLongClickable(false)" in adapter
assert "setOnClickListener" not in adapter
assert "isEnabled(int position) { return !readOnly; }" in adapter
projection = bridge.split("OldQuickMenu<AppInfo> projection()", 1)[1]
assert "Process.myUserHandle().equals(app.user)" in projection
assert "app.componentName.equals(app.intent.getComponent())" in projection
assert "launchable.test" in bridge and "PlannerActivity.openRoster(home)" in bridge
print("OldQuickMenuProbe: real dialog/preview/owner source hooks passed")
