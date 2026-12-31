"""Read-only four-input extension to the isolated Classic first-run replay.

Inputs: Welcome Next, swipe inside the Agreement WebView, system Back, Welcome Next.
No coordinates from a caller and no action on either Agreement button.
"""
import argparse
import json
from pathlib import Path
import re
import subprocess
import sys
import time
from xml.etree import ElementTree as ET

import classic_parity as p

FRAME = "android.widget.FrameLayout"
IMAGE_BUTTON = "com.mimikko.mimikkoui.feature_launcher_init.view.GuideButtonImageView"
WEB = "android.webkit.WebView"
NAMES = {
    "l1": ("e_", "af2", "c4", "c5"),
    "candidate": ("first_run_welcome_next", "guide_terms_browser", "guide_disagree", "guide_agree"),
}
STAGES = ("welcome", "open", "scroll", "back", "reopen")
# Official pages are fragments in GuideActivity; maintained pages are in
# FirstRun's untitled, Launcher-owned Dialog. Neither journey changes windows.
COMPONENTS = {
    "l1": "com.mimikko.mimikkoui.feature_launcher_init.activity.GuideActivity",
    "candidate": "com.android.launcher3.Launcher",
}


def bounds(node):
    match = re.fullmatch(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]", node.get("bounds", ""))
    if match:
        x, y, r, b = map(int, match.groups())
        if 0 <= x < r <= p.SIZE[0] and 0 <= y < b <= p.SIZE[1]:
            return x, y, r, b
    raise ValueError("reader: invalid target geometry")


def intersects(a, b):
    return a[0] < b[2] and b[0] < a[2] and a[1] < b[3] and b[1] < a[3]


def ancestors_of(node, nodes):
    parents = {c: a for a in nodes for c in a}
    ancestors = set()
    while node in parents:
        node = parents[node]
        ancestors.add(node)
    return ancestors


