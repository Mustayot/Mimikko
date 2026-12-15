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
