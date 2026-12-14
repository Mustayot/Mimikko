"""Verify a Back-only cancellation of public Home Settings on the isolated candidate."""

import argparse
from pathlib import Path
import re
import sys
import time
from xml.etree import ElementTree as ET

from companion_fixture import FixtureAssertion, PACKAGE, require, require_state, verified_device
from first_run_fixture import FirstRun, HOME_CHOICE, INITIAL, PROFILE, appears, control


SETTINGS = "com.android.settings"
TITLE = "Default apps"
COMPONENT = re.compile(r"([A-Za-z][A-Za-z0-9_.]+)/[.]?[A-Za-z][A-Za-z0-9_.$]*")


def resolved_home(device):
    value = device.shell("cmd", "package", "resolve-activity", "--components", "--user", "0",
                         "-a", "android.intent.action.MAIN", "-c", "android.intent.category.HOME",
                         "-c", "android.intent.category.DEFAULT")
    match = COMPONENT.fullmatch(value)
    require(match is not None and match.group(1) not in ("android", PACKAGE, SETTINGS),
            "A resolved fallback Home is required")
    return value


def settings_dashboard(device):
    # Do not broaden the regular candidate-owned ui() helper to permit other foreground apps.
    remote = f"/data/local/tmp/mimikko-settings-{time.time_ns()}.xml"
    try:
        device.shell("uiautomator", "dump", remote)
        root = ET.fromstring(device.run("exec-out", "cat", remote))
    finally:
        device.shell("rm", "-f", remote)
    if (root.tag != "hierarchy" or root.get("rotation") != "0" or len(root) != 1
            or root[0].get("package") != SETTINGS):
        return False
    titles = [n for n in root.iter("node") if n.get("package") == SETTINGS
              and n.get("text") == TITLE and n.get("class") == "android.widget.TextView"]
    return len(titles) == 1


def default_page(root):
    if appears(root, HOME_CHOICE) is None:
        return None
    chosen = control(root, "Set", "RadioButton")
    if (chosen is None or chosen.get("checkable") != "true" or chosen.get("checked") != "true"):
        return None
    return control(root, "Next")


class SettingsCancellation:
    def __init__(self, device):
        self.device = device
        self.guide = FirstRun(device)
        self.stage = "fallback-home"

    def run(self):
        require(self.device.shell("am", "get-current-user") == "0",
                "Need the primary disposable Android user")
        home_before = resolved_home(self.device)

        self.stage = "guide-home-choice"
        self.guide.open_name(cold=False)
        self.guide.replace_name(INITIAL, PROFILE)
        self.guide.next()
        self.guide.ui.wait_for(default_page)

        self.stage = "settings-default-apps"
        self.guide.next()  # Dispatch through the candidate's real Settings button path.
        require(settings_dashboard(self.device), "Public Default apps page not established")
        print("Settings cancellation checkpoint: guide opened public Default apps", flush=True)

        self.stage = "settings-back"
        self.device.act(PACKAGE, ["back"])  # Only permitted interaction in Settings.
        self.guide.ui.wait_for(default_page)  # Returning alone must not advance.

        self.stage = "home-no"
        self.guide.next()
        self.guide.verify_confirmed()
        require_state(resolved_home(self.device) == home_before, "Fallback Home changed")
        print("Settings cancellation checkpoint: explicit Next confirmed Home No; fallback unchanged",
              flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--apk", type=Path, required=True)
    args = parser.parse_args()
    try:
        scene = SettingsCancellation(verified_device(args.serial, args.apk))
    except Exception:
        print("BLOCKED candidate-only Settings cancellation at isolate-and-verify", file=sys.stderr)
        return 2
    try:
        scene.run()
    except FixtureAssertion:
        print("BLOCKED candidate-only Settings cancellation at " + scene.stage, file=sys.stderr)
        return 1
    except Exception:
        print("BLOCKED candidate-only Settings cancellation at " + scene.stage
              + " (execution or evidence blocked)", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
