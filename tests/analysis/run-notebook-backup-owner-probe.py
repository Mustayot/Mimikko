#!/usr/bin/env python3
"""Synthetic host controls for the real Notes document and preview dispatch methods."""
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


def method(source, signature):
    start = source.index("    " + signature)
    tail = source.index("\n    }", start) + len("\n    }")
    return source[start:tail]


with tempfile.TemporaryDirectory(prefix="mimikko-notes-owner-") as folder:
    flow = (PLANNER / "NotebookBackupFlow.java").read_text()
    docs = (PLANNER / "NotebookBackupDocuments.java").read_text()
    desktop = (ROOT / "app/src/main/java/com/android/launcher3/DesktopTools.java").read_text()
    assert desktop.count("() -> PlannerActivity.openNotesBackup(this)") == 1
    assert "Intent.ACTION_OPEN_DOCUMENT" in flow
    for source in (flow, docs):
        assert "ACTION_CREATE_DOCUMENT" not in source and "FLAG_GRANT_WRITE_URI_PERMISSION" not in source
        assert "openOutputStream" not in source and "AutoCloseOutputStream" not in source
    assert 'openFileDescriptor(uri, "r", cancel)' in docs
    assert "takePersistableUriPermission" not in docs and "deleteDocument" not in docs
    source = Path(folder, "NotebookBackupOwnerProbe.java")
    probe = HERE / "NotebookBackupOwnerProbe.java.in"
    source.write_text(probe.read_text().replace("$DOCUMENT", method(docs, "static Uri selected("))
                      .replace("$ROUTE", "\n".join(method(flow, sig) for sig in
                                                  ("void result(", "private void showPreview(", "private void handoff("))), encoding="utf-8")
    names = ("NotebookArchive", "Notebook", "NoteDocument", "TodoDocument", "Reminder",
             "FolderIndex", "Roster", "Recurrence")
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                    *[str(PLANNER / (name + ".java")) for name in names], str(source)], check=True)
    subprocess.run(["java", "-cp", folder, "org.mimikko.launcher.planner.NotebookBackupOwnerProbe"], check=True)
