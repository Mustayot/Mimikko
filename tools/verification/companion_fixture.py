"""Verify existing synthetic Home figure via the ordinary launcher icon on a disposable AVD."""

import argparse
from enum import Enum
from io import BytesIO
from pathlib import Path
import re
import subprocess
import sys
import time
from xml.etree import ElementTree as ET

from PIL import Image

from classic_parity import Emulator, PACKAGES, SIZE, digest, require


PACKAGE = PACKAGES["candidate"]
SKIP = "Use Home without the assistant"
FINCH = "Finch · Lv. "
PLUM = (0x78, 0x37, 0x59)
TEAL = (0x29, 0x69, 0x73)
# These RGB anchors are deliberate in the development BirdRenderer, not in official art.
MIN_SOLID_PIXELS = 100


def bounds(node):
    match = re.fullmatch(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]", node.get("bounds", ""))
    require(match is not None, "UI bounds invalid")
    left, top, right, bottom = map(int, match.groups())
    require(0 <= left < right <= SIZE[0] and 0 <= top < bottom <= SIZE[1],
            "UI control outside viewport")
    return left, top, right, bottom


def owned(root, predicate):
    matches = [node for node in root.iter("node")
               if node.get("package") == PACKAGE and predicate(node)]
    if len(matches) > 1:
        raise FixtureEvidenceError(Evidence.SELECTOR, "Ambiguous fixture control")
    return matches[0] if matches else None


def resource(root, key):
    return owned(root, lambda node: node.get("resource-id") == PACKAGE + ":id/" + key)


def clickable(node):
    return node is not None and node.get("enabled") == "true" and node.get("clickable") == "true"


def offline_home_control(node):
    # Android Material buttons expose displayed text (including all-caps) to UIAutomator.
    return (clickable(node) and node.get("class") == "android.widget.Button"
            and node.get("text") in (SKIP, SKIP.upper()))


def color_visible(png, figure, wanted):
    left, top, right, bottom = bounds(figure)
    # Restrict evidence to the middle of the figure view, away from launcher chrome.
    dx, dy = (right - left) // 4, (bottom - top) // 4
    with Image.open(BytesIO(png)) as image:
        require(image.size == SIZE, "Unexpected frame size")
        colors = image.crop((left + dx, top + dy, right - dx, bottom - dy)).convert("RGB")
        histogram = dict((rgb, count) for count, rgb in colors.getcolors(colors.width * colors.height))
    other = TEAL if wanted == PLUM else PLUM
    return histogram.get(wanted, 0) >= MIN_SOLID_PIXELS and histogram.get(other, 0) < MIN_SOLID_PIXELS


class FixtureAssertion(ValueError):
    """A valid observation did not match an expected functional state."""


def require_state(ok, message):
    if not ok:
        raise FixtureAssertion(message)


class FixtureBoundaryError(ValueError):
    """Environment or foreground proof failed; do not run another case."""


class Evidence(Enum):
    DUMP = "ui-dump"
    IDLE_TIMEOUT = "ui-dump-idle-timeout"
    NULL_ROOT = "ui-dump-null-root"
    PULL = "ui-pull"
    XML = "ui-xml"
    CLEANUP = "ui-cleanup"
    FOREGROUND = "ui-foreground"
    SELECTOR = "selector-ambiguous"
    SWIPE = "scroll-input"


class FixtureEvidenceError(FixtureBoundaryError):
    def __init__(self, evidence, message=None):
        super().__init__(message or evidence.value)
        self.evidence = evidence


ADB_ERRORS = (OSError, subprocess.SubprocessError, UnicodeError)


def observe(evidence, command, *args):
    try:
        return command(*args)
    except ADB_ERRORS:
        raise FixtureEvidenceError(evidence) from None


def dump_diagnostic(stderr):
    # Android 9's dump may return without writing XML after either of these exact errors.
    return {
        b"ERROR: could not get idle state.": Evidence.IDLE_TIMEOUT,
        b"ERROR: null root node returned by UiTestAutomationBridge.": Evidence.NULL_ROOT,
    }.get(stderr.strip()) if isinstance(stderr, bytes) else None


class FixtureAVD(Emulator):
    def dump(self, remote):
        # Same serial, command, stream capture and deadline as Emulator.run; retain stderr here only.
        try:
            result = subprocess.run(["adb", "-s", self.serial, "shell", "uiautomator", "dump", remote],
                                    capture_output=True, stdin=subprocess.DEVNULL, timeout=60, check=True)
            result.stdout.decode()
            return dump_diagnostic(result.stderr)
        except ADB_ERRORS as error:
            raise FixtureEvidenceError(dump_diagnostic(getattr(error, "stderr", None))
                                       or Evidence.DUMP) from None

    def ui(self):
        remote = "/data/local/tmp/mimikko-fixture-" + str(time.time_ns()) + ".xml"
        try:
            dump_issue = self.dump(remote)
            xml = observe(dump_issue or Evidence.PULL, self.run, "exec-out", "cat", remote)
            try:
                root = ET.fromstring(xml)
            except (ET.ParseError, LookupError, ValueError):
                raise FixtureEvidenceError(dump_issue or Evidence.XML) from None
        finally:
            observe(Evidence.CLEANUP, self.shell, "rm", "-f", remote)
        if not (root.tag == "hierarchy" and root.get("rotation") == "0"
                and len(root) == 1 and root[0].get("package") == PACKAGE):
            raise FixtureEvidenceError(Evidence.FOREGROUND, "Candidate does not own the foreground")
        return root

    def pause(self):
        time.sleep(0.4)


