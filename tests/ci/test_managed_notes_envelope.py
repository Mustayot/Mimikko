"""Bounded maintained local format; synthetic data and production codecs, never device data."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java"
DESKTOP = JAVA / "com/android/launcher3"
PLANNER = JAVA / "org/mimikko/launcher/planner"


class ManagedNotesEnvelopeTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_all_scopes_and_private_format_boundary(self):
        with tempfile.TemporaryDirectory() as work:
            fixtures = []
            for name in ("ManagedNotesFixture", "ManagedNotesEnvelopeProbe"):
                path = Path(work) / (name + ".java")
                path.write_bytes((ROOT / "tests/analysis" / (name + ".java.in")).read_bytes())
                fixtures.append(path)
            subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work,
                 *(DESKTOP / (name + ".java") for name in ("WallpaperImageFormat", "DesktopSnapshot", "ManagedBackupCopy")),
                 *(PLANNER / (name + ".java") for name in (
                     "NotebookArchive", "ManagedNotesArchive", "Notebook", "FolderIndex",
                     "NoteDocument", "TodoDocument", "Reminder", "Roster", "Recurrence")),
                 *fixtures], check=True)
            subprocess.run(["java", "-cp", work, "com.android.launcher3.ManagedNotesEnvelopeProbe"],
                           check=True)
