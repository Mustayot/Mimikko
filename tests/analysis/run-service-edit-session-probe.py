#!/usr/bin/env python3
"""Run the real M147 editor transaction on host Java, without data or Android."""
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/org/mimikko/launcher/assistant"

with tempfile.TemporaryDirectory(prefix="mimikko-service-edit-") as folder:
    probe = Path(folder, "ServiceEditSessionProbe.java")
    probe.write_text(Path(__file__).with_name("ServiceEditSessionProbe.java.in").read_text())
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", folder,
                    str(APP / "ServiceGrid.java"), str(APP / "ServiceEditSession.java"), str(probe)],
                   check=True)
    subprocess.run(["java", "-cp", folder, "org.mimikko.launcher.assistant.ServiceEditSessionProbe"],
                   check=True)
