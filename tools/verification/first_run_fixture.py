"""Check candidate first-run input and re-entry on the disposable offline AVD."""

import argparse
from pathlib import Path
import re
import subprocess
import sys
from xml.etree import ElementTree as ET

from companion_fixture import (
    ConfirmedNoSnapshot, Evidence, FixtureAssertion, FixtureAVD, FixtureBoundaryError,
    FixtureObservationBlocked, Journey, PACKAGE,
    bounds, clickable, owned, require,
    require_state, resource, verified_device,
)

WELCOME = "Mimikko Home"
AGREEMENT = "License agreement"
CAREER = "Choose your occupation"
DATE = "Set your birthday"
NAME = "Name your Home"
HOME_CHOICE = "Set as your default Home?"
CONFIRM = "Confirm your details"
UNAVAILABLE = "The original assistant and its runtime are unavailable in this build. You can still use Home offline."
INITIAL = "兽耳桌面"  # M143.4, values/strings.xml; independent checkpoint expectation.
DRAFT = "Draft"
PROFILE = "Hearth"
SERVICE_GRID_CLASS = "android.support.v7.widget.RecyclerView"
SERVICE_SWIPE_LEFT, SERVICE_SWIPE_RIGHT, SERVICE_SWIPE_Y = 180, 880, 720


def appears(root, text):
    return owned(root, lambda node: node.get("class") == "android.widget.TextView"
                 and node.get("text") == text)


def control(root, text, kind="Button"):
    node = owned(root, lambda n: n.get("class") == "android.widget." + kind
                 and n.get("text") in (text, text.upper()))
    return node if clickable(node) else None


def editor(root, expected):
    node = owned(root, lambda n: n.get("class") == "android.widget.EditText"
                 and n.get("content-desc") == NAME)
    if clickable(node) and node.get("text", "") == expected:
        return node
    return None


def focused_window(device):
    raw = device.shell("dumpsys", "window", "windows")
    lines = [line.strip() for line in raw.splitlines() if line.lstrip().startswith("mCurrentFocus=")]
    pattern = (r"mCurrentFocus=Window\{([0-9a-fA-F]+) u0 "
               + re.escape(PACKAGE) + r"/([A-Za-z0-9_.$]+)\}")
    match = re.fullmatch(pattern, lines[0]) if len(lines) == 1 else None
    return match.groups() if match else None


class FirstRunAVD(FixtureAVD):
    # One fresh capture for the entire journey; no input, pause, or relaunch.
    recovered_snapshot = False

    def dump(self, remote):
        signal = super().dump(remote)
        if signal in (Evidence.IDLE_TIMEOUT, Evidence.NULL_ROOT):
            raise ConfirmedNoSnapshot(signal)
        return signal

    def ui(self):
        try:
            return super().ui()
        except ConfirmedNoSnapshot:
            if self.recovered_snapshot:
                raise
            self.recovered_snapshot = True
        owner = focused_window(self)
        # SetupActivity dispatches to native Launcher; only Launcher owns the
        # guide, offline preparation, Workspace and its ordinary Services page.
        if not owner or owner[1] != "com.android.launcher3.Launcher":
            raise FixtureObservationBlocked("capture-window-owner")
        root = super().ui()
        if focused_window(self) != owner:
            raise FixtureObservationBlocked("capture-window-owner")
        return root


def evidence_failure(error):
    """Never surface raw device output or arbitrary exception text in hosted logs."""
    if isinstance(error, ConfirmedNoSnapshot):
        return {Evidence.IDLE_TIMEOUT: "uiautomator-idle", Evidence.NULL_ROOT: "uiautomator-null-root"}.get(
            error.evidence, "uiautomator-dump")
    # Keep fixed observation phases distinct from the general foreground boundary.
    if isinstance(error, FixtureObservationBlocked):
        phase = error.phase
        return phase if phase in (
            "uiautomator-dump", "uiautomator-pull", "uiautomator-xml",
            "uiautomator-cleanup", "target-foreground", "capture-window-owner", "name-input-owner",
            "name-ime-state", "name-ime-settle", "name-ime-dismiss",
        ) else "ui-observation"
    if isinstance(error, FixtureBoundaryError):
        return "foreground"
    if isinstance(error, subprocess.TimeoutExpired):
        return "adb-timeout"
    if isinstance(error, subprocess.CalledProcessError):
        return "adb-operation"
    if isinstance(error, ET.ParseError):
        return "ui-xml"
    if isinstance(error, UnicodeError):
        return "decode"
    if type(error) is ValueError:
        return {
            "Ambiguous fixture control": "ambiguous-control",
            "UI bounds invalid": "bounds",
            "UI control outside viewport": "viewport",
            "Cannot resolve Home": "home-resolution",
            "Launch failed": "launch",
        }.get(str(error), "invalid-evidence")
    return "execution"


