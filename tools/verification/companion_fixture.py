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


def sampled_figure_colors(png, crop, opaque=False):
    with Image.open(BytesIO(png)) as image:
        require(image.size == SIZE, "Unexpected frame size")
        colors = image.crop(crop).convert("RGBA")
        if opaque:
            require(colors.getchannel("A").getextrema() == (255, 255), "Nonopaque Workspace sample")
        colors = colors.convert("RGB")
        return dict((rgb, count) for count, rgb in colors.getcolors(colors.width * colors.height))


def figure_crop(figure):
    left, top, right, bottom = bounds(figure)
    # Restrict evidence to the middle of the previous figure, away from launcher chrome.
    dx, dy = (right - left) // 4, (bottom - top) // 4
    return (left + dx, top + dy, right - dx, bottom - dy)


def color_visible(png, figure, wanted):
    histogram = sampled_figure_colors(png, figure_crop(figure))
    other = TEAL if wanted == PLUM else PLUM
    return histogram.get(wanted, 0) >= MIN_SOLID_PIXELS and histogram.get(other, 0) < MIN_SOLID_PIXELS

class FixtureAssertion(ValueError):
    """A valid observation did not match an expected functional state."""


def require_state(ok, message):
    if not ok:
        raise FixtureAssertion(message)


class FixtureBoundaryError(ValueError):
    """Environment or foreground proof failed; do not run another case."""


class FixtureObservationBlocked(FixtureBoundaryError):
    """A known observation operation failed; only its fixed phase is reported."""

    def __init__(self, phase):
        super().__init__(phase)
        self.phase = phase


class FixtureAVD(Emulator):
    def ui(self):
        remote = "/data/local/tmp/mimikko-fixture-" + str(time.time_ns()) + ".xml"
        phase = "uiautomator-dump"
        try:
            self.shell("uiautomator", "dump", remote)
            phase = "uiautomator-pull"
            data = self.run("exec-out", "cat", remote)
            phase = "uiautomator-xml"
            root = ET.fromstring(data)
        except (OSError, subprocess.SubprocessError, UnicodeError, ET.ParseError, ValueError):
            # Best-effort scoped cleanup must not replace the actual blocked operation.
            try:
                self.shell("rm", "-f", remote)
            except (OSError, subprocess.SubprocessError, UnicodeError, ValueError):
                pass
            raise FixtureObservationBlocked(phase) from None
        try:
            self.shell("rm", "-f", remote)
        except (OSError, subprocess.SubprocessError, UnicodeError, ValueError):
            raise FixtureObservationBlocked("uiautomator-cleanup") from None
        if not (root.tag == "hierarchy" and root.get("rotation") == "0"
                and len(root) == 1 and root[0].get("package") == PACKAGE):
            raise FixtureObservationBlocked("target-foreground")
        return root

    def pause(self):
        time.sleep(0.4)


