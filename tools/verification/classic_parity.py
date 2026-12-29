"""Replay the classic first-run pilot on one isolated, preinstalled emulator.

Usage: python tools/verification/classic_parity.py capture l1 --serial emulator-5554 --isolated --out <private-dir>
       python tools/verification/classic_parity.py capture candidate --serial emulator-5554 --isolated --out <private-dir> --apk <debug.apk>
       python tools/verification/classic_parity.py gate <three-track-dir>
       python tools/verification/classic_parity.py compare <l1-dir> <candidate-dir> --out <private-dir>

Requires: Python 3.10+, adb on PATH and Pillow 12.3.0 for device and image work.
Exit codes: 0 completed, 1 observed difference, 2 invalid input or blocked.
Outputs contain private evidence. Use new directories outside the checkout.
"""

from __future__ import annotations

import argparse
from hashlib import sha256
from io import BytesIO
import json
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory
import time
from xml.etree import ElementTree as ET

import ci
from classic_stages import classify

PLAN = "tests/parity/classic.json"
L1 = ci.APK_HASHES["upstream/official-2.7.6.apk"]
PACKAGES = {"l1": "com.mimikko.mimikkoui", "candidate": "org.mimikko.launcher"}
SIZE = (1080, 1920)
FIELDS = ("class", "text", "content-desc", "bounds", "enabled", "clickable",
          "long-clickable", "checkable", "checked", "selected", "focused",
          "focusable", "scrollable", "password")
SETTLE_MS = 1500
COLD_READY_MS = 8000
COLD_POLL_MS = 250
COLD_CLEANUP_TIMEOUT = 2


def require(condition, message):
    if not condition:
        raise ValueError(message)


def digest(data):
    return sha256(data).hexdigest()


def encode(obj):
    return json.dumps(obj, sort_keys=True, separators=(",", ":")).encode()


def load_plan(raw):
    data = json.loads(raw)
    require(isinstance(data, dict) and set(data) == {"version", "steps", "reference"}
            and type(data["version"]) is int and data["version"] == 1, "Invalid protocol")
    steps = data["steps"]
    require(isinstance(steps, list) and 1 <= len(steps) <= 64 and steps[0] == ["icon"],
            "Missing icon entry or invalid length")
    for step in steps:
        require(isinstance(step, list) and step and isinstance(step[0], str), "Bad action")
        op, *args = step
        arity = {"icon": 0, "cold": 0, "back": 0, "tap": 2, "swipe": 5}
        require(arity.get(op) == len(args) and all(type(v) is int for v in args), "Bad arguments")
        require(all(0 <= v < SIZE[i % 2] for i, v in enumerate(args[:4])), "Outside screen")
        require(op != "swipe" or 1 <= args[4] <= 3000, "Invalid swipe duration")
    if data["reference"] is not None:
        validate_record(data["reference"], "l1", steps)
    return data


def validate_record(record, track, steps):
    def valid(value):
        return isinstance(value, str) and re.fullmatch("[a-f0-9]{64}", value)

    require(isinstance(record, dict) and set(record) == {"track", "apk", "profile", "plan", "frames"}
            and record["track"] == track and valid(record["apk"]) and valid(record["profile"])
            and (record["apk"] == L1) == (track == "l1")
            and record["plan"] == plan_hash(steps), "Wrong source, APK or replay plan")
    frames = record["frames"]
    require(isinstance(frames, list) and len(frames) == len(steps), "Incomplete trace")
    for frame in frames:
        require(isinstance(frame, dict) and set(frame) == {"pixels", "ui"}
                and all(valid(value) for value in frame.values()), "Bad checkpoint")


def plan_hash(steps):
    return digest(encode([1, steps, SIZE, SETTLE_MS, FIELDS,
                          ["cold-readiness", COLD_READY_MS, COLD_POLL_MS]]))


def unchanged(old, new):
    """An established oracle cannot be removed, reordered or rewritten in a PR."""
    require(new["steps"][:len(old["steps"])] == old["steps"], "Existing steps cannot change")
    if old["reference"] is not None:
        require(old == new, "Pinned L1 changed. Review a separate protocol migration.")


def pixels(png):
    from PIL import Image

    with Image.open(BytesIO(png), formats=["PNG"]) as image:
        require(image.size == SIZE, "Unexpected display dimensions")
        return image.convert("RGB")


