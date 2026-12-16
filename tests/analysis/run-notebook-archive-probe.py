#!/usr/bin/env python3
"""Compile and run the Notes-only archive codec using synthetic data and no Android."""
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
with tempfile.TemporaryDirectory(prefix="mimikko-notes-backup-") as folder:
    source = Path(folder, "NotebookArchiveProbe.java")
    source.write_text(Path(__file__).with_name("NotebookArchiveProbe.java.in").read_text(), encoding="utf-8")
    names = ("NotebookArchive", "NoteDocument", "TodoDocument", "Notebook",
             "Reminder", "Roster", "Recurrence", "FolderIndex")
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                    *[str(PLANNER / (name + ".java")) for name in names], str(source)], check=True)
    subprocess.run(["java", "-cp", folder, "org.mimikko.launcher.planner.NotebookArchiveProbe"], check=True)
