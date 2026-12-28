"""Check candidate first-run input and re-entry on the disposable offline AVD."""

import argparse
from pathlib import Path
import re
import subprocess
import sys
from xml.etree import ElementTree as ET

from companion_fixture import (
    FixtureAssertion, FixtureBoundaryError, FixtureObservationBlocked, Journey, PACKAGE,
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

HOME_ACTIVITY = "com.android.launcher3.Launcher"
TOOLS_ACTIVITY = "com.android.launcher3.DesktopTools"
ASSISTANT_ACTIVITY = PACKAGE + ".proxy.ServantProxyActivity"
M128_UNAVAILABLE = "The full-size original character is not available here yet."
M128_TABS = (("mine", "Assistant"), ("bangumi", "Bangumi"), ("schedule", "Roster"), ("exit", "Exit"))


def action(root, key, **attrs):
    node = resource(root, key)
    if clickable(node) and all(node.get(name) == value for name, value in attrs.items()):
        return node
    return None


def described_action(root, text):
    return owned(root, lambda node: clickable(node) and node.get("content-desc") == text)


def m128_tab(root, key):
    notice = resource(root, "floating_assistant_unavailable")
    if notice is None or notice.get("text") != M128_UNAVAILABLE or Journey.figure(root) is not None:
        return None
    bounds(notice)
    tabs = {}
    previous_bottom = 0
    for suffix, label in M128_TABS:
        tab = action(root, "floating_assistant_" + suffix, text=label, **{"class": "android.widget.Button"})
        if tab is None:
            return None
        _, top, _, bottom = bounds(tab)
        if top < previous_bottom:
            return None
        previous_bottom = bottom
        tabs[suffix] = tab
    return tabs[key]


def activity_owner(device):
    # Observe the actual ActivityRecord on the primary isolated test user,
    # not a candidate package label or whichever dialog has keyboard focus.
    output = device.shell("dumpsys", "activity", "activities")
    entries = re.findall(r"(?m)^\s*(?:mResumedActivity|topResumedActivity)[:=]\s*"
                         r"ActivityRecord\{([0-9a-fA-F]+) u(\d+) (\S+)/([A-Za-z0-9_.$]+) t(\d+)\}",
                         output)
    if len(entries) != 1 or entries[0][1:3] != ("0", PACKAGE):
        raise FixtureObservationBlocked("target-foreground")
    identity, _, _, activity, task = entries[0]
    if activity.startswith("."):
        activity = PACKAGE + activity
    return activity, identity, task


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


def evidence_failure(error):
    """Never surface raw device output or arbitrary exception text in hosted logs."""
    # Keep fixed observation phases distinct from the general foreground boundary.
    if isinstance(error, FixtureObservationBlocked):
        phase = error.phase
        return phase if phase in (
            "uiautomator-dump", "uiautomator-pull", "uiautomator-xml",
            "uiautomator-cleanup", "target-foreground",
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
            "Cannot establish software keyboard visibility": "keyboard",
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

    def owned_activity(self, activity, previous=None, *, task=None):
        current = activity_owner(self.device)
        if (current[0] != activity or (previous is not None and previous != current)
                or (task is not None and current[2] != task)):
            raise FixtureObservationBlocked("target-foreground")
        return current

    def native_tap(self, query, activity, previous=None, *, task=None):
        node = self.ui.wait_for(query)
        current = self.owned_activity(activity, previous, task=task)
        self.ui.tap(node)
        return current

    def assistant_offline(self, original_home):
        # M266 → original M128 route (ServantBallProxy and ServantPageActivity).
        # The hosted fixture build has no original model. Its unrelated bird is
        # not a substitute, an input or an oracle for this diagnostic.
        self.stage = "m128-home-owner"
        self.verify_home()
        home = self.owned_activity(HOME_ACTIVITY)
        service = lambda root: action(root, "service_settings")
        self.stage = "m128-open-services"
        if service(self.device.ui()) is None:
            self.owned_activity(HOME_ACTIVITY, home)
            self.device.shell("input", "swipe", "180", "720", "880", "720", "350")
        self.native_tap(service, HOME_ACTIVITY, home)

        def heading(root, expected):
            node = resource(root, "launcher_settings_heading")
            return node is not None and node.get("text") == expected

        self.stage = "m128-open-desktop-tools"
        self.ui.wait_for(lambda root: True if heading(root, "Launcher settings") else None)
        settings = self.owned_activity(TOOLS_ACTIVITY, task=home[2])
        for attempt in range(5):
            root = self.device.ui()
            if not heading(root, "Launcher settings"):
                raise FixtureObservationBlocked("target-foreground")
            self.owned_activity(TOOLS_ACTIVITY, settings)
            target = action(root, "launcher_settings_tools", **{"content-desc": "Desktop tools"})
            if target is not None:
                self.ui.tap(target)
                break
            if attempt == 4:
                raise FixtureAssertion("Desktop tools footer not found")
            area = resource(root, "launcher_settings_scroll_area")
            if area is None or area.get("scrollable") != "true":
                raise FixtureAssertion("Launcher settings do not expose a scrollable list")
            left, top, right, bottom = bounds(area)
            x, stride = str((left + right) // 2), (bottom - top) // 4
            require_state(stride > 0, "Launcher settings scroll bounds are too small")
            self.device.shell("input", "swipe", x, str(bottom - stride), x, str(top + stride), "350")
            self.device.pause()

        self.stage = "m128-open-floating-settings"
        tools = self.native_tap(
            lambda root: described_action(root, "Floating control") if heading(root, "Desktop tools") else None,
            TOOLS_ACTIVITY, task=home[2])
        self.ui.wait_for(lambda root: True if heading(root, "Floating control") else None)
        panel = self.owned_activity(TOOLS_ACTIVITY, task=home[2])

        for label in ("Enable floating control", "Use Assistant actions"):
            self.stage = ("m128-enable-floating" if label == "Enable floating control"
                          else "m128-enable-assistant")

            def setting(root, checked=None):
                node = control(root, label, "Switch") if heading(root, "Floating control") else None
                if (node is not None and node.get("checkable") == "true"
                        and node.get("checked") in ("true", "false")
                        and (checked is None or node.get("checked") == checked)):
                    return node
                return None

            toggle = self.ui.wait_for(setting)
            self.owned_activity(TOOLS_ACTIVITY, panel)
            if toggle.get("checked") == "false":
                self.ui.tap(toggle)
            self.ui.wait_for(lambda root: setting(root, "true"))
            self.owned_activity(TOOLS_ACTIVITY, panel)

        self.stage = "m128-leave-floating-settings"
        self.device.act(PACKAGE, ["back"])
        self.ui.wait_for(lambda root: True if heading(root, "Desktop tools") else None)
        self.owned_activity(TOOLS_ACTIVITY, tools)
        self.device.act(PACKAGE, ["back"])
        self.ui.wait_for(lambda root: True if heading(root, "Launcher settings") else None)
        self.owned_activity(TOOLS_ACTIVITY, settings)
        self.device.act(PACKAGE, ["back"])
        self.ui.wait_for(service)
        self.owned_activity(HOME_ACTIVITY, home)
        self.device.shell("input", "swipe", "880", "720", "180", "720", "350")

        self.stage = "m128-open-native-assistant"
        self.native_tap(lambda root: described_action(root, "Assistant page")
                        if resource(root, "workspace") is not None and service(root) is None else None,
                        HOME_ACTIVITY, home)
        self.stage = "m128-tabs-and-original-unavailable"
        assistant = self.native_tap(lambda root: m128_tab(root, "mine"), ASSISTANT_ACTIVITY, task=home[2])

        def profile_action(root, key, **attrs):
            profile = resource(root, "my_assistant_profile_name")
            if (profile is None or profile.get("text") not in (
                    "No original Assistant is prepared", "Original assistant not configured")
                    or resource(root, "assistant_page_title") is not None):
                return None
            return action(root, key, **attrs)

        self.stage = "m128-open-assistant-settings"
        self.native_tap(lambda root: profile_action(root, "my_assistant_settings",
                                                    **{"content-desc": "Assistant settings"}),
                        ASSISTANT_ACTIVITY, assistant)

        def settings_back(root):
            title = resource(root, "assistant_page_title")
            master = resource(root, "my_assistant_voice_master")
            if (title is not None and title.get("text") == "Assistant settings"
                    and master is not None and master.get("checkable") == "true"
                    and resource(root, "my_assistant_profile_name") is None):
                return action(root, "my_assistant_screen_back", **{"content-desc": "Back"})
            return None

        self.stage = "m128-settings-back-to-profile"
        self.native_tap(settings_back, ASSISTANT_ACTIVITY, assistant)
        self.stage = "m128-profile-back-to-stage"
        self.native_tap(lambda root: profile_action(root, "my_assistant_screen_back", **{"content-desc": "Back"}),
                        ASSISTANT_ACTIVITY, assistant)
        self.stage = "m128-exit-to-same-home"
        self.native_tap(lambda root: m128_tab(root, "exit"), ASSISTANT_ACTIVITY, assistant)
        self.verify_home()
        self.owned_activity(HOME_ACTIVITY, home)
        require_state(self.resolved_home() == original_home, "Default Home changed during Assistant visit")
        print("Candidate-only M128 checkpoint: original character unavailable; native tabs, "
              "Assistant settings, Back and Exit returned to the same Home", flush=True)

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

        self.assistant_offline(original_home)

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
        journey = FirstRun(verified_device(args.serial, args.apk))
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
