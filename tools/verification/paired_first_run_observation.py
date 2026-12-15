"""Fixed ordinary-UI observations for the first-run icon re-entry experiment."""
import argparse
from dataclasses import dataclass
from enum import Enum
import json
from pathlib import Path
import re
import subprocess
from time import sleep, time_ns
from xml.etree import ElementTree as ET

BOUNDS = re.compile(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]")
COMPONENT = re.compile(r"([A-Za-z][A-Za-z0-9_.]+)/[A-Za-z0-9_.$]+")
PACKAGES = {"l1": "com.mimikko.mimikkoui", "candidate": "org.mimikko.launcher"}


class Screen(Enum):
    WELCOME = "welcome"
    AGREEMENT = "agreement"
    UNOBSERVABLE = "unobservable"


def resolve_fallback(report):
    # Reject the platform resolver and the target packages; never assign Home.
    lines = [line.strip() for line in report.splitlines() if line.strip()]
    match = COMPONENT.fullmatch(lines[-1]) if lines else None
    if not match:
        return None
    package = match.group(1)
    if package in {"android", "com.android.settings", *PACKAGES.values()}:
        return None
    return package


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


def observe(xml, track):
    package = PACKAGES[track]
    window = root_for(xml, package)
    if window is None:
        return Screen.UNOBSERVABLE, None
    nodes = [node for node in window.iter("node") if node.get("package") == package]
    if track == "candidate":
        texts = {n.get("text") for n in nodes if n.get("class") == "android.widget.TextView"}
        nexts = [nav_box(n) for n in nodes if n.get("class") == "android.widget.Button"
                 and n.get("text", "").casefold() == "next"]
        nexts = [point for point in nexts if point is not None]
        backs = [nav_box(n) for n in nodes if n.get("class") == "android.widget.Button"
                 and n.get("text", "").casefold() == "back" and nav_box(n) is not None]
        welcome = "Mimikko Home" in texts and "License agreement" not in texts and not backs
        agreement = "License agreement" in texts and "Mimikko Home" not in texts and len(backs) == 1
        if len(nexts) == 1 and (welcome or agreement):
            return (Screen.WELCOME if welcome else Screen.AGREEMENT), nexts[0]
        return Screen.UNOBSERVABLE, None
    # The original artwork has no portable label in the replay record. Require
    # its documented central Welcome control or Agreement's side controls and WebView.
    controls = [point for node in nodes if (point := nav_box(node)) is not None]
    has_web = any(node.get("class") == "android.webkit.WebView" for node in nodes)
    if not has_web and len(controls) == 1 and 420 <= controls[0][0] <= 660:
        return Screen.WELCOME, controls[0]
    if has_web and len(controls) == 2:
        left, right = sorted(controls)
        if left[0] <= 350 and right[0] >= 730 and abs(left[1] - right[1]) <= 30:
            return Screen.AGREEMENT, None
    return Screen.UNOBSERVABLE, None

class Stage(Enum):
    PRECONDITION = "known-fallback"
    ENTER_WELCOME = "welcome-entry"
    ENTER_AGREEMENT = "agreement-entry"
    DEPART = "fallback-after-home"
    REENTER = "icon-reentry"
    VERIFY_FALLBACK = "fallback-after-reentry"


@dataclass(frozen=True)
class Result:
    state: Screen | None
    failed: Stage | None


def current_home(device):
    return resolve_fallback(device.shell("cmd", "package", "resolve-activity", "--brief",
                                         "-a", "android.intent.action.MAIN",
                                         "-c", "android.intent.category.HOME"))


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


