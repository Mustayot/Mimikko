#!/usr/bin/env python3
"""Compile the exact Old Quick Menu model and exercise its six-slot journey."""
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3"
with tempfile.TemporaryDirectory(prefix="mimikko-old-menu-") as directory:
    probe = Path(directory, "OldQuickMenuProbe.java")
    probe.write_text(Path(__file__).with_name("OldQuickMenuProbe.java.in").read_text())
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", directory,
                    str(SOURCE / "OldQuickMenu.java"), str(SOURCE / "OldQuickMenuCatalog.java"), str(probe)],
                   check=True)
    subprocess.run(["java", "-cp", directory, "com.android.launcher3.OldQuickMenuProbe"], check=True)
