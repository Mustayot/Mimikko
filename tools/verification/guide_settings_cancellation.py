"""Candidate-only M143 Settings cancellation on the existing offline API 28 AVD."""

import argparse
from pathlib import Path
import re
import sys

from companion_fixture import FixtureAssertion, PACKAGE, require, require_state, verified_device
from first_run_fixture import (
    AGREEMENT, CAREER, CONFIRM, DATE, HOME_CHOICE, INITIAL, NAME, PROFILE, WELCOME, FirstRun,
    appears, control, editor, evidence_failure,
)

NOTICE = ("The original agreement is unavailable. Continuing does not accept any terms. "
          "Your choices stay on this device.")
SETTINGS = "com.android.settings"
COMPONENT = r"[A-Za-z][A-Za-z0-9_.]+/[A-Za-z0-9_.$]+"
RESUMED = re.compile(r"(?m)^\s*mResumedActivity:\s+ActivityRecord\{[^ {}\s]+ u0 "
                     rf"({COMPONENT}) t[0-9]+[^{{}}\n]*\}}\s*$")


def canonical(component):
    package, activity = component.split("/", 1)
    return package + "/" + (package + activity if activity.startswith(".") else activity)


def parse_settings(report):
    lines = report.strip().splitlines()
    component = lines[-1].strip() if lines else ""
    require(re.fullmatch(COMPONENT, component) and component.startswith(SETTINGS + "/"),
            "Cannot establish Settings entry")
    return canonical(component)


def resumed(report):
    components = RESUMED.findall(report)
    if len(components) != 1:
        return None
    return canonical(components[0])


class Cancellation(FirstRun):
    def open_choice(self):
        self.device.act(PACKAGE, ["icon"])
        self.wait_title(WELCOME)
        self.next()
        self.stage = "verify-candidate-no-terms"
        self.wait_title(AGREEMENT)
        # The stock debug candidate displays this specific non-consent notice.
        # Never tap from a different pane, legal terms or an original APK.
        next_without_terms = self.ui.wait_for(
                lambda root: control(root, "Next")
                if appears(root, NOTICE) is not None and appears(root, AGREEMENT) is not None
                else None)
        self.ui.tap(next_without_terms)
        self.device.pause()
        self.device.pause()
        self.stage = "candidate-choice"
        self.wait_title(CAREER)
        self.select("Employed")
        self.next()
        self.wait_title(DATE)
        self.next()
        self.wait_title(NAME)
        self.ui.wait_for(lambda root: editor(root, INITIAL))
        self.replace_name(INITIAL, PROFILE)
        self.next()
        self.wait_title(HOME_CHOICE)

    def settings_owner(self, expected=None):
        # Only resulting control flow is asserted. Never emit actual guest component names.
        for _ in range(8):
            current = resumed(self.device.shell("dumpsys", "activity", "activities"))
            if current is not None:
                if expected is None and current.startswith(PACKAGE + "/"):
                    return
                if current == expected:
                    return
                require(current.startswith((PACKAGE + "/", SETTINGS + "/")),
                        "Unrelated activity is resumed")
            self.device.pause()
        raise ValueError("Cannot observe expected activity")

    def cancel(self):
        self.stage = "settings-plan"
        original_home = self.resolved_home()
        settings = parse_settings(self.device.shell("cmd", "package", "resolve-activity", "--brief",
                                                    "-a", "android.settings.HOME_SETTINGS"))
        self.stage = "open-home-settings"
        self.select("Set")
        self.next()
        self.settings_owner(settings)
        require_state(self.resolved_home() == original_home, "Home changed before cancellation")
        print("Home cancellation checkpoint: explicit Next opened the system Home Settings", flush=True)

        self.stage = "cancel-settings-by-back"
        self.settings_owner(settings)
        self.device.act(PACKAGE, ["back"])
        self.settings_owner()
        require_state(self.resolved_home() == original_home, "Home changed after cancellation")

        def still_set(root):
            choice = control(root, "Set", "RadioButton")
            return (choice if appears(root, HOME_CHOICE) is not None
                    and appears(root, CONFIRM) is None
                    and choice is not None and choice.get("checked") == "true"
                    and control(root, "Next") is not None else None)

        self.ui.wait_for(still_set)
        print("Home cancellation checkpoint: Back retained the Set choice and enabled Next", flush=True)

        self.stage = "second-next-home-no"
        self.next()
        self.verify_confirmed()
        require_state(self.resolved_home() == original_home,
                      "Home changed despite cancellation and confirmation")
        print("Home cancellation checkpoint: second explicit Next showed Home No", flush=True)

    def replay(self):
        self.open_choice()
        self.cancel()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--apk", type=Path, required=True)
    args = parser.parse_args()
    try:
        journey = Cancellation(verified_device(args.serial, args.apk))
    except Exception:
        print("BLOCKED candidate Home cancellation at isolate-and-verify", file=sys.stderr)
        return 2
    try:
        journey.replay()
    except FixtureAssertion:
        print("FAIL candidate Home cancellation at " + journey.stage, file=sys.stderr)
        return 1
    except Exception as error:
        print("BLOCKED candidate Home cancellation at " + journey.stage + " ("
              + evidence_failure(error) + ")", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
