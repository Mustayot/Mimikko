#!/usr/bin/env python3
"""Run the actual managed Notes file code on an isolated synthetic filesystem."""
from pathlib import Path
import runpy
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
NAMES = ("NotebookBackupFiles", "NotebookArchive", "Notebook", "NoteDocument", "TodoDocument",
         "Reminder", "FolderIndex", "Roster", "Recurrence", "NotebookBackupHandoff")

with tempfile.TemporaryDirectory(prefix="mimikko-notes-files-") as folder:
    source = Path(folder, "NotebookBackupFilesProbe.java")
    source.write_text((HERE / "NotebookBackupFilesProbe.java.in").read_text(), encoding="utf-8")
    # The held tree must not silently skip this regression because the managed file owner is absent.
    assert (PLANNER / "NotebookBackupFiles.java").is_file(), "No app-private managed Notes export"
    # Reuse the existing URI/chooser doubles. No Android app or recipient is contacted.
    android = runpy.run_path(str(ROOT / "tests/ci/test_backup_shelf_actions.py"))["DOUBLES"]
    android = {name: android[name] for name in ("Context.java", "Uri.java", "Intent.java", "ClipData.java",
                                                "FileProvider.java")}
    android["Context.java"] = android["Context.java"].replace(
        "public class Context {", """public class Context {
            private final java.io.File cache;
            public Context(java.io.File cache) { this.cache = cache; }
            public java.io.File getCacheDir() { return cache; }
            public String getPackageName() { return "org.mimikko.synthetic"; }
        """)
    android["BackupShareProvider.java"] = """package com.android.launcher3;
        public class BackupShareProvider extends android.support.v4.content.FileProvider { }"""
    android["R.java"] = """package com.android.launcher3;
        public final class R { public static class string { public static final int notes_backup_share = 1; } }"""
    doubles = []
    for name, content in android.items():
        stub = Path(folder, name)
        stub.write_text(content, encoding="utf-8")
        doubles.append(str(stub))
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-encoding", "UTF-8", "-d", folder,
                    *[str(PLANNER / (name + ".java")) for name in NAMES], str(source), *doubles], check=True)
    subprocess.run(["java", "-cp", folder, "org.mimikko.launcher.planner.NotebookBackupFilesProbe", folder], check=True)
