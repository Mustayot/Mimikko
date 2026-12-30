"""Synthetic ownership peers, exact Planner gates, and the real bounded Notes codec."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


class ManagedNotesOwnerTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_review_lease_lock_revision_and_one_use_dispatch(self):
        exact = (PLANNER / "Planner.java").read_text(encoding="utf-8")
        methods = exact[exact.index("    static final class NotesExportBlocked"):
                        exact.index("    private static boolean noteKind")]
        with tempfile.TemporaryDirectory() as work:
            fixture = Path(work) / "ManagedNotesOwnerProbe.java"
            fixture.write_text((ROOT / "tests/analysis/ManagedNotesOwnerProbe.java.in")
                               .read_text(encoding="utf-8").replace("$PLANNER_METHODS", methods),
                               encoding="utf-8")
            context = Path(work) / "Context.java"
            context.write_text("package android.content; public final class Context {}")
            subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work,
                 *(PLANNER / (name + ".java") for name in (
                     "ManagedNotesBackup", "ManagedNotesArchive", "NotebookBackupFiles",
                     "NotebookLockIndex", "NotebookArchive", "Notebook", "FolderIndex",
                     "NoteDocument", "TodoDocument", "Reminder", "Roster", "Recurrence")),
                 fixture, context], check=True)
            subprocess.run(["java", "-cp", work, "org.mimikko.launcher.planner.ManagedNotesOwnerProbe"],
                           check=True)