class EmptyColdWindow(ValueError):
    """A cold app window was present, but no controls could be observed."""


def projection(xml, track, op):
    return project_hierarchy(ET.fromstring(xml), track, op)


def has_observable_controls(root):
    return any(node.get("text") or node.get("content-desc") or node.get("clickable") == "true"
               for node in root.iter("node"))


def project_hierarchy(root, track, op):
    require(root.tag == "hierarchy" and root.get("rotation") == "0" and len(root) == 1,
            "Missing or rotated UI")
    package = PACKAGES[track]
    foreground = root[0].get("package")
    system = {"com.android.packageinstaller", "com.android.permissioncontroller", "android"}
    require(foreground and (foreground == package or op == "back" or foreground in system),
            "Unexpected foreground")
    if foreground in system:
        print("System dialog visible. Underlying application state BLOCKED.")
    if not has_observable_controls(root):
        if foreground == package and op == "cold":
            raise EmptyColdWindow("No observable controls")
        raise ValueError("No observable controls")

    def node_state(node):
        owner = node.get("package")
        require(node.tag == "node" and owner and node.get("class") and node.get("bounds"),
                "Incomplete UI node")
        return ["app" if owner == package else owner, [node.get(k) for k in FIELDS],
                [node_state(child) for child in node]]

    return encode(node_state(root[0]))


def inspect_frame(directory, index, track, op, *, details=False):
    image = pixels((directory / f"{index}.png").read_bytes())
    root = ET.fromstring((directory / f"{index}.xml").read_bytes())
    ui = project_hierarchy(root, track, op)
    frame = {"pixels": digest(image.tobytes()), "ui": digest(ui)}
    if details:
        return frame, image, ui, root[0]
    return frame, image


def observed_stage(window, track):
    return classify(window, track, PACKAGES[track], SIZE)


def compare_records(expected, actual, steps):
    validate_record(expected, "l1", steps)
    validate_record(actual, "candidate", steps)
    require(expected["profile"] == actual["profile"], "Incompatible emulator profiles")
    return [(i, field) for i, (left, right) in enumerate(zip(expected["frames"], actual["frames"]))
            for field in ("pixels", "ui") if left[field] != right[field]]


def private_dir(path):
    path = path.resolve()
    require(not path.is_relative_to(ci.ROOT), "Keep evidence outside the repository")
    path.mkdir(mode=0o700, parents=True, exist_ok=False)
    return path


def difference_mask(left, right):
    from PIL import ImageChops

    diff = ImageChops.difference(left, right)
    return ImageChops.lighter(ImageChops.lighter(diff.getchannel(0), diff.getchannel(1)),
                              diff.getchannel(2)).point(lambda x: 255 if x else 0)


def compare(left, right, out, plan):
    steps = plan["steps"]
    records = [json.loads((p / "record.json").read_bytes()) for p in (left, right)]
    differences = compare_records(*records, steps)
    if plan["reference"] is not None:
        require(records[0] == plan["reference"], "L1 replay differs from pinned trace")
    directory = private_dir(out)
    for i, (op, *_) in enumerate(steps):
        images = []
        for path, track, record in zip((left, right), ("l1", "candidate"), records):
            frame, image = inspect_frame(path, i, track, op)
            require(frame == record["frames"][i], "Evidence changed after capture")
            images.append(image)
        mask = difference_mask(*images)
        mask.save(directory / f"{i}-diff.png")
        print(f"Step {i} ({op}) changed pixels {mask.histogram()[255]}")
    (directory / "differences.json").write_bytes(encode(differences))
    return verdict(differences)


def verdict(differences):
    for i, field in differences:
        print(f"DIFFERENT step {i} {field}")
    if not differences:
        print("Exact pixel and UI agreement for sampled checkpoints only")
    return int(bool(differences))


