#!/usr/bin/env python3
"""Run the actual pinned Launcher Home-intent callback against native surface doubles."""
import argparse
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory


def method(source, name, optional=False):
    start = re.search(r"^    (?:(?:private|protected|public) )?[A-Za-z][^\n{]*? " + name + r"\(", source, re.M)
    if not start and optional:
        return ""
    assert start, name
    return source[start.start():source.index("\n    }", start.end()) + len("\n    }")]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("launcher", type=Path)
    args = parser.parse_args()
    source = args.launcher.read_text(encoding="utf-8")
    native = method(source, "onNewIntent") + "\n" + method(source, "canRetargetHomeIntent", True)
    probe = Path(__file__).with_name("HomeIntentReturnProbe.java.in").read_text(encoding="utf-8")
    with TemporaryDirectory(prefix="mimikko-home-return-") as scratch:
        path = Path(scratch) / "HomeIntentReturnProbe.java"
        path.write_text(probe.replace("/* NATIVE METHODS */", native), encoding="utf-8")
        subprocess.run(["java", str(path)], check=True)


if __name__ == "__main__":
    main()
