"""Observe L1 after Classic capture on the same isolated AVD. Never accept terms."""
from __future__ import annotations

import argparse
from enum import Enum
import json
from pathlib import Path
import re
import subprocess
import sys
from time import sleep, time_ns
from xml.etree import ElementTree as ET

import ci
import classic_parity as classic

BOUNDS = re.compile(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]")
COMPONENT = re.compile(r"([A-Za-z][A-Za-z0-9_.]+)/[A-Za-z0-9_.$]+")
PACKAGES = {"l1": "com.mimikko.mimikkoui", "candidate": "org.mimikko.launcher"}


class Screen(Enum):
    WELCOME = "welcome"
    AGREEMENT = "agreement"
    UNOBSERVABLE = "unobservable"


def root_for(xml, owner):
    root = ET.fromstring(xml)
    if root.tag != "hierarchy" or root.get("rotation") != "0" or len(root) != 1:
        return None
    window = root[0]
    return window if window.tag == "node" and window.get("package") == owner else None


def nav_box(node):
    """Recognize only ordinary enabled app controls in the documented lower nav band."""
    match = BOUNDS.fullmatch(node.get("bounds", ""))
    if node.get("enabled") != "true" or node.get("clickable") != "true" or not match:
        return None
    left, top, right, bottom = map(int, match.groups())
    if not (0 <= left < right <= 1080 and 1450 <= top < bottom <= 1920):
        return None
    if not (50 <= right - left <= 400 and 32 <= bottom - top <= 190):
        return None
    return ((left + right) // 2, (top + bottom) // 2)


def shape(xml):
    """Fixed flags only, never control names, labels, coordinates, images or free text."""
    package = PACKAGES["l1"]
    window = root_for(xml, package)
    if window is None:
        return "foreign-or-invalid"
    nodes = [n for n in window.iter("node") if n.get("package") == package]

    def identified(key):
        return [n for n in nodes if n.get("resource-id") == f"{package}:id/{key}"]

    # aej, e_, t6, af2, a26, c4, c5 in that order; 2 means ambiguous.
    counts = "".join(str(min(2, len(identified(key))))
                     for key in ("aej", "e_", "t6", "af2", "a26", "c4", "c5"))
    views = [n for n in nodes if n.get("class") == "android.webkit.WebView"]

    def nav_flags(key):
        match = identified(key)
        if len(match) != 1:
            return "000"
        n = match[0]
        return "".join("1" if b else "0" for b in
                       (n.get("enabled") == "true", n.get("clickable") == "true", nav_box(n)))

    flags = [bool(views), any(v in identified("af2") for v in views),
             any(len(v) > 0 for v in views), any(n.get("scrollable") == "true" for n in nodes)]
    web = "".join("1" if b else "0" for b in flags)
    return f"ids={counts} web={web} back={nav_flags('c4')} forward={nav_flags('c5')}"


def observe(xml):
    # Source: b0 (aej), ez (e_), er (af2, c4, c5); L1 static resource match is
    # recorded in docs/research/classic-reference.md. Require observed UI too.
    package = PACKAGES["l1"]
    window = root_for(xml, package)
    if window is None:
        return Screen.UNOBSERVABLE, None, None
    nodes = [node for node in window.iter("node") if node.get("package") == package]

    def by_id(name):
        return [n for n in nodes if n.get("resource-id") == f"{package}:id/{name}"]

    if len(by_id("aej")) != 1:
        return Screen.UNOBSERVABLE, None, None
    welcome, web, back, forward = map(by_id, ("e_", "af2", "c4", "c5"))
    if len(welcome) == 1 and not (web or back or forward):
        point = nav_box(welcome[0])
        label = label_for(welcome[0])
        if point and 420 <= point[0] <= 660 and not looks_like_consent(label):
            return Screen.WELCOME, point, None
    if (not welcome and len(web) == len(back) == len(forward) == 1
            and web[0].get("class") == "android.webkit.WebView"):
        left, right = nav_box(back[0]), nav_box(forward[0])
        if left and right and left[0] <= 350 and right[0] >= 730 and abs(left[1] - right[1]) <= 30:
            # Emit no agreement text. Absent a visible explicit signal, the forward
            # control is not assumed to be consent-free merely from its appearance.
            explicit = looks_like_consent(label_for(forward[0]))
            if not explicit:
                explicit = any(re.search(
                    r"点击.{0,12}下一步.{0,16}(?:同意|接受)|继续.{0,12}(?:即|视为).{0,12}同意"
                    r"|by (?:clicking|continuing).{0,48}you agree",
                    label_for(n), re.IGNORECASE)
                               for n in web[0].iter("node"))
            return Screen.AGREEMENT, None, "explicit-signal" if explicit else "onward-unconfirmed"
    return Screen.UNOBSERVABLE, None, None


def label_for(node):
    return " ".join((node.get("text", ""), node.get("content-desc", ""))).strip()


def looks_like_consent(label):
    return re.search(r"^(?:我已阅读并)?(?:我)?(?:同意|接受)|^(?:i\s+)?(?:accept|agree)\b",
                     label, re.IGNORECASE) is not None


def sample(device):
    # Use the normal accessibility API; no app data/permissions/state mutation.
    remote = f"/data/local/tmp/mimikko-paired-observation-{time_ns()}.xml"
    try:
        device.shell("uiautomator", "dump", remote)
        return device.run("exec-out", "cat", remote)
    finally:
        device.shell("rm", "-f", remote)


def settled(device, predicate, capture=sample, pause=sleep):
    prior = None
    for _ in range(5):
        observed = predicate(capture(device))
        if observed is not None and observed == prior:
            return observed
        prior = observed
        pause(0.4)
    return None


def fallback_package(report):
    match = re.fullmatch(r"([A-Za-z][A-Za-z0-9_.]+)/[A-Za-z0-9_.$]+",
                         report.strip().splitlines()[-1]) if report.strip() else None
    if not match:
        return None
    package = match.group(1)
    return package if package not in {"android", "com.android.settings", *PACKAGES.values()} else None


def home_package(device):
    return fallback_package(device.shell("cmd", "package", "resolve-activity", "--brief",
                                        "-a", "android.intent.action.MAIN",
                                        "-c", "android.intent.category.HOME"))


class Stage(Enum):
    CLASSIC_PROFILE = "classic-record-or-profile"
    WELCOME = "welcome-control"
    AGREEMENT = "agreement-observation"
    HOME = "normal-home-fallback"
    REENTRY = "warm-icon-reentry"
    AUTHORITY = "original-agreement-consent"


def report(stage):
    print(f"L1 BLOCKED {stage.value}", flush=True)


def observe_guide(device, track_record, capture=sample, pause=sleep, start=print):
    """Report only fixed results; no raw UI text, resource data or personal information."""
    phase = Stage.CLASSIC_PROFILE

    def ui_state(allowed):
        def choose(xml):
            if phase in (Stage.AGREEMENT, Stage.REENTRY):
                start("L1 SHAPE " + phase.value + " " + shape(xml))
            state, point, signal = observe(xml)
            return (state, point, signal) if state in allowed else None
        return settled(device, choose, capture, pause)

    def match_home(fallback):
        return settled(device, lambda xml: True if root_for(xml, fallback) is not None else None,
                       capture, pause) is True

    try:
        if device.profile() != track_record["profile"]:
            return phase
        device.installed("l1", classic.L1)
        start("L1 OBSERVED same-profile-classic-continuation")
        phase = Stage.WELCOME
        welcome = ui_state((Screen.WELCOME,))
        if welcome is None or welcome[1] is None:
            return phase
        start("L1 OBSERVED welcome")
        device.act(PACKAGES["l1"], ["tap", *welcome[1]])
        phase = Stage.AGREEMENT
        agreement = ui_state((Screen.AGREEMENT,))
        if agreement is None:
            return phase
        start("L1 OBSERVED agreement")
        start("L1 OBSERVED agreement-consent-" + agreement[2])
        # The agreement UI is real legal text. Do not advance, accept, or bypass it.
        phase = Stage.HOME
        fallback = home_package(device)
        if fallback is None:
            return phase
        device.shell("input", "keyevent", "KEYCODE_HOME")
        if home_package(device) != fallback or not match_home(fallback):
            return phase
        start("L1 OBSERVED original-fallback-home")
        phase = Stage.REENTRY
        device.act(PACKAGES["l1"], ["icon"])
        returned = ui_state((Screen.WELCOME, Screen.AGREEMENT))
        if returned is None or home_package(device) != fallback:
            return phase
        start("L1 OBSERVED warm-icon-" + returned[0].value)
        if device.profile() != track_record["profile"]:
            return Stage.CLASSIC_PROFILE
        return Stage.AUTHORITY
    except (OSError, subprocess.SubprocessError, ValueError, ET.ParseError, TimeoutError) as error:
        kind = ("xml" if isinstance(error, ET.ParseError) else
                "adb" if isinstance(error, subprocess.SubprocessError) else
                "value" if isinstance(error, ValueError) else "io")
        start("L1 CAPTURE blocked-" + kind)
        return phase


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--classic-record", type=Path, required=True)
    parser.add_argument("--isolated", action="store_true", required=True)
    args = parser.parse_args()
    try:
        plan = classic.load_plan((ci.ROOT / classic.PLAN).read_bytes())
        if plan["steps"] != [["icon"], ["back"], ["icon"], ["cold"]]:
            raise ValueError("Unexpected Classic approach")
        record = json.loads(args.classic_record.read_bytes())
        classic.validate_record(record, "l1", plan["steps"])
        stage = observe_guide(classic.Emulator(args.serial), record,
                              start=lambda label: print(label, flush=True))
    except (OSError, ValueError):
        stage = Stage.CLASSIC_PROFILE
    report(stage)
    print("L1 original first-run-to-M56 NOT ESTABLISHED", flush=True)
    return 2


if __name__ == "__main__":
    raise SystemExit(main())
