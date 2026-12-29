#!/usr/bin/env python3
"""Run the pinned API 35 scroll-state path with the normal Duty roster layout."""
from argparse import ArgumentParser
import hashlib
from pathlib import Path
import subprocess
import tempfile
from xml.etree import ElementTree as ET

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
APP = ROOT / "app/src/main"
A = "{http://schemas.android.com/apk/res/android}"
# Public AOSP frameworks/base tag android-15.0.0_r1, after Gitiles base64 decoding.
HASHES = {
    "View.java": "66c6b9875036a782bf07508cbca5cfc69df794f8b38f1d996874f79ebff995e7",
    "ScrollView.java": "85c12b5bbfbcc58890f02196538b5458533593516e6913bec7dafd969a500bdc",
}


def source(name, folder):
    data = (folder / name).read_bytes()
    if hashlib.sha256(data).hexdigest() != HASHES[name]:
        raise ValueError(f"wrong AOSP source for {name}; use android-15.0.0_r1")
    return data.decode()


def methods(text, *starts):
    extracted = []
    for start in starts:
        lo = text.index("    " + start)
        hi = text.index("\n    }", lo) + len("\n    }")
        extracted.append(text[lo:hi])
    return "\n\n".join(extracted)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("framework", type=Path, help="Directory with exact View.java and ScrollView.java")
    args = parser.parse_args()
    owner = (APP / "java/org/mimikko/launcher/planner/PlannerActivity.java").read_text()
    if "setContentView(R.layout.roster_home)" not in owner:
        raise AssertionError("the normal Duty roster no longer inflates roster_home")
    if "onRestoreInstanceState(" in owner:
        raise AssertionError("recheck the Activity's new saved-state restoration override")
    layout = ET.parse(APP / "res/layout/roster_home.xml").getroot()
    scrolls = list(layout.iter("ScrollView"))
    if len(scrolls) != 1 or scrolls[0][0].get(A + "id") != "@+id/roster_entries":
        raise AssertionError("not the live Duty roster list")
    view_id = scrolls[0].get(A + "id")
    if view_id is not None and len(layout.findall(f".//*[@{A}id='{view_id}']")) != 1:
        raise AssertionError("the scroll owner does not have a unique ID")
    view = source("View.java", args.framework)
    scroll = source("ScrollView.java", args.framework)
    probe = (HERE / "RosterScrollStateProbe.java.in").read_text()
    probe = probe.replace("$OWNER", methods(owner, "@Override protected void onSaveInstanceState("))
    probe = probe.replace("$VIEW", methods(view, "protected void dispatchSaveInstanceState(",
                                           "protected void dispatchRestoreInstanceState("))
    probe = probe.replace("$SCROLL", methods(scroll, "protected void onRestoreInstanceState(",
                                             "protected Parcelable onSaveInstanceState(",
                                             "protected void onLayout("))
    with tempfile.TemporaryDirectory() as temp:
        path = Path(temp) / "RosterScrollStateProbe.java"
        path.write_text(probe)
        subprocess.run(["java", str(path), "1" if view_id else "-1"], check=True, timeout=30)


if __name__ == "__main__":
    main()