class Journey:
    def __init__(self, device):
        self.device = device
        self.stage = "launch"

    def wait_for(self, query, attempts=5, blocked=False):
        for _ in range(attempts):
            result = query(self.device.ui())
            if result is not None:
                return result
            self.device.pause()
        if blocked:
            raise FixtureBoundaryError("Required foreground or page proof unavailable")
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

    @staticmethod
    def service_page(root):
        # The recycler or a unique currently exposed control can affirm the page,
        # including after scrolling its title off screen. All matches are owned.
        for key in ("service_grid", "service_fixture_toggle", "companion_show_character",
                    "companion_touch_character", "bird_return"):
            node = resource(root, key)
            if node is not None:
                bounds(node)
                return node
        return None

    @classmethod
    def workspace_page(cls, root):
        node = resource(root, "workspace")
        if (node is not None and node.get("enabled") == "true"
                and cls.service_page(root) is None and cls.offline_button(root) is None):
            bounds(node)
            return node
        return None

    def open_character_settings(self, step):
        self.stage = step + "-origin-home"
        self.wait_for(self.workspace_page, blocked=True)
        self.stage = step + "-open-service-swipe"
        self.device.shell("input", "swipe", "180", "720", "880", "720", "350")
        self.stage = step + "-service-ready"
        self.wait_for(self.service_page, blocked=True)
        # Only scroll once the owned service page is established. Read before
        # each scroll to distinguish missing controls from an unexpected page.
        for attempt in range(3):
            self.stage = step + "-settings-selectors"
            root = self.device.ui()
            if self.service_page(root) is None:
                raise FixtureBoundaryError("Service page no longer owns settings")
            show = resource(root, "companion_show_character")
            touch = resource(root, "companion_touch_character")
            if all(self.character_switch(node) for node in (show, touch)):
                return show, touch
            if attempt != 2:
                self.stage = step + "-settings-scroll"
                if attempt == 0:
                    self.device.shell("input", "swipe", "540", "450", "540", "1500", "280")
                else:
                    self.device.shell("input", "swipe", "540", "1500", "540", "790", "350")
                self.device.pause()
        raise FixtureAssertion("Character settings are not reachable on the service page")

    @staticmethod
    def character_switch(node, checked=None):
        return (clickable(node) and node.get("class") == "android.widget.CheckBox"
                and node.get("checkable") == "true" and node.get("checked") in ("true", "false")
                and (checked is None or node.get("checked") == checked))

    def change_character_setting(self, step, key, node, expected):
        self.stage = step + "-click"
        self.tap(node)
        self.stage = step + "-checked"
        self.wait_for(lambda root: True if self.character_switch(resource(root, key), expected)
                      else None)

    def return_to_figure_page(self, step):
        self.stage = step + "-return-origin-service"
        self.wait_for(self.service_page, blocked=True)
        self.stage = step + "-return-swipe"
        self.device.shell("input", "swipe", "880", "720", "180", "720", "350")
        self.stage = step + "-return-home"
        self.wait_for(self.workspace_page, blocked=True)

    def enter_workspace_cold(self):
        self.stage = "character-hide-cold-launch"
        self.device.act(PACKAGE, ["cold"])
        self.stage = "character-hide-cold-guide-or-home"

        def reachable(root):
            skip = self.offline_button(root)
            return skip if skip is not None else self.workspace_page(root)
        opened = self.wait_for(reachable, blocked=True)
        if offline_home_control(opened):
            self.stage = "character-hide-cold-offline-click"
            self.tap(opened)
        self.stage = "character-hide-cold-home"
        self.wait_for(self.workspace_page, blocked=True)

    def verify_hidden(self, step, crop):
        consecutive = 0
        for _ in range(5):
            self.stage = step + "-workspace"
            root = self.device.ui()
            workspace = self.workspace_page(root)
            if workspace is None:
                raise FixtureBoundaryError("Can't assess visibility outside the Workspace")
            wl, wt, wr, wb = bounds(workspace)
            if not (wl <= crop[0] < crop[2] <= wr and wt <= crop[1] < crop[3] <= wb):
                raise FixtureBoundaryError("Previous figure region not contained by Workspace")
            self.stage = step + "-screen-pixels"
            colors = sampled_figure_colors(self.device.run("exec-out", "screencap", "-p"),
                                           crop, opaque=True)
            node_absent = self.figure(root) is None
            colors_absent = all(colors.get(color, 0) < MIN_SOLID_PIXELS for color in (PLUM, TEAL))
            consecutive = consecutive + 1 if node_absent and colors_absent else 0
            if consecutive >= 2:
                return
            self.device.pause()
        self.stage = step + "-still-rendered"
        raise FixtureAssertion("Hidden character node or pixels remain visible")

    def tap_figure_head(self, node):
        # Unit transform of the exact synthetic fixture's idle pose, not original geometry.
        left, top, right, bottom = bounds(node)
        center = (left + right) // 2
        head = round((top + bottom) / 2 - 34 * min(right - left, bottom - top) / 220)
        self.device.shell("input", "tap", str(center), str(head))

    def character_settings(self):
        step = "character-disable-touch"
        show, touch = self.open_character_settings(step)
        self.stage = step + "-defaults"
        require_state(self.character_switch(show, "true") and self.character_switch(touch, "true"),
                      "Expected independent character defaults on")
        self.change_character_setting(step, "companion_touch_character", touch, "false")
        self.return_to_figure_page(step)
        self.stage = step + "-visible"
        self.verify_color(TEAL)
        stable = self.wait_for(self.figure)
        require_state(stable.get("clickable") == "false", "Touch-disabled figure is still clickable")
        description = stable.get("content-desc")
        self.stage = step + "-fixture-head-input"
        self.tap_figure_head(stable)
        self.device.pause()
        self.stage = step + "-fixture-inert"
        after = self.wait_for(self.figure)
        require_state(after.get("content-desc") == description,
                      "Touch-disabled figure still reacts to an input")
        print("Fixture checkpoint: touch preference leaves figure visible and inert", flush=True)

        step = "character-hide"
        crop = figure_crop(after)
        show, touch = self.open_character_settings(step)
        self.stage = step + "-touch-retained"
        require_state(self.character_switch(touch, "false"), "Touch setting not retained")
        self.change_character_setting(step, "companion_show_character", show, "false")
        self.return_to_figure_page(step)
        self.verify_hidden(step + "-warm", crop)
        self.enter_workspace_cold()
        self.verify_hidden(step + "-cold", crop)

        step = "character-show"
        show, touch = self.open_character_settings(step)
        self.stage = step + "-cold-choices"
        require_state(self.character_switch(show, "false") and self.character_switch(touch, "false"),
                      "Visibility and touch settings not retained across restart")
        self.change_character_setting(step, "companion_show_character", show, "true")
        self.return_to_figure_page(step)
        self.stage = step + "-visible"
        self.verify_color(TEAL)
        stable = self.wait_for(self.figure)
        require_state(stable.get("clickable") == "false",
                      "Showing character should not also re-enable touch")

        step = "character-reenable-touch"
        _, touch = self.open_character_settings(step)
        self.change_character_setting(step, "companion_touch_character", touch, "true")
        self.return_to_figure_page(step)
        self.stage = step + "-visible"
        self.verify_color(TEAL)
        stable = self.wait_for(self.figure)
        require_state(stable.get("clickable") == "true", "Restoring touch did not re-enable input")
        description = stable.get("content-desc")
        self.stage = step + "-fixture-head-input"
        self.tap_figure_head(stable)

        def has_reaction(root):
            figure = self.figure(root)
            return figure if figure is not None and figure.get("content-desc") != description else None
        self.stage = step + "-fixture-reacted"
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
    except FixtureObservationBlocked as error:
        print("BLOCKED candidate-only companion fixture at " + journey.stage
              + " (" + error.phase + ")", file=sys.stderr)
        return 2
    except Exception:
        # Only explicit functional assertions can authorize the aggregate to continue.
        print("BLOCKED candidate-only companion fixture at " + journey.stage
              + " (execution or evidence blocked)", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