class Emulator:
    def __init__(self, serial):
        require(re.fullmatch(r"emulator-[0-9]+", serial), "Use a disposable Android emulator")
        self.serial = serial

    def run(self, *args, timeout=60):
        proc = subprocess.run(["adb", "-s", self.serial, *args], capture_output=True,
                              stdin=subprocess.DEVNULL, timeout=timeout, check=True)
        return proc.stdout

    def shell(self, *args, timeout=60):
        return self.run("shell", *args, timeout=timeout).decode().strip()

    def profile(self):
        require(self.shell("getprop", "ro.kernel.qemu") == "1", "Not an emulator")
        require(self.shell("getprop", "ro.build.version.sdk") == "28"
                and "x86" in self.shell("getprop", "ro.product.cpu.abilist").split(","),
                "Need the API 28 x86 profile")
        require(not any(re.search(r"(?m)^default ", self.shell("ip", proto, "route", "show", "table", "all"))
                        for proto in ("-4", "-6")),
                "Network route present")
        for key in ("mobile_data", "wifi_on"):
            require(self.shell("settings", "get", "global", key) == "0", "Network still enabled")
        config = [self.shell("getprop", "ro.build.fingerprint"),
                  self.shell("wm", "size"), self.shell("wm", "density"),
                  self.shell("am", "get-config").splitlines()[0],
                  self.shell("settings", "get", "system", "font_scale")]
        for key in ("window_animation_scale", "transition_animation_scale", "animator_duration_scale"):
            config.append(self.shell("settings", "get", "global", key))
        require(all(config) and config[1].endswith("1080x1920") and config[2].endswith("420"),
                "Expected 1080x1920 at 420 dpi")
        return digest(encode(config))

    def installed(self, track, expected):
        package = PACKAGES[track]
        packages = self.shell("pm", "list", "packages").splitlines()
        require([p for p in PACKAGES.values() if "package:" + p in packages] == [package],
                "Install exactly one track on a clean snapshot")
        path = self.shell("pm", "path", package)
        require(re.fullmatch(r"package:/data/app/[a-zA-Z0-9._=+/-]+/base\.apk", path),
                "Need a single installed APK")
        actual = digest(self.run("exec-out", "cat", path[8:]))
        require(actual == expected, "Installed APK differs from input")

    def act(self, package, step):
        op, *args = step
        if op in ("icon", "cold"):
            if op == "cold":
                self.shell("am", "force-stop", package)
            # Icon launches are explicit. A package-only implicit intent would
            # incorrectly require CATEGORY_DEFAULT on the candidate entry.
            entry = (".launcher3.MimikkoStartActivity" if package == PACKAGES["l1"]
                     else ".SetupActivity")
            report = self.shell("am", "start", "-W", "-a", "android.intent.action.MAIN",
                                "-c", "android.intent.category.LAUNCHER", "-f", "0x10200000",
                                "-n", package + "/" + entry)
            require("Status: ok" in report and "Error:" not in report, "Launch failed")
        elif op == "back":
            self.shell("input", "keyevent", "KEYCODE_BACK")
        else:
            self.shell("input", op, *map(str, args))

    def cold_hierarchy(self, deadline):
        # Readiness has its own XML. Never write a checkpoint, take a screenshot, or reuse a dump.
        remote = f"/data/local/tmp/mimikko-ready-{time.time_ns()}.xml"
        try:
            self.shell("uiautomator", "dump", remote, timeout=cold_time_left(deadline))
            return self.run("exec-out", "cat", remote, timeout=cold_time_left(deadline))
        finally:
            # Allow only a short cleanup after the readiness deadline, not another probe.
            self.shell("rm", "-f", remote, timeout=COLD_CLEANUP_TIMEOUT)

    def snapshot(self, out, index):
        # Never reuse a previous XML dump if the accessibility service timed out.
        remote = f"/data/local/tmp/mimikko-{time.time_ns()}.xml"
        try:
            self.shell("uiautomator", "dump", remote)
            xml = self.run("exec-out", "cat", remote)
            png = self.run("exec-out", "screencap", "-p")
        finally:
            self.shell("rm", "-f", remote)
        (out / f"{index}.xml").write_bytes(xml)
        (out / f"{index}.png").write_bytes(png)


def cold_time_left(deadline):
    remaining = deadline - time.monotonic()
    require(remaining > 0, "Cold readiness timed out")
    return remaining