def swipe(box):
    x, y, r, b = box
    mid = (x+r)//2
    return ["swipe", mid, y+2*(b-y)//3, mid, y+(b-y)//3, 480]


def unobstructed(nodes, target, hit, *, document=False):
    excluded = ancestors_of(target, nodes) | {target}
    if document:
        excluded.update(target.iter())
    # Disabled controls can still intercept input; fail closed on potentially
    # interactive overlays even when their own enabled state is false.
    interactive = ("clickable", "long-clickable", "scrollable", "checkable", "focusable")
    return not any(v not in excluded and any(v.get(key) == "true" for key in interactive)
                   and intersects(bounds(v), hit) for v in nodes)


def surface(root, track, welcome):
    p.require(root.tag == "hierarchy" and root.get("rotation") == "0" and len(root) == 1,
              "reader: ambiguous foreground hierarchy")
    window = root[0]
    pkg = p.PACKAGES[track]
    nodes = list(window.iter())
    p.require(all(n.tag == "node" and n.get("package") == pkg for n in nodes),
              "reader: foreign or unknown foreground")
    ids = [pkg + ":id/" + k for k in NAMES[track]]
    matches = [[n for n in nodes if n.get("resource-id") == k] for k in ids]
    if welcome:
        p.require(p.observed_stage(window, track) == "WELCOME" and [len(g) for g in matches] == [1, 0, 0, 0],
                  "reader: expected Welcome and its unique Next without Agreement controls")
        n = matches[0][0]
        p.require(n.get("class") in (FRAME, IMAGE_BUTTON) and n.get("enabled") == "true"
                  and n.get("clickable") == "true", "reader: Welcome Next unavailable")
        x, y, r, b = bounds(n)
        point = ((x+r)//2, (y+b)//2)
        # A center tap is allowed only on this button. A clickable child, sibling or
        # overlay at that location vetoes the input; normal containing parents do not.
        hit = (point[0], point[1], point[0]+1, point[1]+1)
        p.require(unobstructed(nodes, n, hit), "reader: obstructed Welcome Next")
        return point
    counts = [len(g) for g in matches]
    p.require(counts == [0, 1, 1, 1],
              "reader: expected unique WebView, Disagree and Agree with no Welcome Next"
              + " (next=%d reader=%d disagree=%d agree=%d)" % tuple(counts))
    web, left, right = [g[0] for g in matches[1:]]
    # GuideImageAction.BUTTON presents both maintained composite navigation
    # controls as native Buttons. The frozen GuideButtonImageView is a FrameLayout.
    nav_classes = (FRAME, IMAGE_BUTTON) if track == "l1" else ("android.widget.Button",)
    p.require(web.get("class") == WEB and web.get("enabled") == "true"
              and all(n.get("class") in nav_classes for n in (left, right)),
              "reader: unexpected control class")
    box, lb, rb = (bounds(n) for n in (web, left, right))
    p.require(box[3] <= min(lb[1], rb[1]) and lb[2] <= rb[0]
              and box[2]-box[0] >= 240 and box[3]-box[1] >= 360,
              "reader: unsafe document/action geometry")
    _, sx, sy, ex, ey, _ = swipe(box)
    hit = (min(sx, ex), min(sy, ey), max(sx, ex)+1, max(sy, ey)+1)
    p.require(unobstructed(nodes, web, hit, document=True), "reader: obstructed document swipe")
    return box


def focused(device, track):
    report = device.shell("dumpsys", "window", "windows")
    pkg = p.PACKAGES[track]
    current = re.findall(r"^\s*mCurrentFocus=([^\n]+)$", report, re.M)
    match = re.fullmatch(r"Window\{([0-9a-fA-F]+) u0 " + re.escape(pkg)
                         + r"/([A-Za-z0-9_.$]+)\}", current[0]) if len(current) == 1 else None
    p.require(match is not None, "reader: input window not confirmed")
    token, component = match.groups()
    if component.startswith("."):
        component = pkg + component
    p.require(component == COMPONENTS[track], "reader: unexpected input window component")
    return token, component


def confirm_focus(device, track, expected):
    p.require(focused(device, track) == expected, "reader: input window identity changed")


def viewport(image, box):
    # Only the inner document area: no scrollbar, edge glow, system clock or navigation.
    x, y, r, b = box
    return image.crop((x+32, y+32, r-32, b-32))


def read_sample(out, i, track):
    root = ET.fromstring((out / f"{i}.xml").read_bytes())
    frame, image = p.inspect_frame(out, i, track, "reader")
    welcome = STAGES[i] in ("welcome", "back")
    target = surface(root, track, welcome)
    result = {"frame": frame}
    if not welcome:
        content = viewport(image, target)
        p.require(content.convert("L").entropy() > 0.5, "reader: blank or unobservable document")
        result["box"] = list(target)
        result["document"] = p.digest(content.tobytes())
    return target, result


def corroborate_scroll(out, box):
    """At least two different ink-bearing bands moved up by the same unique offset.

    Drop the page margins, scrollbar and horizontal background gradients. A clock,
    changing background, blinking focus ring or a change in the thumb is not scroll.
    If the scroll skips the entire original viewport, this fixed probe is inconclusive.
    """
    from PIL import ImageChops

    def edges(i):
        image = viewport(p.pixels((out / f"{i}.png").read_bytes()), box).convert("L")
        w, h = image.size
        ink = ImageChops.difference(image.crop((0, 0, w-1, h)),
                                    image.crop((1, 0, w, h))).point(lambda x: 255 if x >= 40 else 0)
        return ink.size, ink.tobytes()

    (width, h), before = edges(1)
    _, after = edges(2)
    # Index only whole rows. Searching an unframed byte stream also finds
    # near-identical glyphs a few columns away and loses the vertical witness.
    from collections import defaultdict
    before_rows = [before[y*width:(y+1)*width] for y in range(h)]
    after_rows = [after[y*width:(y+1)*width] for y in range(h)]
    hits = defaultdict(list)
    for y in range(h-7):
        hits[tuple(before_rows[y:y+8])].append(y)
    shifts = {}
    for y in range(12, h//2, 16):
        band = tuple(after_rows[y:y+8])
        if sum(row.count(b"\xff") for row in band) < 20: continue
        positions = hits.get(band, ())
        if len(positions) == 1 and positions[0]-y >= 16:
            shifts.setdefault(positions[0]-y, set()).add(band)
    accepted = [dy for dy, anchors in shifts.items() if len(anchors) >= 2]
    p.require(len(accepted) == 1, "reader: document scroll not corroborated by displaced text")
    return accepted[0]


def capture(device, track, apk, parent):
    # Require the completed, identity-bound four-checkpoint track on this very AVD.
    prior = json.loads((parent / "record.json").read_bytes())
    plan = p.load_plan((p.ci.ROOT / p.PLAN).read_bytes())
    p.validate_record(prior, track, plan["steps"])
    profile = device.profile()
    expected = p.L1 if track == "l1" else p.digest(apk.read_bytes())
    p.require(prior["profile"] == profile and prior["apk"] == expected, "reader: track changed")
    device.installed(track, expected)
    out = p.private_dir(parent / "reader")
    pkg = p.PACKAGES[track]
    samples = []
    complete = False
    stage = "initial-focus"
    try:
        identity = focused(device, track)
        for i, stage in enumerate(STAGES):
            # Window and input identity are re-established after each Android action.
            confirm_focus(device, track, identity)
            device.snapshot(out, i)
            confirm_focus(device, track, identity)
            target, evidence = read_sample(out, i, track)
            confirm_focus(device, track, identity)
            if stage == "scroll":
                p.require(samples[1]["box"] == evidence["box"], "reader: unstable viewport geometry")
                p.require(samples[1]["document"] != evidence["document"], "reader: scroll displacement not observed")
                displacement = corroborate_scroll(out, evidence["box"])
                print("Pre-consent reader:", track, "corroborated vertical document displacement", displacement, "px")
            elif stage == "reopen":
                p.require(samples[1]["box"] == evidence["box"], "reader: unstable viewport geometry")
            # Admit only a qualified observation. An uncorroborated scroll or
            # an invalid reopening must never become part of the paired prefix.
            samples.append(evidence)
            print("Pre-consent reader:", track, stage, "observed", flush=True)
            if i == len(STAGES)-1:
                break
            stage += "-input"
            confirm_focus(device, track, identity)
            if i in (0, 3):
                device.act(pkg, ["tap", *target])
            elif i == 1:
                device.act(pkg, swipe(target))
            else:
                device.act(pkg, ["back"])
            time.sleep(p.SETTLE_MS / 1000)
        complete = True
    except (ValueError, OSError, KeyError, subprocess.SubprocessError, ET.ParseError):
        print("Pre-consent reader:", track, stage, "BLOCKED", flush=True)
        raise
    finally:
        # Even a partial prefix may only be retained with the original profile
        # still verifiable. Never take another input or retry a blocked stage.
        p.require(device.profile() == profile, "reader: profile changed")
        (out / "record.json").write_bytes(p.encode({"profile": profile, "apk": expected,
            "samples": samples, "complete": complete}))
    return 0


def compare(work):
    data = []
    for name, track in (("official", "l1"), ("candidate", "candidate")):
        parent = work / name
        prior = json.loads((parent / "record.json").read_bytes())
        p.validate_record(prior, track, p.load_plan((p.ci.ROOT / p.PLAN).read_bytes())["steps"])
        side = parent / "reader"
        record = side / "record.json"
        if not record.exists():
            print("BLOCKED reader:", name, "no profile-bound observation")
            saved = {"profile": prior["profile"], "samples": [], "complete": False}
        else:
            saved = json.loads(record.read_bytes())
            p.require(saved["apk"] == prior["apk"] and saved["profile"] == prior["profile"]
                      and isinstance(saved["complete"], bool) and isinstance(saved["samples"], list)
                      and len(saved["samples"]) <= len(STAGES)
                      and (not saved["complete"] or len(saved["samples"]) == len(STAGES)),
                      "reader: invalid pair record")
            for i, evidence in enumerate(saved["samples"]):
                p.require(read_sample(side, i, track)[1] == evidence,
                          "reader: evidence changed after capture")
            if len(saved["samples"]) >= 3:
                opened, scrolled = saved["samples"][1:3]
                p.require(opened["box"] == scrolled["box"] and opened["document"] != scrolled["document"],
                          "reader: invalid scroll evidence")
                corroborate_scroll(side, opened["box"])
            if len(saved["samples"]) == len(STAGES):
                p.require(saved["samples"][1]["box"] == saved["samples"][4]["box"],
                          "reader: invalid reopen evidence")
        print("Pre-consent reader:", name, "qualified", len(saved["samples"]), "of", len(STAGES),
              "COMPLETE" if saved["complete"] else "BLOCKED")
        data.append(saved)
    p.require(data[0]["profile"] == data[1]["profile"], "reader: profile mismatch")
    differences = 0
    common = min(len(d["samples"]) for d in data)
    for i, stage in enumerate(STAGES[:common]):
        pair = [d["samples"][i] for d in data]
        for kind in ("pixels", "ui"):
            match = pair[0]["frame"][kind] == pair[1]["frame"][kind]
            print("Paired pre-consent", stage, kind, "MATCH" if match else "DIFFERENT")
            differences += not match
        if "box" in pair[0]:
            equal = all(pair[0][k] == pair[1][k] for k in ("box", "document"))
            print("Paired pre-consent", stage, "inner document", "MATCH" if equal else "DIFFERENT")
            differences += not equal
    for name, record in zip(("official", "candidate"), data):
        if record["complete"]:
            opening, scrolled, reopened = [record["samples"][i]["document"] for i in (1, 2, 4)]
            print("Reopened", name, "viewport:", "scrolled" if scrolled == reopened else
                  "initial" if opening == reopened else "different from both settled samples")
    if not all(d["complete"] for d in data):
        print("BLOCKED reader: incomplete pair; compared only", common, "qualified checkpoints")
        return 2
    return int(bool(differences))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    subs = parser.add_subparsers(dest="mode", required=True)
    cap = subs.add_parser("capture")
    cap.add_argument("track", choices=p.PACKAGES)
    cap.add_argument("apk", type=Path)
    cap.add_argument("parent", type=Path)
    cap.add_argument("--isolated", required=True, action="store_true")
    cap.add_argument("--serial", required=True)
    subs.add_parser("compare").add_argument("work", type=Path)
    a = parser.parse_args()
    try:
        if a.mode == "compare":
            return compare(a.work)
        return capture(p.Emulator(a.serial), a.track, a.apk, a.parent)
    except ValueError as error:
        print("BLOCKED", error, file=sys.stderr)
    except (OSError, KeyError, subprocess.SubprocessError, ET.ParseError):
        print("BLOCKED reader: incomplete observation or unavailable emulator", file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main())
