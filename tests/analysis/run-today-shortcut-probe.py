#!/usr/bin/env python3
"""Exercise the real New shortcut catalog, wrapped capacity, and staged edit."""
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
APP = HERE.parents[1] / "app/src/main/java/com/android/launcher3"
with tempfile.TemporaryDirectory(prefix="mimikko-today-shortcut-") as folder:
    target = Path(folder, "TodayShortcutProbe.java")
    target.write_text(HERE.joinpath("TodayShortcutProbe.java.in").read_text())
    inputs = [APP / f"{name}.java" for name in
              ("ShortcutDraft", "ShortcutProjection", "ShortcutPresets", "ShortcutSelection")]
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                    target, *inputs], check=True, timeout=30)
    subprocess.run(["java", "-cp", folder, "com.android.launcher3.TodayShortcutProbe"],
                   check=True, timeout=30)
