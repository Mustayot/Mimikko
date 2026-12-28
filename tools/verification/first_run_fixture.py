"""Check candidate first-run input and re-entry on the disposable offline AVD."""

import argparse
from pathlib import Path
import re
import subprocess
import sys
from xml.etree import ElementTree as ET

from companion_fixture import (
    ADB_ERRORS, CleanNullRoot, Evidence, FixtureAssertion, FixtureBoundaryError,
    FixtureEvidenceError, FixtureObservationBlocked, Journey, PACKAGE,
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


def focused_window(device):
    # API 28 WindowManager uses a separate focused window and application token.
    # Dialogs can change either while ActivityManager still reports the same record.
    raw = device.shell("dumpsys", "-t", "1", "window", "windows")
    lines = [line.strip() for line in raw.splitlines()]
    focused = [line for line in lines if line.startswith("mCurrentFocus=")]
    apps = [line for line in lines if line.startswith("mFocusedApp=")]
    component = re.escape(PACKAGE) + r"/([A-Za-z0-9_.$]+)"
    window = re.fullmatch(r"mCurrentFocus=Window\{([0-9a-fA-F]+) u0 " + component + r"\}",
                          focused[0]) if len(focused) == 1 else None
    app = re.fullmatch(r"mFocusedApp=AppWindowToken\{([0-9a-fA-F]+) token=Token\{[0-9a-fA-F]+ "
                       r"ActivityRecord\{([0-9a-fA-F]+) u0 " + component + r" t(\d+)\}\}\}",
                       apps[0]) if len(apps) == 1 else None

    def full(name):
        return PACKAGE + name if name.startswith(".") else name

    if ("DUMP TIMEOUT" in raw or window is None or app is None
            or full(window[2]) != full(app[3])):
        raise FixtureObservationBlocked("target-foreground")
    return full(app[3]), app[2], app[4], window[1], app[1]


def target_identity(node):
    return bounds(node), tuple(node.get(key) for key in (
        "package", "resource-id", "class", "text", "content-desc",
        "enabled", "clickable", "checkable", "checked", "scrollable",
    ))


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
    # Surface only the existing exact Android markers; hostile or unknown
    # output remains redacted and cannot change the boundary verdict.
    if isinstance(error, FixtureEvidenceError) and error.evidence in (
            Evidence.IDLE_TIMEOUT, Evidence.NULL_ROOT):
        return error.evidence.value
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

    def wait_title(self, title, *, read=None):
        return self.ui.wait_for(lambda root: appears(root, title), read=read)

    def next(self, *, read=None):
        self.ui.tap(self.ui.wait_for(lambda root: control(root, "Next"), read=read))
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

    def guide_owner(self):
        try:
            owner = focused_window(self.device)
            if owner[0] == HOME_ACTIVITY and owner[:3] == activity_owner(self.device):
                return owner
        except ADB_ERRORS + (FixtureObservationBlocked,):
            pass
        return None

    def name_observer(self):
        # One shared allowance for the initial Date-to-Name transition (the
        # failed output did not distinguish before and after its single Next).
        spent = False

        def observe(title, control_on_page):
            nonlocal spent
            owner = None if spent else self.guide_owner()
            if owner is None:
                return self.device.ui()
            try:
                return self.device.ui(watch_null_root=True)
            except CleanNullRoot:
                if self.guide_owner() != owner:
                    raise
                spent = True
                root = self.device.ui(recovery_read=True)
                if self.guide_owner() != owner or appears(root, title) is None:
                    raise FixtureObservationBlocked("target-foreground")
                node = control_on_page(root)
                if node is None:
                    raise FixtureObservationBlocked("target-foreground")
                bounds(node)
                print("Candidate first-run observation: one guarded Name-transition read recovered", flush=True)
                return root

        return observe

    def open_name(self, cold):
        entry = self.stage
        self.device.act(PACKAGE, ["cold" if cold else "icon"])
        self.stage = entry + "-welcome"
        self.wait_title(WELCOME)
        self.stage = entry + "-agreement"
        self.next()
        self.wait_title(AGREEMENT)
        self.stage = entry + "-occupation"
        self.next()
        self.wait_title(CAREER)
        self.select("Employed")
        self.stage = entry + "-birthday"
        self.next()
        self.wait_title(DATE)
        name_editor = lambda root: editor(root, INITIAL)
        before_next = after_next = None
        if not cold:
            observe_name = self.name_observer()
            before_next = lambda: observe_name(DATE, lambda root: control(root, "Next"))
            after_next = lambda: observe_name(NAME, name_editor)
        self.stage = entry + "-name-next"
        self.next(read=before_next)
        self.stage = entry + "-name"
        self.wait_title(NAME, read=after_next)
        self.ui.wait_for(name_editor, read=after_next)
        self.stage = entry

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
        self.ui.wait_for(self.workspace)

    def workspace(self, root):
        node = resource(root, "workspace")
        if (node is not None and node.get("enabled") == "true"
                and self.ui.offline_button(root) is None and appears(root, UNAVAILABLE) is None):
            return node
        return None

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

    def native_proof(self, query, activity, previous=None, *, task=None):
        for _ in range(5):  # The existing bounded Journey wait; no retries of input.
            before = focused_window(self.device)
            if before[0] == activity:
                if ((previous is not None and before[:3] != previous)
                        or (task is not None and before[2] != task)):
                    raise FixtureObservationBlocked("target-foreground")
                node = query(self.device.ui())
                if focused_window(self.device) != before:
                    raise FixtureObservationBlocked("target-foreground")
                if node is not None:
                    return before, node, query
            self.device.pause()
        raise FixtureAssertion("Expected native control did not settle")

    def native_send(self, proof, send):
        owner, selected, query = proof
        self.owned_activity(owner[0], owner[:3])
        if focused_window(self.device) != owner:
            raise FixtureObservationBlocked("target-foreground")
        fresh = query(self.device.ui())
        if (fresh is None or target_identity(fresh) != target_identity(selected)
                or focused_window(self.device) != owner):
            raise FixtureObservationBlocked("target-foreground")
        send(fresh)
        return owner[:3]

    def native_tap(self, query, activity, previous=None, *, task=None):
        return self.native_send(self.native_proof(query, activity, previous, task=task), self.ui.tap)

    def assistant_offline(self, original_home):
        # M266 → original M128 route (ServantBallProxy and ServantPageActivity).
        # The hosted fixture build has no original model. Its unrelated bird is
        # not a substitute, an input or an oracle for this diagnostic.
        service = lambda root: action(root, "service_settings")
        def home_or_services(root):
            entry = service(root)
            return self.workspace(root) if entry is None else entry
        self.stage = "m128-home-owner"
        start = self.native_proof(home_or_services, HOME_ACTIVITY)
        home = start[0][:3]
        self.stage = "m128-open-services"
        if start[1].get("resource-id") != PACKAGE + ":id/service_settings":
            self.native_send(start, lambda _: self.device.shell("input", "swipe", "180", "720", "880", "720", "350"))
            self.native_tap(service, HOME_ACTIVITY, home)
        else:
            self.native_send(start, self.ui.tap)

        def heading(root, expected):
            node = resource(root, "launcher_settings_heading")
            return node is not None and node.get("text") == expected

        def settings_back(root, expected):
            return action(root, "launcher_settings_back") if heading(root, expected) else None

        def tools_or_area(root):
            if not heading(root, "Launcher settings"):
                return None
            key = "launcher_settings_tools"
            if resource(root, key) is not None:
                return action(root, key, **{"content-desc": "Desktop tools"})
            area = resource(root, "launcher_settings_scroll_area")
            return area if area is not None and area.get("scrollable") == "true" else None

        def scroll_footer(area):
            left, top, right, bottom = bounds(area)
            x, stride = str((left + right) // 2), (bottom - top) // 4
            require_state(stride > 0, "Launcher settings scroll bounds are too small")
            self.device.shell("input", "swipe", x, str(bottom - stride), x, str(top + stride), "350")

        self.stage = "m128-open-desktop-tools"
        settings = None
        for attempt in range(5):
            footer = self.native_proof(tools_or_area, TOOLS_ACTIVITY, settings, task=home[2])
            settings = footer[0][:3]
            if footer[1].get("resource-id") == PACKAGE + ":id/launcher_settings_tools":
                self.native_send(footer, self.ui.tap)
                break
            if attempt == 4:
                raise FixtureAssertion("Desktop tools footer not found")
            self.native_send(footer, scroll_footer)
            self.device.pause()

        self.stage = "m128-open-floating-settings"
        tools = self.native_tap(
            lambda root: described_action(root, "Floating control") if heading(root, "Desktop tools") else None,
            TOOLS_ACTIVITY, task=home[2])
        panel = self.native_proof(lambda root: settings_back(root, "Floating control"),
                                  TOOLS_ACTIVITY, task=home[2])[0][:3]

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

            toggle = self.native_proof(setting, TOOLS_ACTIVITY, panel)
            if toggle[1].get("checked") == "false":
                self.native_send(toggle, self.ui.tap)
            self.native_proof(lambda root: setting(root, "true"), TOOLS_ACTIVITY, panel)

        self.stage = "m128-leave-floating-settings"
        for label, owner in (("Floating control", panel), ("Desktop tools", tools),
                             ("Launcher settings", settings)):
            back = self.native_proof(lambda root: settings_back(root, label), TOOLS_ACTIVITY, owner)
            self.native_send(back, lambda _: self.device.act(PACKAGE, ["back"]))
        service_visit = self.native_proof(service, HOME_ACTIVITY, home)
        self.native_send(service_visit, lambda _: self.device.shell("input", "swipe", "880", "720", "180", "720", "350"))

        self.stage = "m128-open-native-assistant"
        self.native_tap(lambda root: described_action(root, "Assistant page")
                        if self.workspace(root) is not None and service(root) is None else None,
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

        def settings_back_row(root):
            title = resource(root, "assistant_page_title")
            master = resource(root, "my_assistant_voice_master")
            if (title is not None and title.get("text") == "Assistant settings"
                    and master is not None and master.get("checkable") == "true"
                    and resource(root, "my_assistant_profile_name") is None):
                return action(root, "my_assistant_screen_back", **{"content-desc": "Back"})
            return None

        self.stage = "m128-settings-back-to-profile"
        self.native_tap(settings_back_row, ASSISTANT_ACTIVITY, assistant)
        self.stage = "m128-profile-back-to-stage"
        self.native_tap(lambda root: profile_action(root, "my_assistant_screen_back", **{"content-desc": "Back"}),
                        ASSISTANT_ACTIVITY, assistant)
        self.stage = "m128-exit-to-same-home"
        self.native_tap(lambda root: m128_tab(root, "exit"), ASSISTANT_ACTIVITY, assistant)
        self.native_proof(self.workspace, HOME_ACTIVITY, home)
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