class FirstRun:
    def __init__(self, device):
        self.device = device
        self.ui = Journey(device)
        self.stage = "initial-icon"

    def wait_title(self, title):
        return self.ui.wait_for(lambda root: appears(root, title))

    def next(self):
        self.ui.tap(self.ui.wait_for(lambda root: control(root, "Next")))
        # The incoming page is visible before its 800 ms transition releases input.
        self.device.pause()
        self.device.pause()

    def select(self, label):
        node = self.ui.wait_for(lambda root: control(root, label, "RadioButton"))
        require_state(node.get("checkable") == "true", "Expected a radio choice")
        self.ui.tap(node)

        def checked(root):
            candidate = control(root, label, "RadioButton")
            return candidate if candidate is not None and candidate.get("checked") == "true" else None
        self.ui.wait_for(checked)

    def open_name(self, cold):
        self.device.act(PACKAGE, ["cold" if cold else "icon"])
        self.wait_title(WELCOME)
        self.next()
        self.wait_title(AGREEMENT)
        self.next()
        self.wait_title(CAREER)
        self.select("Employed")
        self.next()
        self.wait_title(DATE)
        self.next()
        self.wait_title(NAME)
        self.ui.wait_for(lambda root: editor(root, INITIAL))

    def name_window(self):
        # API 28. Do not log window titles. Pin the *same* focused candidate window,
        # not just a resumed activity that may have an unrelated overlay above it.
        owner = focused_window(self.device)
        if not owner:
            raise FixtureObservationBlocked("name-input-owner")
        return owner

    def keyboard_state(self):
        dump = self.device.shell("dumpsys", "input_method")
        requested = re.findall(r"(?m)(?<!\S)mInputShown=([^\r\n]*)", dump)
        visibility = re.findall(r"(?m)^[ \t]*mImeWindowVis=([^\r\n]*)", dump)
        if (len(re.findall(r"(?<!\S)mInputShown=", dump)) != 1 or
                len(re.findall(r"(?<!\S)mImeWindowVis=", dump)) != 1 or
                requested not in (["true"], ["false"]) or
                visibility not in ([""], ["Active"], ["Visible"], ["Active|Visible"])):
            raise FixtureObservationBlocked("name-ime-state")
        # API 28 clears mInputShown at the hide request. The IME separately
        # reports its window state; Active does not itself imply Visible.
        return requested[0] == "true", "Visible" in visibility[0].split("|")

    def replace_name(self, prior, value):
        editing_stage = self.stage
        self.stage = editing_stage + "-locate-editor"
        field = self.ui.wait_for(lambda root: editor(root, prior))
        self.stage = editing_stage + "-edit"
        owner = self.name_window()
        self.ui.tap(field)

        def still_here():
            if self.name_window() != owner:
                raise FixtureObservationBlocked("name-input-owner")

        still_here()
        # The device receives only constant, synthetic ASCII input.
        self.device.shell("input", "keyevent", "KEYCODE_MOVE_END")
        if prior:
            self.device.shell("input", "keyevent", *(["KEYCODE_DEL"] * len(prior)))
        if value:
            self.device.shell("input", "text", value)
        # A disagreement in either direction is in flight, not a safe
        # time to press Back or take a fresh hierarchy.
        for _ in range(5):
            still_here()
            requested, visible = self.keyboard_state()
            if requested == visible:
                break
            self.device.pause()
        else:
            raise FixtureObservationBlocked("name-ime-settle")

        if visible:
            still_here()
            self.device.act(PACKAGE, ["back"])
            # One Back only. A hide request alone is not proof of dismissal.
            for _ in range(5):
                still_here()
                if self.keyboard_state() == (False, False):
                    break
                self.device.pause()
            else:
                raise FixtureObservationBlocked("name-ime-dismiss")
        still_here()
        self.stage = editing_stage + "-observe-value"
        self.ui.wait_for(lambda root: editor(root, value))
        self.stage = editing_stage

    def resolved_home(self):
        # On API 28 a chooser may itself resolve HOME. Compare the component, not
        # just a label or the app's opinion; do not launch it or log its identity.
        lines = self.device.shell("cmd", "package", "resolve-activity", "--brief",
                                  "-a", "android.intent.action.MAIN",
                                  "-c", "android.intent.category.HOME").strip().splitlines()
        component = lines[-1].strip() if lines else ""
        require(re.fullmatch(r"[A-Za-z][A-Za-z0-9_.]*/[A-Za-z0-9_.$]+", component),
                "Cannot resolve Home")
        require_state(not component.startswith(PACKAGE + "/"), "Unexpected candidate default")
        return component

    def verify_confirmed(self):
        def confirmed(root):
            if all(appears(root, text) is not None
                   for text in (CONFIRM, "Name", PROFILE, "Role", "Employed", "Default Home", "No")):
                return True
            return None
        self.ui.wait_for(confirmed)

    def verify_preparation(self):
        def unavailable(root):
            if appears(root, UNAVAILABLE) is not None:
                return control(root, "Retry")
            return None
        self.ui.wait_for(unavailable, attempts=7)

    def verify_home(self):
        def workspace(root):
            if appears(root, UNAVAILABLE) is None:
                return self.ui.workspace_page(root)
            return None
        self.ui.wait_for(workspace)

    def use_offline_home(self):
        def preparation_exit(root):
            if appears(root, UNAVAILABLE) is None or control(root, "Retry") is None:
                return None
            return self.ui.offline_button(root)

        self.stage = "prep-offline-exit"
        self.ui.tap(self.ui.wait_for(preparation_exit))
        self.stage = "prep-home-workspace"
        self.verify_home()

        # Services belongs to the desktop; its debug-only character deck does not.
        # Exercise both pager directions on the verified 1080x1920 guest.
        def ordinary_services(root):
            if self.ui.offline_button(root) is not None or appears(root, UNAVAILABLE) is not None:
                return None
            workspace = resource(root, "workspace")
            grid = resource(root, "service_grid")
            if (workspace is None or workspace.get("enabled") != "true"
                    or grid is None or grid.get("enabled") != "true"
                    or grid.get("class") != SERVICE_GRID_CLASS
                    or not any(child is grid for child in workspace.iter("node"))):
                return None
            wl, wt, wr, wb = bounds(workspace)
            gl, _, gr, _ = bounds(grid)
            # The match_parent grid on the custom Workspace page spans both horizontal
            # gesture anchors once opened. A clipped preview at either edge cannot count.
            if (wl <= SERVICE_SWIPE_LEFT < SERVICE_SWIPE_RIGHT < wr
                    and wt <= SERVICE_SWIPE_Y < wb
                    and gl <= SERVICE_SWIPE_LEFT < SERVICE_SWIPE_RIGHT < gr):
                return grid
            return None

        def swipe(start, end):
            y = str(SERVICE_SWIPE_Y)
            self.device.shell("input", "swipe", str(start), y, str(end), y, "350")

        self.stage = "prep-home-open-services"
        swipe(SERVICE_SWIPE_LEFT, SERVICE_SWIPE_RIGHT)
        self.ui.wait_for(ordinary_services)
        self.stage = "prep-services-return-home"
        swipe(SERVICE_SWIPE_RIGHT, SERVICE_SWIPE_LEFT)
        self.verify_home()

    def replay(self):
        self.open_name(cold=False)
        self.stage = "blank-name"
        self.replace_name(INITIAL, "")
        self.stage = "blank-name-next"
        self.next()
        self.stage = "blank-name-rejection"
        self.ui.wait_for(lambda root: editor(root, "") if appears(root, HOME_CHOICE) is None else None)
        print("First-run checkpoint: blank name rejected", flush=True)

        self.stage = "discard-unconfirmed-name"
        self.replace_name("", DRAFT)
        self.open_name(cold=True)
        print("First-run checkpoint: cold icon discarded the unconfirmed name", flush=True)

        self.stage = "edit-confirmed-name"
        self.replace_name(INITIAL, PROFILE)
        self.stage = "advance-from-name"
        self.next()
        self.stage = "home-choice-title"
        self.wait_title(HOME_CHOICE)
        self.stage = "home-before-decline"
        original_home = self.resolved_home()
        self.stage = "decline-home"
        self.select("Do not set")
        self.stage = "advance-from-decline"
        self.next()
        self.stage = "confirm-without-home-role"
        self.verify_confirmed()
        require_state(self.resolved_home() == original_home, "Home changed despite decline")
        print("First-run checkpoint: confirmation shows the chosen name and occupation, Home No",
              flush=True)

        self.stage = "finish-to-unavailable"
        self.next()
        self.verify_preparation()
        print("First-run checkpoint: completion entered unavailable preparation", flush=True)

        self.use_offline_home()
        print("First-run checkpoint: explicit offline exit reached usable Home", flush=True)

        self.stage = "warm-offline-home"
        self.device.act(PACKAGE, ["icon"])
        self.verify_home()
        print("First-run checkpoint: warm icon returned to offline Home without reopening preparation", flush=True)

        self.stage = "cold-preparation"
        self.device.act(PACKAGE, ["cold"])
        self.verify_preparation()
        self.stage = "home-after-cold-preparation"
        require_state(self.resolved_home() == original_home, "Home changed after re-entry")
        print("First-run checkpoint: cold icon reopened preparation without rerunning the guide",
              flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--apk", type=Path, required=True)
    args = parser.parse_args()
    try:
        journey = FirstRun(verified_device(args.serial, args.apk, FirstRunAVD))
    except Exception:
        print("BLOCKED candidate-only first-run at isolate-and-verify", file=sys.stderr)
        return 2
    try:
        journey.replay()
    except FixtureAssertion:
        print("BLOCKED candidate-only first-run at " + journey.stage, file=sys.stderr)
        return 1
    except Exception as error:
        print("BLOCKED candidate-only first-run at " + journey.stage
              + " (execution or evidence blocked: " + evidence_failure(error) + ")", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
