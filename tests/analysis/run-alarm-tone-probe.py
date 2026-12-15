#!/usr/bin/env python3
"""Exercise the real alert mode and active form's parsed document result."""
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[2]
here = Path(__file__).parent
source = root / "app/src/main/java/org/mimikko/launcher/planner"
with tempfile.TemporaryDirectory(prefix="mimikko-alarm-tone-") as temp:
    work = Path(temp)
    probe = work / "AlarmToneProbe.java"
    probe.write_text((here / "AlarmToneProbe.java.in").read_text(encoding="utf-8"), encoding="utf-8")
    text = (source / "AlarmToneEditor.java").read_text(encoding="utf-8")
    methods = []
    for signature in ("void result(", "private AlarmTone read("):
        start = text.index("    " + signature)
        end = text.index("\n    }", start) + len("\n    }")
        methods.append(text[start:end])
    document = work / "AlarmToneDocumentProbe.java"
    document.write_text((here / "AlarmToneDocumentProbe.java.in").read_text(encoding="utf-8")
                        .replace("$BINDINGS", "\n\n".join(methods)), encoding="utf-8")
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temp,
                    str(source / "AlarmTone.java"), str(probe), str(document)], check=True)
    for name in ("AlarmToneProbe", "AlarmToneDocumentProbe"):
        subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.planner." + name], check=True)
