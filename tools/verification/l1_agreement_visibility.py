"""Identify the pinned official terms pane without touching its buttons or WebView."""

import argparse
from dataclasses import dataclass
import json
from pathlib import Path
import re
import subprocess
import sys
from time import sleep
from xml.etree import ElementTree as ET

import ci
import classic_parity as classic
from l1_guide_continuation import (
    BOUNDS, PACKAGES, Screen, nav_box, observe, root_for, sample, settled,
)

PACKAGE = PACKAGES["l1"]
# Read only identity markers: er uses strings/bz; AgreementFragment loads
# asset agreement.html, whose first numbered heading is the second marker.
NATIVE_TITLE = "阅读许可协议"
SECTION_TITLE = "服务条款的确认"


def rectangle(node):
    match = BOUNDS.fullmatch(node.get("bounds", ""))
    if match is None or node.get("visible-to-user") == "false":
        return None
    x1, y1, x2, y2 = bounds = tuple(map(int, match.groups()))
    return bounds if 0 <= x1 < x2 <= 1080 and 0 <= y1 < y2 <= 1920 else None


def contained(inner, outer):
    return (inner is not None and outer is not None
            and outer[0] <= inner[0] < inner[2] <= outer[2]
            and outer[1] <= inner[1] < inner[3] <= outer[3])


def labels(node):
    return {re.sub(r"\s+", "", node.get(attr, "")) for attr in ("text", "content-desc")}


@dataclass(frozen=True)
class Pane:
    frame: tuple
    named: bool
    heading: bool
    marker: bool


def profile_pane(xml):
    """Read-only second oracle: exact chrome, one owned viewport, and visible text identity."""
    window = root_for(xml, PACKAGE)
    if window is None:
        return None
    nodes = [n for n in window.iter("node") if n.get("package") == PACKAGE]

    def identified(key):
        return [n for n in nodes if n.get("resource-id") == f"{PACKAGE}:id/{key}"]

    hosts, titles, navs, backs, forwards = map(identified, ("aej", "t6", "a26", "c4", "c5"))
    if identified("e_") or any(len(nodes) != 1 for nodes in (hosts, titles, navs, backs, forwards)):
        return None
    host, title, nav, back, forward = hosts[0], titles[0], navs[0], backs[0], forwards[0]
    owned_names = set(host.iter("node"))
    if (not all(n in owned_names for n in (title, nav, back, forward))
            or not all(n in set(nav.iter("node")) for n in (back, forward))):
        return None
    views = [n for n in nodes if n.get("class") == "android.webkit.WebView"]
    named = identified("af2")
    if len(views) != 1 or views[0] not in owned_names or (named and named != views):
        return None
    web = views[0]
    if web.get("resource-id") not in ("", None, f"{PACKAGE}:id/af2"):
        return None
    frame = tuple(rectangle(n) for n in (host, title, nav, back, forward, web))
    if not all(frame):
        return None
    h, title_rect, nav_rect, left_rect, right_rect, viewport = frame
    left, right = nav_box(back), nav_box(forward)
    if (not left or not right or left[0] > 350 or right[0] < 730
            or abs(left[1] - right[1]) > 30):
        return None
    if (not all(contained(rect, h) for rect in frame[1:])
            or not contained(left_rect, nav_rect) or not contained(right_rect, nav_rect)
            or not (title_rect[1] < 480 and title_rect[3] <= viewport[1] < 550
                    and 800 < viewport[3] <= nav_rect[1]
                    and viewport[0] <= 160 and viewport[2] >= 920)):
        return None
    heading = any(n.get("package") == PACKAGE and contained(rectangle(n), title_rect)
                  and NATIVE_TITLE in labels(n) for n in title.iter("node"))
    # Some WebView exports split the heading's section number from its text node.
    section = {SECTION_TITLE, "1" + SECTION_TITLE}
    marker = any(n is not web and n.get("package") == PACKAGE
                 and contained(rectangle(n), viewport) and bool(section & labels(n))
                 for n in web.iter("node"))
    return Pane(frame, bool(named), heading, marker)


def read_post_welcome(device, capture=sample, pause=sleep, report=print):
    anchor = prior = None
    for _ in range(6):
        pane = profile_pane(capture(device))
        if pane is None:
            report("L1 AGREEMENT SAMPLE structural-proof-missing")
            prior = None
        else:
            if pane.named:
                if anchor is not None and pane.frame != anchor:
                    return "frame-changed"
                anchor = pane.frame
            if anchor is not None and pane.frame != anchor:
                return "frame-changed"
            report("L1 AGREEMENT SAMPLE id-" + ("present" if pane.named else "absent")
                   + " heading-" + ("present" if pane.heading else "absent")
                   + " marker-" + ("present" if pane.marker else "absent"))
            if pane.heading and pane.marker:
                if pane.frame == prior:
                    report("L1 OBSERVED agreement-visible-" + ("id-present" if pane.named else "id-absent"))
                    report("L1 ANCHOR " + ("matched" if anchor is not None else "not-observed"))
                    return None
                prior = pane.frame
            else:
                prior = None
        pause(0.4)
    return "document-visibility"


def observe_only(device, record, capture=sample, pause=sleep, report=print):
    stage = "profile"
    try:
        if device.profile() != record["profile"]:
            return stage
        device.installed("l1", classic.L1)
        report("L1 OBSERVED same-profile-classic-continuation")
        stage = "welcome"

        def welcome(xml):
            state, point, _ = observe(xml)
            return point if state is Screen.WELCOME else None

        point = settled(device, welcome, capture, pause)
        if point is None:
            return stage
        report("L1 OBSERVED welcome")
        device.act(PACKAGE, ["tap", *point])
        stage = "document-capture"
        # No touch, scroll, Back, Home, re-entry, or other input after Welcome Next.
        evidence = []
        outcome = read_post_welcome(device, capture, pause, evidence.append)
        if device.profile() != record["profile"]:
            return "profile"
        for label in evidence:
            report(label)
        return outcome
    except (KeyError, OSError, ValueError, ET.ParseError, subprocess.SubprocessError, TimeoutError):
        return stage


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--classic-record", type=Path, required=True)
    parser.add_argument("--isolated", action="store_true", required=True)
    args = parser.parse_args()
    try:
        plan = classic.load_plan((ci.ROOT / classic.PLAN).read_bytes())
        if plan["steps"] != [["icon"], ["back"], ["icon"], ["cold"]]:
            raise ValueError("Unexpected fixed approach")
        record = json.loads(args.classic_record.read_bytes())
        classic.validate_record(record, "l1", plan["steps"])
        reason = observe_only(classic.Emulator(args.serial), record,
                              report=lambda label: print(label, flush=True))
    except (OSError, ValueError):
        reason = "profile"
    if reason is not None:
        print("L1 BLOCKED " + reason)
    print("L1 Agreement untouched; original first-run-to-M56 NOT ESTABLISHED")
    return 0 if reason is None else 2


if __name__ == "__main__":
    raise SystemExit(main())
