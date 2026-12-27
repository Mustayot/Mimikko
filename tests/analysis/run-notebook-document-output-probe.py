#!/usr/bin/env python3
"""Actual M161 Notes output admissions against a synthetic system picker/provider."""
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + len("\n    }")]


def main():
    flow = (PLANNER / "NotebookBackupFlow.java").read_text()
    activity = (PLANNER / "PlannerActivity.java").read_text()
    assert "notesBackup.outputResult(request, result, data)" in activity, \
        "M161 Notes backup has no native CREATE_DOCUMENT result owner"
    assert "new NotebookBackupFlow.Page(this)" in activity and "new NotebookBackupFlow(this, backupPage," in activity
    assert "OnWindowVisibilityChangeListener" not in flow  # API 34; this route supports API 27.
    source = (PLANNER / "NotebookBackupOutput.java").read_text()
    assert "Intent.ACTION_CREATE_DOCUMENT" in source
    assert "takePersistableUriPermission" not in source and "deleteDocument" not in source
    reader = (PLANNER / "NotebookBackupDocuments.java").read_text()
    assert "AutoCloseOutputStream" not in reader and 'openFileDescriptor(uri, "r", cancel)' in reader
    with tempfile.TemporaryDirectory(prefix="mimikko-notes-file-output-") as folder:
        probe = Path(folder, "NotebookOutputProbe.java")
        template = (HERE / "NotebookOutputProbe.java.in").read_text()
        output = source[source.index("final class NotebookBackupOutput"):]
        methods = "\n".join(method(flow, signature) for signature in (
            "private void openOutputDocument(", "boolean outputResult(", "private void choose(",
            "private <T> void performOwned(OwnedAction<T> operation, Consumer<T> success, int failure)",
            "private <T> void performOwned(OwnedAction<T> operation, Consumer<T> success, int failure, boolean output)",
            "private boolean ready(", "void resume(", "void pause(", "void focusChanged(",
            "private void outputVisibilityChanged(", "private void outputDetached(", "private boolean liveOutput(",
            "private void retireOutput(", "private void drainOutput(", "private void retire(",
        ))
        work = method(flow, "private static final class Work {").replace("private static", "static", 1)
        receipt = method(flow, "private static final class OutputReceipt {").replace("private static", "static", 1)
        page = method(flow, "static final class Page extends LinearLayout {").replace("NotebookBackupFlow", "Screen")
        hooks = (
            ("notesBackup.resume();", "resume();"),
            ("notesBackup.pause();", "pause();"),
            ("notesBackup.focusChanged(hasFocus);", "focusChanged(focused);"),
        )
        resume, pause, focus = [call if owner in activity else "" for owner, call in hooks]
        planner = (PLANNER / "Planner.java").read_text()
        lock = method(planner, "synchronized void admitNotesDocument(").replace("java.io.IOException", "IOException")
        probe.write_text(template.replace("$OUTPUT", "static " + output).replace("$FLOW", methods)
                         .replace("$LOCK_OWNER", lock).replace("$WORK", work)
                         .replace("$RESUME_HOOK", resume).replace("$PAUSE_HOOK", pause)
                         .replace("$FOCUS_HOOK", focus).replace("$RECEIPT", receipt)
                         .replace("$PAGE", page))
        names = ("NotebookArchive", "Notebook", "NoteDocument", "TodoDocument", "Reminder",
                 "FolderIndex", "Roster", "Recurrence")
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                        *[str(PLANNER / (name + ".java")) for name in names], str(probe)], check=True)
        subprocess.run(["java", "-cp", folder, "org.mimikko.launcher.planner.NotebookOutputProbe"],
                       check=True)


if __name__ == "__main__":
    main()
