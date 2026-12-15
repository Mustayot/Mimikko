#!/usr/bin/env python3
"""Run real M309 selection/clear/retirement methods against isolated Java view doubles."""
from pathlib import Path
import subprocess
import tempfile

ASSISTANT = Path("app/src/main/java/org/mimikko/launcher/assistant")

def method(text, signature):
    start = text.index("    " + signature + " {\n")
    return text[start:text.index("\n    }", start) + len("\n    }")]

def main():
    source = (ASSISTANT / "WeatherSettingsEntry.java").read_text()
    signatures = (
        "private boolean attachedHome()", "private static boolean windowOwnsInput(AlertDialog window)",
        "private WeatherCities selected()", "private void clearSelection(AlertDialog owner)",
        "private void choose(AlertDialog parent, AlertDialog child, WeatherCities city)", "private void close()",
    )
    template = Path(__file__).with_name("WeatherOwnerProbe.java.in").read_text()
    with tempfile.TemporaryDirectory(prefix="mimikko-weather-owner-") as directory:
        probe = Path(directory, "WeatherOwnerProbe.java")
        probe.write_text(template.replace("$METHODS", "\n\n".join(method(source, x) for x in signatures)))
        subprocess.run(["java", str(probe)], check=True)
    mount = (ASSISTANT / "ServiceCards.java").read_text()
    assert mount.index("new WeatherSettingsEntry(launcher, page)") < mount.index("if (!development)")
    assert "weatherSettings.dispose();" in method(mount, "public void dispose()")
    print("M309 mount verified outside the development deck, with Services-owned disposal")

if __name__ == "__main__":
    main()
