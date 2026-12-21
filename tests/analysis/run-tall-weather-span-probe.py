#!/usr/bin/env python3
"""Exercise actual pinned LauncherAppWidgetProviderInfo sizing for the P8 Weather variants."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
PIN = "51722a312d590cd591ae53a87dcf13c113e8407d"
NATIVE = "src/com/android/launcher3/LauncherAppWidgetProviderInfo.java"
WEATHER = ROOT / "app/src/main/java/org/mimikko/launcher/assistant/WeatherClock.java"


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + 6]


def main():
    arg = argparse.ArgumentParser(description=__doc__)
    arg.add_argument("launcher3", type=Path)
    arg.add_argument("--patch", type=Path, default=ROOT / "app/launcher3.patch")
    arg.add_argument("--clock", type=Path, default=WEATHER)
    opts = arg.parse_args()
    with tempfile.TemporaryDirectory(prefix="mimikko-tall-weather-span-") as work:
        root = Path(work)
        destination = root / NATIVE
        destination.parent.mkdir(parents=True)
        destination.write_bytes(subprocess.check_output(
            ["git", "-C", str(opts.launcher3), "show", f"{PIN}:{NATIVE}"]))
        text, = [part for part in re.split(r"(?=^diff --git )", opts.patch.read_text(), flags=re.M)
                 if part.startswith(f"diff --git a/{NATIVE} ")]
        patch = root / "provider.patch"
        patch.write_text(text)
        for flags in (("--check",), (), ("-R", "--check")):
            subprocess.run(["git", "apply", "--unidiff-zero", *flags, str(patch)], cwd=root, check=True)
        controls = (ROOT / "tests/analysis/TallWeatherSpanProbe.java.in").read_text()
        clock = opts.clock.read_text()
        controls = controls.replace("$SPANS", method(destination.read_text(), "public void initSpans("))
        signatures = (("private static Form providerForm(", "public static int fixedProviderSpanX(")
                      if "public static int fixedProviderSpanX(" in clock
                      else ("public static boolean isTallProvider(",))
        registry = "\n".join(method(clock, signature) for signature in signatures)
        controls = controls.replace("$EXACT_PROVIDER", registry)
        form = method(clock, "private enum Form").replace("SharedPreferences store", "Object store")
        controls = controls.replace("$FORM", form)
        candidate = root / "TallWeatherSpanProbe.java"
        candidate.write_text(controls)
        subprocess.run(["java", candidate], cwd=root, check=True)


if __name__ == "__main__":
    main()
