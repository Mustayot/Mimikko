"""Opt-in P3 setup on a disposable API 28 guest: Settings owns Home consent."""

import argparse
from pathlib import Path
import re
import subprocess
import sys
import time
from xml.etree import ElementTree as ET

from classic_parity import digest, require
from companion_fixture import Evidence, FixtureEvidenceError, bounds, clickable, verified_device
from desktop_fixture import (
    DEVICE_FIXTURE, HOME, DesktopJourney, FixtureBoundaryError, check_home, component,
    foreground, local_preflight,
)
from first_run_fixture import (
    HOME_CHOICE, INITIAL, PROFILE, UNAVAILABLE, FirstRun, appears, control,
)
from folder_boundary import check_components

SETTINGS = "com.android.settings"
DASHBOARD = SETTINGS + "/" + SETTINGS + ".Settings$AdvancedAppsActivity"
PICKERS = frozenset((DASHBOARD, SETTINGS + "/" + SETTINGS + ".SubSettings"))
STOCK = "com.android.launcher3/com.android.launcher3.Launcher"
RESOLVER = "android/com.android.internal.app.ResolverActivity"
# Settings' Android 9 manifest also declares these two HOME activities.
# DefaultHomePicker filters its own package before showing candidates.
SETTINGS_ONLY_HOME = frozenset((SETTINGS + "/" + SETTINGS + ".FallbackHome",
                                SETTINGS + "/" + SETTINGS + ".CryptKeeper"))
CATEGORY_HOME = ("-a", "android.intent.action.MAIN", "-c", "android.intent.category.HOME")
SETTINGS_ACTION = "android.settings.HOME_SETTINGS"
CANDIDATE_LABEL = "Mimikko Home"



def native_radio_refusal(error):
    """Fixed public codes only; never print exception, UI, command, or device content."""
    if isinstance(error, FixtureEvidenceError):
        return {
            Evidence.NULL_ROOT: "picker-no-root",
            Evidence.IDLE_TIMEOUT: "picker-not-idle",
        }.get(error.evidence, "picker-observation")
    if isinstance(error, ET.ParseError):
        return "picker-xml"
    if isinstance(error, subprocess.TimeoutExpired):
        return "adb-timeout"
    if isinstance(error, (OSError, subprocess.CalledProcessError)):
        return "adb-operation"
    if isinstance(error, ValueError):
        return {
            "Unexpected Settings activity": "picker-foreground",
            "Primary-user foreground is not uniquely observed": "picker-foreground",
            "Settings hierarchy has wrong owner": "picker-root-owner",
            "Native Settings title not observed": "picker-title-missing",
            "Candidate Home label not observed": "candidate-label-missing",
            "Visible candidate Home label has wrong shape": "candidate-label-shape",
            "Candidate Home row is not actionable": "candidate-row-inactive",
            "Ambiguous Settings control": "picker-control-ambiguous",
            "Settings row exceeds an ordinary preference": "picker-row-geometry",
            "Settings row has another identity": "picker-row-identity",
            "Settings label must remain inside its unique preference": "picker-row-geometry",
            "UI bounds invalid": "picker-row-geometry",
            "UI control outside viewport": "picker-row-geometry",
            "Native radio node absent": "radio-node-missing",
            "Native radio node not actionable": "radio-not-actionable",
            "Native radio node not unchecked": "radio-not-unchecked",
            "Home changed before native consent": "home-resolution-changed",
            "Unqualified activity resolution": "home-resolution-unobserved",
            "Settings ownership changed": "picker-owner-changed",
        }.get(str(error), "unclassified")
    return "unclassified"


def command_component(device, *intent):
    reply = device.shell("cmd", "package", "resolve-activity", "--brief", "--user", "0", *intent)
    lines = reply.splitlines()
    require(bool(lines) and re.fullmatch(r"[\w.]+/[\w.$]+", lines[-1]), "Unqualified activity resolution")
    return component(lines[-1])


def home_catalog(device):
    keys = device.shell("cmd", "package", "query-activities", "--components", "--user", "0",
                        *CATEGORY_HOME).splitlines()
    require(all(re.fullmatch(r"[\w.]+/[\w.$]+", row) for row in keys), "Malformed Home catalog")
    activities = {component(row) for row in keys}
    require(len(activities) == len(keys) and activities - SETTINGS_ONLY_HOME == {HOME, STOCK},
            "Unexpected Home catalog")