def wait_for_cold_ready(device, track):
    # Same condition and deadline on official, base and candidate; no stage or pixel match is sought.
    deadline = time.monotonic() + COLD_READY_MS / 1000
    while True:
        cold_time_left(deadline)
        try:
            root = ET.fromstring(device.cold_hierarchy(deadline))
        except subprocess.TimeoutExpired:
            raise ValueError("Cold readiness observation timed out") from None
        cold_time_left(deadline)
        require(root.tag == "hierarchy" and root.get("rotation") == "0" and len(root) == 1,
                "Missing or rotated cold readiness hierarchy")
        window = root[0]
        require(window.get("package") == PACKAGES[track], "Unexpected cold readiness foreground")
        require(all(node.tag == "node" and node.get("package") and node.get("class")
                    and node.get("bounds") for node in window.iter()), "Incomplete cold readiness UI node")
        if has_observable_controls(root):
            return
        time.sleep(min(COLD_POLL_MS / 1000, cold_time_left(deadline)))


def diagnose_empty_cold_window(device, out, index):
    """Observe once after rejection. Never return evidence to the replay."""
    try:
        with TemporaryDirectory(dir=out) as scratch:
            directory = Path(scratch)
            device.snapshot(directory, index)
            xml = (directory / f"{index}.xml").read_bytes()
            root = ET.fromstring(xml)
            if root.tag != "hierarchy" or root.get("rotation") != "0" or len(root) != 1:
                return "unavailable"
            window = root[0]
            owner = window.get("package")
            if window.tag != "node" or not all((owner, window.get("class"), window.get("bounds"))):
                return "unavailable"
            if owner != PACKAGES["l1"]:
                return "foreground changed"
            projection(xml, "l1", "cold")
            return "controls appeared"
    except EmptyColdWindow:
        return "still empty"
    except (OSError, subprocess.SubprocessError, ET.ParseError, ValueError):
        return "unavailable"


def capture(device, track, apk, out, plan):
    require((track == "candidate") == bool(apk), "Only candidate requires --apk")
    expected = L1 if track == "l1" else digest(apk.read_bytes())
    profile = device.profile()
    device.installed(track, expected)
    out = private_dir(out)
    steps = plan["steps"]
    frames = []
    for index, step in enumerate(steps):
        print(f"Replaying {track} step {index} ({step[0]})", flush=True)
        device.act(PACKAGES[track], step)
        time.sleep(SETTLE_MS / 1000)
        if step[0] == "cold":
            wait_for_cold_ready(device, track)
        device.snapshot(out, index)
        try:
            frame, _ = inspect_frame(out, index, track, step[0])
        except EmptyColdWindow:
            if track == "l1":
                print("Cold observation:", diagnose_empty_cold_window(device, out, index))
            raise
        frames.append(frame)
    require(device.profile() == profile, "Profile changed during replay")
    record = dict(track=track, apk=expected, profile=profile, plan=plan_hash(steps), frames=frames)
    validate_record(record, track, steps)
    (out / "record.json").write_bytes(encode(record) + b"\n")
    reference = plan["reference"]
    if reference is None:
        print("Captured. No additional fixed trace configured.")
        return 0
    if track == "l1":
        require(reference == record, "Reference replay changed")
        return 0
    return verdict(compare_records(reference, record, steps))


def controls(state):
    from collections import Counter

    owner, fields, children = state
    found = Counter()
    if owner == "app" and (fields[1] or fields[2] or fields[5] == "true"):
        found[tuple(fields)] += 1
    for child in children:
        found.update(controls(child))
    return found


def lost_controls(reference, base, candidate):
    return (controls(reference) & controls(base)) - controls(candidate)


def lost_regions(before, after):
    """Count formerly exact 64-pixel tiles inside the fixed portrait app area."""
    width, height = before.size
    total = 0
    # The full-frame check still includes both system bars.
    for y in range(64, height - 128, 64):
        for x in range(0, width, 64):
            box = (x, y, min(x + 64, width), min(y + 64, height - 128))
            if before.crop(box).getbbox() is None and after.crop(box).getbbox() is not None:
                total += 1
    return total


