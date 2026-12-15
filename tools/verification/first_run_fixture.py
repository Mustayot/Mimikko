"""Check candidate first-run input and re-entry on the disposable offline AVD."""

import argparse
from pathlib import Path
import re
import sys

from companion_fixture import (
    FixtureAssertion, Journey, PACKAGE, clickable, owned, require, require_state, resource,
    verified_device,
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

    def replace_name(self, prior, value):
        self.ui.tap(self.ui.wait_for(lambda root: editor(root, prior)))
        # The device receives only constant, synthetic ASCII input.
        self.device.shell("input", "keyevent", "KEYCODE_MOVE_END")
        if prior:
            self.device.shell("input", "keyevent", *(["KEYCODE_DEL"] * len(prior)))
        if value:
            self.device.shell("input", "text", value)
        dump = self.device.shell("dumpsys", "input_method")
        shown = re.findall(r"\bmInputShown=(true|false)\b", dump)
        require(len(shown) == 1, "Cannot establish software keyboard visibility")
        if shown[0] == "true":
            self.device.act(PACKAGE, ["back"])
        self.ui.wait_for(lambda root: editor(root, value))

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
            node = resource(root, "workspace")
            if (node is not None and node.get("enabled") == "true"
                    and self.ui.offline_button(root) is None and appears(root, UNAVAILABLE) is None):
                return node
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

        # Exercise a real navigation round trip rather than accepting a background Workspace.
        self.stage = "prep-home-service-round-trip"
        self.device.shell("input", "swipe", "180", "720", "880", "720", "350")
        self.ui.tap(self.ui.wait_for(lambda root: resource(root, "service_fixture_toggle")))
        self.ui.tap(self.ui.scroll_to("bird_return"))
        self.verify_home()

    def replay(self):
        self.open_name(cold=False)
        self.stage = "blank-name"
        self.replace_name(INITIAL, "")
        self.next()
        self.ui.wait_for(lambda root: editor(root, "") if appears(root, HOME_CHOICE) is None else None)
        print("First-run checkpoint: blank name rejected", flush=True)

        self.stage = "discard-unconfirmed-name"
        self.replace_name("", DRAFT)
        self.open_name(cold=True)
        print("First-run checkpoint: cold icon discarded the unconfirmed name", flush=True)

        self.stage = "confirm-without-home-role"
        self.replace_name(INITIAL, PROFILE)
        self.next()
        self.wait_title(HOME_CHOICE)
        self.select("Do not set")
        self.next()
        self.verify_confirmed()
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
        print("First-run checkpoint: cold icon reopened preparation without rerunning the guide",
              flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--apk", type=Path, required=True)
    args = parser.parse_args()
    try:
        journey = FirstRun(verified_device(args.serial, args.apk))
    except Exception:
        print("BLOCKED candidate-only first-run at isolate-and-verify", file=sys.stderr)
        return 2
    try:
        journey.replay()
    except FixtureAssertion:
        print("BLOCKED candidate-only first-run at " + journey.stage, file=sys.stderr)
        return 1
    except Exception:
        print("BLOCKED candidate-only first-run at " + journey.stage
              + " (execution or evidence blocked)", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