def checked_guest(serial, apk, fixture):
    local_preflight(serial)
    listed = subprocess.run(["adb", "devices"], capture_output=True, stdin=subprocess.DEVNULL,
                            timeout=8, check=True).stdout.split()
    require(listed == [b"List", b"of", b"devices", b"attached", serial.encode(), b"device"],
            "Require exactly one local emulator")
    device = verified_device(serial, apk)
    require(device.run("emu", "avd", "name").decode("ascii").splitlines() ==
            ["companion-fixture", "OK"], "Expected the hosted disposable AVD")
    require(device.shell("id", "-u") == "2000" and device.shell("am", "get-current-user") == "0",
            "Use the unrooted primary fixture guest")
    users = [line for line in device.shell("pm", "list", "users").splitlines() if line.strip() != "Users:"]
    require(len(users) == 1 and re.fullmatch(r"\s*UserInfo\{0:[^{}\r\n]+:[0-9a-fA-F]+\}\s+running", users[0]),
            "Unexpected additional user or profile")
    config = device.shell("am", "get-config").splitlines()[0]
    require(re.search(r"(?:^|[\s-])en-rUS(?:[\s-]|$)", config)
            and not re.search(r"(?:^|[\s-])ldrtl(?:[\s-]|$)", config), "Expected English LTR")
    path = device.shell("pm", "path", DEVICE_FIXTURE)
    require(re.fullmatch(r"package:/data/app/[a-zA-Z0-9._=+/-]+/base\.apk", path)
            and digest(device.run("exec-out", "cat", path[8:])) == digest(fixture.read_bytes()),
            "Installed fixture digest mismatch")
    check_components(device)
    home_catalog(device)
    # A foreign app, an already-set candidate, or a second Settings implementation
    # does not qualify this particular native consent witness.
    previous = command_component(device, *CATEGORY_HOME)
    require(previous in {STOCK, RESOLVER}, "Expected untouched stock or unresolved Home")
    require(command_component(device, "-a", SETTINGS_ACTION, "-c",
                              "android.intent.category.DEFAULT") == DASHBOARD,
            "Pinned Android Settings entry unavailable")
    return device, previous


def exact_settings_activity(device, allowed):
    activity = foreground(device)
    if activity not in allowed:
        raise FixtureBoundaryError("Unexpected Settings activity")
    return activity


def settings_tree(device, allowed):
    activity = exact_settings_activity(device, allowed)
    remote = "/data/local/tmp/mimikko-p3-settings-" + str(time.time_ns()) + ".xml"
    try:
        issue = device.dump(remote, recovery_read=True)
        if issue is not None:
            raise FixtureEvidenceError(issue if isinstance(issue, Evidence) else Evidence.DUMP)
        root = ET.fromstring(device.run("exec-out", "cat", remote))
    finally:
        device.shell("rm", "-f", remote)
    require(root.tag == "hierarchy" and root.get("rotation") == "0"
            and len(root) == 1 and root[0].get("package") == SETTINGS
            and exact_settings_activity(device, allowed) == activity,
            "Settings hierarchy has wrong owner")
    return root, activity


def select_one(root, predicate):
    found = [n for n in root.iter("node") if n.get("package") == SETTINGS and predicate(n)]
    require(len(found) <= 1, "Ambiguous Settings control")
    return found[0] if found else None


def center(box):
    l, t, r, b = box
    return (l + r) // 2, (t + b) // 2


