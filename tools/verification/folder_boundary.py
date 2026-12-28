"""Local, candidate-only P3 9/10/11 native folder witness; never provisions Android."""
from __future__ import annotations

import argparse
from pathlib import Path
import re
import sys

from classic_parity import require
from desktop_fixture import (
    ALPHA, BETA, BETA_ACTIVITY, DEVICE_FIXTURE, HOME, PACKAGE, DesktopJourney,
    FixtureAssertion, FixtureBoundaryError, assert_equal, bounds, clickable,
    component, launcher_pid, node_if, preflight, process_absent, resource,
)

TITLE = "OfflinePageCheck"
LABELS = (ALPHA, BETA, *(f"AC Fixture {n:02d}" for n in range(3, 12)))
COMMITTED = LABELS[:8] + (LABELS[9], LABELS[8], LABELS[10])
COMPONENTS = {component(f"{DEVICE_FIXTURE}/{n}") for n in
              (".Target", ".FolderAlpha", ".FolderBeta", *(f".Folder{n:02d}" for n in range(3, 12)))}


def center(box):
    l, t, r, b = box
    return (l + r) // 2, (t + b) // 2


def inside(box, extent):
    l, t, r, b = box
    ll, tt, rr, bb = extent
    return ll <= l < r <= rr and tt <= t < b <= bb


def current_page(root, expected):
    folder = resource(root, "folder_content")
    if folder is None:
        return None
    extent = bounds(folder)
    observed = []
    for node in folder.iter("node"):
        if node is folder or not (node.get("clickable") == "true"
                or node.get("long-clickable") == "true"
                or not len(node) and (node.get("text") or node.get("content-desc"))):
            continue
        # Nonvisible or clipped pages must not donate an apparent correct rank.
        if node.get("bounds") in ("[0,0][0,0]", None):
            return None
        box = bounds(node)
        if not inside(box, extent):
            return None
        name = node.get("text")
        if node.get("package") != PACKAGE or not clickable(node) or name not in expected:
            return None
        observed.append((name, center(box), node))
    if len(observed) != len(expected) or {row[0] for row in observed} != set(expected):
        return None
    if len({row[1] for row in observed}) != len(observed):
        return None
    ordered = sorted(observed, key=lambda row: (row[1][1], row[1][0]))
    ys = {row[1][1] for row in ordered}
    xs = {row[1][0] for row in ordered}
    if len(ordered) == 9 and (len(xs) != 3 or len(ys) != 3):
        return None
    if len(ordered) <= 2 and len(ys) != 1:
        return None
    return tuple(row[2] for row in ordered)


def check_components(device):
    listing = device.shell("cmd", "package", "query-activities", "--components", "--user", "0",
        "-a", "android.intent.action.MAIN", "-c", "android.intent.category.LAUNCHER", "-p", DEVICE_FIXTURE)
    rows = listing.splitlines()
    require(all(re.fullmatch(re.escape(DEVICE_FIXTURE) + r"/[A-Za-z0-9._]+", s) for s in rows)
            and len(rows) == len(COMPONENTS) and {component(s) for s in rows} == COMPONENTS,
            "Fixture launcher activity identities are not exact")