def replay(device, track, capture=sample, pause=sleep):
    package = PACKAGES[track]
    stage = Stage.PRECONDITION

    def visible_fallback(fallback):
        return settled(device, lambda xm: True if root_for(xm, fallback) is not None else None,
                       capture, pause) is True

    def in_app(states):
        def choose(xm):
            state, point = observe(xm, track)
            return (state, point) if state in states else None
        return settled(device, choose, capture, pause)

    try:
        fallback = current_home(device)
        if fallback is None or not visible_fallback(fallback):
            return Result(None, stage)
        stage = Stage.ENTER_WELCOME
        device.act(package, ["icon"])
        welcome = in_app((Screen.WELCOME,))
        if welcome is None or welcome[1] is None:
            return Result(None, stage)
        stage = Stage.ENTER_AGREEMENT
        device.act(package, ["tap", *welcome[1]])
        if in_app((Screen.AGREEMENT,)) is None:
            return Result(None, stage)
        stage = Stage.DEPART
        device.shell("input", "keyevent", "KEYCODE_HOME")
        if current_home(device) != fallback or not visible_fallback(fallback):
            return Result(None, stage)
        stage = Stage.REENTER
        device.act(package, ["icon"])
        found = in_app((Screen.AGREEMENT, Screen.WELCOME))
        if found is None:
            return Result(None, stage)
        stage = Stage.VERIFY_FALLBACK
        device.shell("input", "keyevent", "KEYCODE_HOME")
        if current_home(device) != fallback or not visible_fallback(fallback):
            return Result(None, stage)
        return Result(found[0], None)
    except ET.ParseError:
        return Result(None, stage)

def capture(track, apk, serial, output):
    from classic_parity import Emulator, L1, digest

    phase = "preflight-profile-or-identity"
    record = {"profile": None, "state": None, "blocked": phase}
    try:
        device = Emulator(serial)
        profile = device.profile()
        device.installed(track, L1 if track == "l1" else digest(apk.read_bytes()))
        phase = "android-ui-transport"
        result = replay(device, track)
        phase = "postflight-profile"
        if device.profile() != profile:
            raise ValueError("Profile changed")
        record = {"profile": profile, "state": result.state.value if result.state else None,
                  "blocked": result.failed.value if result.failed else None}
    except (OSError, subprocess.SubprocessError, ValueError):
        record = {"profile": None, "state": None, "blocked": phase}
    with output.open("x", encoding="utf-8") as stream:
        json.dump(record, stream)
    return 0 if record["state"] else 1


def observation_record(work, name):
    path = work / f"{name}-observation.json"
    if not path.is_file():
        return None
    result = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(result, dict) or set(result) != {"state", "profile", "blocked"}:
        return None
    return result


def summary(work, official, candidate):
    outcomes = {}
    allowed = {stage.value for stage in Stage} | {
        "preflight-profile-or-identity", "android-ui-transport", "postflight-profile"}
    states = {"welcome": "welcome-restarted", "agreement": "agreement-retained"}
    for name, label, status in (("official", "L1", official), ("candidate", "CANDIDATE", candidate)):
        if status == "skip":
            print(f"{label}: NOT_RUN")
            continue
        try:
            record = observation_record(work, name)
        except (OSError, ValueError, TypeError):
            record = None
        if (status == "1" and record and isinstance(record["state"], str)
                and record["state"] in states and record["blocked"] is None):
            profile = record["profile"]
            if isinstance(profile, str) and re.fullmatch(r"[0-9a-f]{64}", profile):
                outcomes[name] = record
                print(f"{label}: {states[record['state']]}")
                continue
        stage = record["blocked"] if record and isinstance(record["blocked"], str) else None
        print(f"{label}: BLOCKED {stage if stage in allowed else 'isolated-runner'}")
    if len(outcomes) == 2 and outcomes["official"]["profile"] == outcomes["candidate"]["profile"]:
        comparison = ("same" if outcomes["official"]["state"] == outcomes["candidate"]["state"]
                      else "different")
        print(f"Matched API28 x86 profile; observed re-entry {comparison}")
        return 0
    print("Paired observation not established")
    return 1


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    subcommands = parser.add_subparsers(dest="command", required=True)
    read = subcommands.add_parser("capture")
    read.add_argument("track", choices=("l1", "candidate"))
    read.add_argument("apk", type=Path)
    read.add_argument("serial")
    read.add_argument("output", type=Path)
    pair = subcommands.add_parser("summary")
    pair.add_argument("work", type=Path)
    pair.add_argument("official", choices=("0", "1"))
    pair.add_argument("candidate", choices=("0", "1", "skip"))
    args = parser.parse_args()
    if args.command == "capture":
        return capture(args.track, args.apk, args.serial, args.output)
    return summary(args.work, args.official, args.candidate)


if __name__ == "__main__":
    raise SystemExit(main())
