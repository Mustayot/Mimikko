#!/usr/bin/env python3
"""Host checks for the real M309 city catalog and its persisted city keys."""
from pathlib import Path
import shutil
import subprocess
import tempfile

SOURCE = Path("app/src/main/java/org/mimikko/launcher/assistant/WeatherCities.java")
TEMPLATE = Path(__file__).with_name("WeatherCitiesProbe.java.in")

def main():
    with tempfile.TemporaryDirectory(prefix="mimikko-weather-city-") as directory:
        root = Path(directory)
        java = root / "WeatherCitiesProbe.java"
        shutil.copyfile(TEMPLATE, java)
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", str(root),
                        str(SOURCE), str(java)], check=True)
        subprocess.run(["java", "-cp", str(root), "org.mimikko.launcher.assistant.WeatherCitiesProbe"], check=True)

if __name__ == "__main__":
    main()