class BoundaryJourney(DesktopJourney):
    def rows(self, expected):
        nodes = self.wait_for(lambda root: current_page(root, expected))
        assert_equal(tuple(node.get("text") for node in nodes), expected,
                     "Visible 3x3 folder ranks do not match")
        return nodes

    def pan(self, *, right):
        box = bounds(self.node("folder_content", active=False))
        l, t, r, b = box
        y = (t + b) // 2
        x1, x2 = l + (r-l)//4, r - (r-l)//4
        a, z = (x1, x2) if right else (x2, x1)
        self.input("swipe", str(a), str(y), str(z), str(y), "360")

    def open_checked(self, expected, slot):
        icon = self.named_icon(TITLE)
        assert_equal(bounds(icon), slot, "The Home folder moved")
        self.tap(icon)
        self.rows(expected[:9])
        self.pan(right=False)
        self.rows(expected[9:])
        self.pan(right=True)
        return self.rows(expected[:9])

    def touch_boundary(self, terminal):
        self.require_foreground(HOME)
        out = self.device.shell("am", "instrument", "--user", "0", "-w", "-r",
            "-e", "terminal", terminal, DEVICE_FIXTURE + "/.FolderBoundaryInput")
        self.require_foreground(HOME)
        result = "INSTRUMENTATION_RESULT: folder_boundary=hover-observed-" + terminal
        require(out.splitlines().count(result) == 1 and "INSTRUMENTATION_CODE: -1" in out.splitlines(),
                "No qualified page-two native held-pointer observation")

    def place(self):
        self.desktop_one()
        require(self.wait_for(self.workspace_page, blocked=True) is not None, "No ordinary Home page")
        from desktop_fixture import check_folder_titles
        check_folder_titles(self.home_ui(), absent=(TITLE,))
        self.drawer()
        self.start_folder()
        for label in LABELS:
            # Prototype intentionally stops if any expected row isn't natively visible.
            self.select_leaf(label)
        self.tap(self.node("desktop_folder_name"))
        self.wait_for(lambda root: node_if(resource(root, "desktop_folder_name"),
            lambda field: field is not None and field.get("focused") == "true"))
        self.input("text", TITLE)
        self.wait_for(lambda root: node_if(resource(root, "desktop_folder_name"),
            lambda field: field is not None and field.get("text") == TITLE))
        self.tap(self.node("drawer_batch_action"))
        return bounds(self.named_icon(TITLE))

    def replay(self):
        self.stage = "distinct-fixture-package-components"
        check_components(self.device)
        config = self.device.shell("am", "get-config").splitlines()[0]
        require(re.search(r"(?:^|[\s-])en-rUS(?:[\s-]|$)", config)
                and re.search(r"(?:^|[\s-])ldrtl(?:[\s-]|$)", config) is None,
                "Expected the English US LTR replay profile")
        self.stage = "place-native-11"
        slot = self.place()
        self.stage = "verify-baseline-nine-two-pages"
        self.open_checked(LABELS, slot)
        self.stage = "native-hover-cancel"
        self.touch_boundary("cancel")
        self.back_until_hidden("folder_content")
        self.open_checked(LABELS, slot)
        self.stage = "native-hover-commit"
        self.touch_boundary("commit")
        self.back_until_hidden("folder_content")
        child = self.open_checked(COMMITTED, slot)[1]
        self.stage = "cold-new-process"
        old = launcher_pid(self.device)
        self.tap(child)
        self.poll_foreground(BETA_ACTIVITY)
        self.require_foreground(BETA_ACTIVITY)
        self.device.shell("am", "kill", PACKAGE)
        for _ in range(8):
            if process_absent(self.device.shell("pidof " + PACKAGE + "; echo result=$?")):
                break
            self.device.pause()
        else:
            raise FixtureBoundaryError("Launcher process did not exit")
        require(self.return_home() != old, "Cold return reused former process")
        self.desktop_one()
        self.stage = "cold-rank-and-slot-readback"
        self.open_checked(COMMITTED, slot)
        self.key("KEYCODE_BACK")


def main():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("--serial", required=True)
    args.add_argument("--apk", required=True, type=Path)
    args.add_argument("--fixture-apk", required=True, type=Path)
    cfg = args.parse_args()
    journey = None
    try:
        journey = BoundaryJourney(preflight(cfg.serial, cfg.apk, cfg.fixture_apk))
        journey.replay()
    except FixtureAssertion:
        print("FAIL candidate P3 at " + journey.stage, file=sys.stderr)
        return 1
    except Exception:
        print("BLOCKED candidate P3 at " + (journey.stage if journey else "isolate-and-verify"),
              file=sys.stderr)
        return 2
    print("PASS candidate P3 exact 9+2 visibly ordered rows; held-pointer cancel, commit and cold rank")
    return 0


if __name__ == "__main__":
    sys.exit(main())
