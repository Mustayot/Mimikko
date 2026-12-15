"""Verify existing synthetic Home figure via the ordinary launcher icon on a disposable AVD."""

import argparse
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
    require(len(matches) <= 1, "Ambiguous fixture control")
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


class FixtureAVD(Emulator):
    def ui(self):
        remote = "/data/local/tmp/mimikko-fixture-" + str(time.time_ns()) + ".xml"
        try:
            self.shell("uiautomator", "dump", remote)
            root = ET.fromstring(self.run("exec-out", "cat", remote))
        finally:
            self.shell("rm", "-f", remote)
        if not (root.tag == "hierarchy" and root.get("rotation") == "0"
                and len(root) == 1 and root[0].get("package") == PACKAGE):
            raise FixtureBoundaryError("Candidate does not own the foreground")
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
                self.device.shell("input", "swipe", "540", "1520", "540", "620", "350")
                self.device.pause()
        raise FixtureAssertion("Fixture control not visible")

    def replay(self):
        self.replay_appearance()
        self.character_settings()

    def replay_appearance(self):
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

    def open_character_settings(self):
        self.device.shell("input", "swipe", "180", "720", "880", "720", "350")
        # The service page may retain its prior vertical position. Start from its upper
        # region, then look just below the ordinary fixture entry without changing pages.
        self.device.shell("input", "swipe", "540", "450", "540", "1500", "280")
        self.device.pause()
        for attempt in range(3):
            root = self.device.ui()
            show = resource(root, "companion_show_character")
            touch = resource(root, "companion_touch_character")
            if clickable(show) and clickable(touch):
                return show, touch
            if attempt != 2:
                self.device.shell("input", "swipe", "540", "1320", "540", "900", "350")
                self.device.pause()
        raise FixtureAssertion("Character settings are not reachable on the service page")

    def return_to_figure_page(self):
        self.device.shell("input", "swipe", "880", "720", "180", "720", "350")

    def tap_figure_head(self, node):
        # Unit transform of the exact synthetic fixture's idle pose, not original geometry.
        left, top, right, bottom = bounds(node)
        center = (left + right) // 2
        head = round((top + bottom) / 2 - 34 * min(right - left, bottom - top) / 220)
        self.device.shell("input", "tap", str(center), str(head))

    def character_settings(self):
        self.stage = "character-disable-touch"
        show, touch = self.open_character_settings()
        require_state(show.get("checked") == "true" and touch.get("checked") == "true",
                      "Expected independent character defaults on")
        self.tap(touch)
        self.return_to_figure_page()
        self.verify_color(TEAL)
        stable = self.wait_for(self.figure)
        require_state(stable.get("clickable") == "false", "Touch-disabled figure is still clickable")
        description = stable.get("content-desc")
        self.tap_figure_head(stable)
        self.device.pause()
        after = self.wait_for(self.figure)
        require_state(after.get("content-desc") == description,
                      "Touch-disabled figure still reacts to an input")
        print("Fixture checkpoint: touch preference leaves figure visible and inert",
              flush=True)

        self.stage = "character-hide-and-cold-reopen"
        show, touch = self.open_character_settings()
        require_state(touch.get("checked") == "false", "Touch setting not retained during navigation")
        self.tap(show)
        self.return_to_figure_page()
        self.device.pause()
        require_state(self.figure(self.device.ui()) is None, "Hidden figure is still exposed")
        self.device.act(PACKAGE, ["cold"])
        self.device.pause()
        require_state(self.figure(self.device.ui()) is None, "Figure reappeared after cold launch")
        show, touch = self.open_character_settings()
        require_state(show.get("checked") == "false" and touch.get("checked") == "false",
                      "Visibility and touch settings not retained across restart")
        self.tap(show)
        self.return_to_figure_page()
        self.verify_color(TEAL)
        stable = self.wait_for(self.figure)
        require_state(stable.get("clickable") == "false",
                      "Showing character should not also re-enable touch")

        self.stage = "character-reenable-touch"
        show, touch = self.open_character_settings()
        self.tap(touch)
        self.return_to_figure_page()
        self.verify_color(TEAL)
        stable = self.wait_for(self.figure)
        require_state(stable.get("clickable") == "true", "Restoring touch did not re-enable input")
        description = stable.get("content-desc")
        self.tap_figure_head(stable)

        def has_reaction(root):
            figure = self.figure(root)
            return figure if figure is not None and figure.get("content-desc") != description else None
        self.wait_for(has_reaction)
        print("Fixture checkpoint: independent settings survive cold reopen and enabled touch reacts",
              flush=True)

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


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--apk", type=Path, required=True)
    parser.add_argument("--verify-only", action="store_true")
    args = parser.parse_args()
    try:
        device = verified_device(args.serial, args.apk)
        if args.verify_only:
            return 0
        journey = Journey(device)
    except Exception:
        print("BLOCKED candidate-only companion fixture at isolate-and-verify", file=sys.stderr)
        return 2
    try:
        journey.replay()
    except FixtureAssertion:
        print("BLOCKED candidate-only companion fixture at " + journey.stage, file=sys.stderr)
        return 1
    except Exception:
        # Only explicit functional assertions can authorize the aggregate to continue.
        print("BLOCKED candidate-only companion fixture at " + journey.stage
              + " (execution or evidence blocked)", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
