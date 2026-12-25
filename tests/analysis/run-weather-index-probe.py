#!/usr/bin/env python3
"""Compile the M309 catalog; optionally exercise the verified frozen DB, never export it."""
import argparse
import hashlib
import re
from pathlib import Path
import sqlite3
import subprocess
import tempfile

ASSISTANT = Path("app/src/main/java/org/mimikko/launcher/assistant")
INDEX = "archived/decoded/assets/china_cities.db"
DIGEST = "4300e196d13a6e13805ab11e67eb484e4d95362f2ab153491e0f57eda45c358d"

def method(text, signature):
    start = text.index("    " + signature)
    line_end = text.index("\n", start)
    end = line_end if text[start:line_end].endswith(" }") else text.index("\n    }", start) + len("\n    }")
    return text[start:end]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--original", action="store_true", help="require original index evidence")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="mimikko-m309-") as work:
        folder = Path(work)
        probe = folder / "WeatherIndexProbe.java"
        probe.write_text(Path(__file__).with_name("WeatherIndexProbe.java.in").read_text())
        view = (ASSISTANT / "WeatherCityBrowser.java").read_text()
        rail = (ASSISTANT / "WeatherCityRail.java").read_text()
        touch = rail[rail.index("    @Override public boolean onTouchEvent("):]
        touch = touch[:touch.index("    @Override public void onWindowFocusChanged")].replace("@Override ", "")
        asset = (ASSISTANT / "WeatherCityAsset.java").read_text()
        modelled = [method(view, signature) for signature in ("void updateIndex(", "void close(",
                    "private void choose(", "private void scrub(", "private void updateNavigation(",
                    "private void jump(", "private boolean browsing()", "private void renderQuery()")]
        visit = view[view.index("    static final class Visit {"):view.index("    void updateIndex(")]
        modelled.append(visit.replace("Visit(WeatherCityBrowser owner)", "Visit(WeatherBrowserProbe owner)"))
        pinned = re.findall(r"^    private static final .* (?:SHA256|SIZE) = .*;$", asset, re.M)
        assert len(pinned) == 2 and DIGEST in "\n".join(pinned)
        browser = folder / "WeatherBrowserProbe.java"
        browser.write_text(Path(__file__).with_name("WeatherBrowserProbe.java.in").read_text()
                           .replace("$TOUCH", touch)
                           .replace("$BROWSER", "\n".join(modelled))
                           .replace("$ASSET", "\n".join(pinned)
                                    + "\n" + method(asset, "private static boolean copyQualified(")))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work, *(str(ASSISTANT / filename) for filename in
                       ("WeatherCities.java", "WeatherCityIndex.java", "WeatherCityProjection.java")), str(probe), str(browser)], check=True)
        cmd = ["java", "-cp", work, "org.mimikko.launcher.assistant.WeatherIndexProbe"]
        ui = ["java", "-cp", work, "org.mimikko.launcher.assistant.WeatherBrowserProbe"]
        if args.original:
            raw = subprocess.check_output(["git", "--no-lazy-fetch", "show", "HEAD:" + INDEX])
            assert len(raw) == 13312 and hashlib.sha256(raw).hexdigest() == DIGEST
            output = folder / "qualified-records.tsv"
            with sqlite3.connect(":memory:") as database:
                database.deserialize(raw)
                records = database.execute("SELECT name, pinyin FROM city ORDER BY id").fetchall()
                output.write_text("".join(f"{name}\t{pinyin}\n" for name, pinyin in records))
            cmd.append(str(output))
            asset_copy = folder / "test-only-city-table.db"
            asset_copy.write_bytes(raw)
            ui.extend([str(asset_copy), str(output)])
        subprocess.run(cmd, check=True)
        subprocess.run(ui, check=True)


if __name__ == "__main__":
    main()