class Journey:
    def __init__(self, device):
        self.device = device
        self.stage = "launch"

    def wait_for(self, query, attempts=5):
        for _ in range(attempts):
            result = query(self.device.ui())
            if result is not None:
                return result
            self.device.pause()
        raise FixtureAssertion("Expected state did not settle")

    def tap(self, node):
        require_state(clickable(node), "Fixture control not actionable")
        left, top, right, bottom = bounds(node)
        self.device.shell("input", "tap", str((left + right) // 2), str((top + bottom) // 2))

    @staticmethod
    def figure(root):
        return owned(root, lambda node: node.get("content-desc", "").startswith(FINCH))

    @staticmethod
    def offline_button(root):
        return owned(root, offline_home_control)

    def enter(self, cold):
        self.device.act(PACKAGE, ["cold" if cold else "icon"])
        entry_stage = self.stage
        self.stage = entry_stage + "-guide-or-home"

        def reachable(root):
            skip = self.offline_button(root)
            return skip if skip is not None else self.figure(root)
        opened = self.wait_for(reachable)
        if offline_home_control(opened):
            self.stage = entry_stage + "-offline-button"
            self.tap(opened)
        self.stage = entry_stage

    def verify_color(self, wanted):
        def observed(root):
            figure = self.figure(root)
            if figure is not None and color_visible(self.device.run("exec-out", "screencap", "-p"),
                                                    figure, wanted):
                return True
            return None
        self.wait_for(observed)

    def scroll_to(self, key):
        for attempt in range(5):
            node = resource(self.device.ui(), key)
            if clickable(node):
                return node
            if attempt != 4:
                observe(Evidence.SWIPE, self.device.shell,
                        "input", "swipe", "540", "1520", "540", "620", "350")
                self.device.pause()
        raise FixtureAssertion("Fixture control not visible")

    def replay(self):
        self.enter(cold=False)
        self.stage = "initial-plum"
        self.verify_color(PLUM)
        print("Fixture checkpoint: initial plum rendered", flush=True)

        self.stage = "open-service-fixtures"
        self.device.shell("input", "swipe", "180", "720", "880", "720", "350")
        self.tap(self.wait_for(lambda root: resource(root, "service_fixture_toggle")))

        self.stage = "select-teal-locate"
        control = self.scroll_to("bird_teal")
        self.stage = "select-teal-initial-state"
        require_state(control.get("checkable") == "true" and control.get("checked") == "false",
                      "Expected default plum fixture selection")
        self.stage = "select-teal-tap"
        self.tap(control)
        self.stage = "select-teal-confirm-state"
        self.wait_for(lambda root: self.checked_teal(root))

        self.stage = "return-teal"
        self.tap(self.scroll_to("bird_return"))
        self.verify_color(TEAL)
        print("Fixture checkpoint: teal rendered after returning from service page", flush=True)

        self.stage = "cold-reopen-teal"
        self.enter(cold=True)
        self.verify_color(TEAL)
        print("Fixture checkpoint: teal rendered after process restart and icon re-entry", flush=True)

    @staticmethod
    def checked_teal(root):
        control = resource(root, "bird_teal")
        if (clickable(control) and control.get("checkable") == "true"
                and control.get("checked") == "true"):
            return control
        return None


def verified_device(serial, apk):
    """Verify the one candidate APK on the existing isolated device profile."""
    links = subprocess.run(["ip", "-o", "link", "show"], capture_output=True, check=True,
                           timeout=4).stdout.splitlines()
    require(len(links) == 1 and re.match(rb"^\d+: lo:", links[0]),
            "Isolated loopback-only namespace required")
    device = FixtureAVD(serial)
    device.profile()
    require(device.shell("settings", "get", "global", "airplane_mode_on") == "1",
            "Guest airplane mode required")
    device.installed("candidate", digest(apk.read_bytes()))
    return device


def run_missing_renderer(device):
    try:
        from companion_missing_renderer import run
        run(device)
    except Exception as error:
        # The adapter hides raw output. Accept only its known synthetic stages as diagnostics.
        prefix = "Missing-renderer fixture blocked at "
        known_stages = {
            "missing-renderer-open-settings", "missing-renderer-omit",
            "missing-renderer-workspace", "missing-renderer-navigate",
            "missing-renderer-restore", "missing-renderer-restored-teal",
        }
        stage = error.args[0].removeprefix(prefix) if (
            type(error) is ValueError and len(error.args) == 1
            and isinstance(error.args[0], str) and error.args[0].startswith(prefix)
        ) else ""
        if stage not in known_stages:
            stage = "execution-or-evidence"
        print("BLOCKED candidate-only missing-renderer at " + stage, file=sys.stderr)
        return 2
    return 0


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--apk", type=Path, required=True)
    parser.add_argument("--verify-only", action="store_true")
    parser.add_argument("--case", choices=("companion", "companion-missing-renderer"),
                        default="companion")
    args = parser.parse_args()
    try:
        device = verified_device(args.serial, args.apk)
        if args.verify_only:
            return 0
        if args.case == "companion-missing-renderer":
            return run_missing_renderer(device)
        journey = Journey(device)
    except Exception:
        print("BLOCKED candidate-only companion fixture at isolate-and-verify", file=sys.stderr)
        return 2
    try:
        journey.replay()
    except FixtureAssertion:
        print("BLOCKED candidate-only companion fixture at " + journey.stage, file=sys.stderr)
        return 1
    except FixtureEvidenceError as error:
        print("BLOCKED candidate-only companion fixture at " + journey.stage
              + " (evidence=" + error.evidence.value + ")", file=sys.stderr)
        return 2
    except Exception:
        # Only explicit functional assertions can authorize the aggregate to continue.
        print("BLOCKED candidate-only companion fixture at " + journey.stage
              + " (execution or evidence blocked)", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