def settings_row(root, header, label, *, consent=False, on_unseen=None):
    titled = select_one(root, lambda n: n.get("class") == "android.widget.TextView"
                       and n.get("text") == header and n.get("resource-id") != "android:id/title")
    leaf = select_one(root, lambda n: n.get("resource-id") == "android:id/title"
                      and n.get("class") == "android.widget.TextView" and n.get("text") == label)
    if titled is None or leaf is None:
        if on_unseen is not None:
            if titled is None:
                on_unseen("Native Settings title not observed")
            elif any(n.get("package") == SETTINGS and n.get("text") == label for n in root.iter("node")):
                on_unseen("Visible candidate Home label has wrong shape")
            else:
                on_unseen("Candidate Home label not observed")
        return None
    parents = {child: parent for parent in root.iter() for child in parent}
    row = parents.get(leaf)
    while row is not None and row.get("package") == SETTINGS and not clickable(row):
        row = parents.get(row)
    if row is None or row.get("package") != SETTINGS or row is root[0]:
        if on_unseen is not None:
            on_unseen("Candidate Home row is not actionable")
        return None
    l, t, r, b = bounds(row)
    require(b - t <= 420, "Settings row exceeds an ordinary preference")
    titles = [node for node in row.iter("node") if node.get("resource-id") == "android:id/title"]
    require(titles == [leaf], "Settings row has another identity")
    leaf_box = bounds(leaf)
    require(l <= leaf_box[0] < leaf_box[2] <= r and t <= leaf_box[1] < leaf_box[3] <= b,
            "Settings label must remain inside its unique preference")
    if consent:
        radio = select_one(row, lambda n: n.get("resource-id") == "android:id/checkbox"
                           and n.get("class") == "android.widget.RadioButton")
        require(radio is not None, "Native radio node absent")
        require(radio.get("enabled") == "true" and radio.get("checkable") == "true",
                "Native radio node not actionable")
        require(radio.get("checked") == "false", "Native radio node not unchecked")
    return center(leaf_box)


class HostedConsent:
    def __init__(self, device, previous):
        self.device, self.previous = device, previous
        self.stage = "first-run-decline"

    def qualify_offline_home(self):
        first = FirstRun(self.device)
        first.open_name(cold=False)
        first.replace_name(INITIAL, PROFILE)
        first.next()
        first.wait_title(HOME_CHOICE)
        first.select("Do not set")
        first.next()
        first.verify_confirmed()
        require(command_component(self.device, *CATEGORY_HOME) == self.previous, "Decline changed Home")
        first.next()
        first.verify_preparation()
        first.ui.tap(first.ui.wait_for(lambda root:
            first.ui.offline_button(root) if appears(root, UNAVAILABLE) is not None
            and control(root, "Retry") is not None else None))
        first.verify_home()

    def choose_row(self, allowed, header, label, *, consent=False):
        pending = "Native Settings control was not observed"

        def record_unseen(reason):
            nonlocal pending
            pending = reason

        for _ in range(5):
            root, current = settings_tree(self.device, allowed)
            point = settings_row(root, header, label, consent=consent,
                                 on_unseen=record_unseen if consent else None)
            if point is not None:
                require(command_component(self.device, *CATEGORY_HOME) == self.previous,
                        "Home changed before native consent")
                require(exact_settings_activity(self.device, allowed) == current, "Settings ownership changed")
                self.device.shell("input", "tap", *(str(v) for v in point))
                return
            self.device.pause()
        raise FixtureBoundaryError(pending)

    def native_home(self):
        desktop = DesktopJourney(self.device)
        desktop.require_foreground(HOME)
        self.stage = "enter-default-apps"
        self.device.shell("am", "start", "-W", "--user", "0", "-a", SETTINGS_ACTION)
        self.choose_row({DASHBOARD}, "Default apps", "Home app")
        self.stage = "native-home-radio"
        self.choose_row(PICKERS, "Home app", CANDIDATE_LABEL, consent=True)
        self.stage = "verify-native-home"
        # AOSP 28 launches the choice after the visible radio row sets it.
        # Never trust an Activity result code or send a second tap to a transient dialog.
        for _ in range(7):
            current = foreground(self.device)
            require(current == HOME or current in PICKERS, "Unverified post-consent foreground")
            if command_component(self.device, *CATEGORY_HOME) == HOME:
                self.device.shell("input", "keyevent", "KEYCODE_HOME")
                desktop.poll_foreground(HOME)
                check_home(self.device)
                return
            self.device.pause()
        raise FixtureBoundaryError("Confirmed native Home did not resolve")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--apk", required=True, type=Path)
    parser.add_argument("--fixture-apk", required=True, type=Path)
    args = parser.parse_args()
    flow = None
    try:
        flow = HostedConsent(*checked_guest(args.serial, args.apk, args.fixture_apk))
        flow.qualify_offline_home()
        flow.native_home()
    except Exception as error:
        stage = flow.stage if flow else "isolate-and-verify"
        reason = " (" + native_radio_refusal(error) + ")" if stage == "native-home-radio" else ""
        print("BLOCKED hosted P3 setup at " + stage + reason, file=sys.stderr)
        return 2
    print("Candidate P3 setup: visible Android Home selection and exact resolved/resumed Home verified")
    return 0


if __name__ == "__main__":
    sys.exit(main())