def unexplained_change(states, images):
    """A pre-existing mismatch does not authorize an arbitrary third result."""
    reference, base, candidate = states
    if candidate != base and candidate != reference:
        return "UI changed without matching the reference"
    if base[0] != "app" or candidate[0] != "app":
        return None
    # The host controls the clock and navigation bars. Never mask them in
    # the full-frame verdict. Here check only the fixed inner portrait area.
    width, height = images[0].size
    if height <= 192:
        return None
    area = (0, 64, width, height - 128)
    original, old, new = [image.crop(area) for image in images]
    if difference_mask(old, new).getbbox() is None:
        return None
    if reference[0] != "app":
        return "app pixels changed behind an unresolved reference boundary"
    previous = difference_mask(original, old)
    current = difference_mask(original, new)
    from PIL import ImageChops

    # Require progress without losing a single previously correct pixel.
    if (ImageChops.subtract(current, previous).getbbox() is not None
            or current.histogram()[255] >= previous.histogram()[255]):
        return "app pixels changed without preserving and extending exact matches"
    return None


def gate(work, plan):
    """Compare both builds to fresh L1 without grandfathering new differences."""
    steps = plan["steps"]
    reference, base, candidate = [json.loads((work / name / "record.json").read_bytes())
                                  for name in ("official", "base", "candidate")]
    before = set(compare_records(reference, base, steps))
    after = set(compare_records(reference, candidate, steps))
    if plan["reference"] is not None:
        require(reference == plan["reference"], "Approved reference changed")
    regressions = after - before
    for i, (op, *_) in enumerate(steps):
        images, states, stages = [], [], []
        for name, track, record in (("official", "l1", reference), ("base", "candidate", base),
                                    ("candidate", "candidate", candidate)):
            path = work / name
            frame, image, ui, window = inspect_frame(path, i, track, op, details=True)
            require(frame == record["frames"][i], "Evidence changed after capture")
            images.append(image)
            states.append(json.loads(ui))
            stages.append(observed_stage(window, track))
        masks = [difference_mask(images[0], other) for other in images[1:]]
        masks[1].save(work / f"step-{i}-diff.png")
        counts = [m.histogram()[255] for m in masks]
        print(f"Step {i} changed pixels vs L1, base {counts[0]}, candidate {counts[1]}")
        reason = unexplained_change(states, images)
        if reason:
            print(f"REVIEW REQUIRED step {i} {reason}")
            regressions.add((i, "drift"))
        print(f"Step {i} foreground roles", *("app" if s[0] == "app" else "external" for s in states))
        print(f"Step {i} stages", *(f"{name}={stage}" for name, stage in
                                    zip(("official", "base", "candidate"), stages)))
        lost = lost_regions(*masks)
        if lost and all(state[0] == "app" for state in states):
            print(f"REGRESSION step {i} lost {lost} exact app regions")
            regressions.add((i, "region"))
        if lost_controls(*states):
            print(f"REGRESSION step {i} lost a previously matched control")
            regressions.add((i, "control"))
    for i, field in sorted(before | after):
        result = "REGRESSION" if (i, field) in regressions else (
            "DIFFERENT" if (i, field) in after else "RECOVERED")
        print(f"{result} step {i} {field}")
    print(f"{len(after)} remaining checkpoint differences, {len(regressions)} new")
    return int(bool(regressions))


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    subs = parser.add_subparsers(dest="command", required=True)
    run = subs.add_parser("capture")
    run.add_argument("track", choices=PACKAGES)
    run.add_argument("--apk", type=Path)
    run.add_argument("--serial", required=True)
    run.add_argument("--isolated", action="store_true", required=True,
                     help="Confirm authorized clean emulator, host egress blocked and fallback tested")
    check = subs.add_parser("gate")
    check.add_argument("work", type=Path)
    diff = subs.add_parser("compare")
    diff.add_argument("l1", type=Path)
    diff.add_argument("candidate", type=Path)
    for sub in (run, diff):
        sub.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    try:
        plan = load_plan((ci.ROOT / PLAN).read_bytes())
        if args.command == "gate":
            return gate(args.work, plan)
        if args.command == "compare":
            return compare(args.l1, args.candidate, args.out, plan)
        return capture(Emulator(args.serial), args.track, args.apk, args.out, plan)
    except ImportError:
        print("Install Pillow with python -m pip install Pillow==12.3.0", file=sys.stderr)
    except ValueError as error:
        print(f"BLOCKED {error}", file=sys.stderr)
    except subprocess.CalledProcessError as error:
        print(f"BLOCKED adb {error.cmd[3]} operation failed ({error.returncode})", file=sys.stderr)
    except (OSError, subprocess.SubprocessError, ET.ParseError, IndexError):
        print("BLOCKED check adb, APK, display, new output directory and complete evidence", file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main())
