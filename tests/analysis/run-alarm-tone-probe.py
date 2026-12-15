#!/usr/bin/env python3
"""Exercise the production Planner alert tone contract without Android or personal media."""
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[2]
with tempfile.TemporaryDirectory(prefix="mimikko-alarm-tone-") as temp:
    work = Path(temp)
    probe = work / "AlarmToneProbe.java"
    probe.write_text(Path(__file__).with_name("AlarmToneProbe.java.in").read_text(encoding="utf-8"),
                     encoding="utf-8")
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temp,
                    str(root / "app/src/main/java/org/mimikko/launcher/planner/AlarmTone.java"),
                    str(probe)], check=True)
    subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.planner.AlarmToneProbe"], check=True)
