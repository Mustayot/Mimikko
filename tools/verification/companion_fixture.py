"""Verify existing synthetic Home figure via the ordinary launcher icon on a disposable AVD."""

import argparse
from dataclasses import dataclass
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

    def __init__(self, phase, message=None):
        super().__init__(message or phase)
        self.phase = phase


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


class FixtureEvidenceError(FixtureObservationBlocked):
    def __init__(self, evidence, message=None):
        # First-run keeps its coarse allowlisted operation. The companion
        # driver can additionally distinguish specific dump diagnostics.
        phase = {
            Evidence.DUMP: "uiautomator-dump",
            Evidence.IDLE_TIMEOUT: "uiautomator-dump",
            Evidence.NULL_ROOT: "uiautomator-dump",
            Evidence.PULL: "uiautomator-pull",
            Evidence.XML: "uiautomator-xml",
            Evidence.CLEANUP: "uiautomator-cleanup",
            Evidence.FOREGROUND: "target-foreground",
        }.get(evidence, "ui-observation")
        super().__init__(phase, message)
        self.evidence = evidence


@dataclass
class CaptureReceipt:
    # These fields receive fixed buckets, never command output.
    command: str = "not-run"
    signal: str = "not-read"
    pull: str = "not-run"
    xml: str = "not-run"
    cleanup: str = "not-run"

    def line(self, native):
        return (f"observation: command={self.command} signal={self.signal} "
                f"pull={self.pull} xml={self.xml} cleanup={self.cleanup} native={native}")


class ConfirmedNoSnapshot(FixtureEvidenceError):
    """The command completed, but Android explicitly reported no usable snapshot."""


ADB_ERRORS = (OSError, subprocess.SubprocessError, UnicodeError)


def observe(evidence, command, *args):
    try:
        return command(*args)
    except ADB_ERRORS + (ValueError,):
        raise FixtureEvidenceError(evidence) from None


def dump_diagnostic(stderr):
    # Android 9's dump may return without writing XML after either of these exact errors.
    return {
        b"ERROR: could not get idle state.": Evidence.IDLE_TIMEOUT,
        b"ERROR: null root node returned by UiTestAutomationBridge.": Evidence.NULL_ROOT,
    }.get(stderr.strip()) if isinstance(stderr, bytes) else None


LAUNCHER = "com.android.launcher3.Launcher"
LAUNCHER_COMPONENT = PACKAGE + "/" + LAUNCHER


def focus_identity(raw):
    lines = [line.strip() for line in raw.splitlines() if line.lstrip().startswith("mCurrentFocus=")]
    pattern = (r"mCurrentFocus=Window\{([0-9a-fA-F]+) u0 "
               + re.escape(PACKAGE) + r"/([A-Za-z0-9_.$]+)\}")
    match = re.fullmatch(pattern, lines[0]) if len(lines) == 1 else None
    return match.groups() if match else None


def focused_window(device):
    return focus_identity(device.shell("dumpsys", "window", "windows"))


def focused_activity(raw):
    window = focus_identity(raw)
    if window is None or window[1] != LAUNCHER:
        return None
    app = [line.strip() for line in raw.splitlines() if line.lstrip().startswith("mFocusedApp=")]
    # API 28 WMS prints the AppWindowToken's exact ActivityRecord identity and task.
    focus = re.fullmatch(
        r"mFocusedApp=AppWindowToken\{([0-9a-f]+) token=Token\{[0-9a-f]+ "
        r"ActivityRecord\{([0-9a-f]+) u0 " + re.escape(LAUNCHER_COMPONENT)
        + r" t(\d+)\}\}\}", app[0]) if len(app) == 1 else None
    return (window[0], *focus.groups()) if focus else None


def live_activity_tree(raw, owner):
    # The native dump reaches ActivityThread and is not accessibility state.
    # Retain only this structural result; no View strings or ids are logged.
    lines = raw.splitlines()
    headers = [line for line in lines if line.lstrip().startswith(("TASK ", "ACTIVITY "))]
    _, _, record, task = owner
    if (len(headers) != 2 or not re.fullmatch(r"TASK \S+ id=" + task + r" userId=0", headers[0])
            or not re.fullmatch(r"  ACTIVITY " + re.escape(LAUNCHER_COMPONENT)
                                + " " + record + r" pid=[1-9]\d*", headers[1])):
        return False

    def only(prefix, pattern):
        matches = [i for i, line in enumerate(lines) if line.strip().startswith(prefix)]
        return matches[0] if len(matches) == 1 and re.fullmatch(pattern, lines[matches[0]]) else -1

    activity = only("Local Activity ", r"    Local Activity [0-9a-f]+ State:")
    resumed = only("mResumed=", r"      mResumed=true mStopped=false mFinished=false")
    view = only("ViewRoot:", r"    ViewRoot:")
    attached = only("mAdded=", r"      mAdded=true mRemoved=false")
    tree = only("View Hierarchy:", r"    View Hierarchy:")
    trailer = only("Misc:", r"    Misc:")  # Launcher writes this after super.dump().
    return (0 <= activity < resumed < view < attached < tree < tree + 2 < trailer
            and re.fullmatch(r"      DecorView@[0-9a-f]+\[[^\r\n]*\]", lines[tree + 1]) is not None
            and re.fullmatch(r"        [A-Za-z_$][\w.$]*\{[^\r\n]*\}", lines[tree + 2]) is not None
            and not re.search(r"DUMP TIMEOUT|Failure while dumping|RemoteException", raw))


def native_observation(serial):
    """One passive API 28 sample, bounded even if ADB or dumpsys stalls."""
    def read(*args):
        result = subprocess.run(["adb", "-s", serial, "shell", "dumpsys", "-t", "1", *args],
                                capture_output=True, stdin=subprocess.DEVNULL, check=True,
                                timeout=2)
        if result.stderr.strip() or b"DUMP TIMEOUT" in result.stdout:
            raise ValueError("Unusable native diagnostic")
        return result.stdout.decode()

    try:
        owner = focused_activity(read("window", "windows"))
        if owner is None:
            return "unknown"
        tree = read("activity", LAUNCHER_COMPONENT)
        after = focused_activity(read("window", "windows"))
        if after == owner and live_activity_tree(tree, owner):
            return "live-attached"
    except Exception:
        # Diagnostic only. A capture problem cannot replace the original outcome.
        pass
    return "unknown"


class FixtureAVD(Emulator):
    report_capture = False
    capture = None

    def dump(self, remote, *, touch_check=False):
        # Same serial, command, stream capture and deadline as Emulator.run; retain stderr here only.
        try:
            result = subprocess.run(["adb", "-s", self.serial, "shell", "uiautomator", "dump", remote],
                                    capture_output=True, stdin=subprocess.DEVNULL, timeout=60, check=True)
            if self.capture is not None:
                self.capture.command = "zero"
                self.capture.signal = self.signal_bucket(result.stderr)
            result.stdout.decode()
            issue = dump_diagnostic(result.stderr)
            if touch_check and issue is not None:
                # Never pull XML from an explicitly unsuccessful observation.
                raise ConfirmedNoSnapshot(issue)
            if touch_check and result.stderr.strip():
                raise FixtureEvidenceError(Evidence.DUMP)
            return issue
        except ADB_ERRORS as error:
            if self.capture is not None:
                if isinstance(error, subprocess.TimeoutExpired):
                    self.capture.command = "timeout"
                elif isinstance(error, subprocess.CalledProcessError):
                    self.capture.command = "nonzero"
                elif self.capture.command != "zero":
                    self.capture.command = "unknown"
                if self.capture.command != "zero":
                    self.capture.signal = self.signal_bucket(getattr(error, "stderr", None))
            raise FixtureEvidenceError(dump_diagnostic(getattr(error, "stderr", None))
                                       or Evidence.DUMP) from None

    @staticmethod
    def signal_bucket(stderr):
        signal = dump_diagnostic(stderr)
        if signal is not None:
            return signal.value
        if isinstance(stderr, bytes):
            return "other" if stderr.strip() else "none"
        return "not-read"

    def ui(self, *, touch_check=False):
        self.capture = CaptureReceipt() if self.report_capture else None
        try:
            return self.read_ui(touch_check=touch_check)
        except FixtureEvidenceError as error:
            # Associate only the actual failed read; selectors and input failures
            # cannot borrow the last successful (or recovered) observation.
            if self.capture is not None:
                error.capture = self.capture
            raise
        finally:
            self.capture = None

    def capture_step(self, field, evidence, command, *args):
        if self.capture is not None:
            setattr(self.capture, field, "failed")
        result = observe(evidence, command, *args)
        if self.capture is not None:
            setattr(self.capture, field, "ok")
        return result

    def read_ui(self, *, touch_check):
        remote = "/data/local/tmp/mimikko-fixture-" + str(time.time_ns()) + ".xml"
        try:
            dump_issue = self.dump(remote, touch_check=True) if touch_check else self.dump(remote)
            xml = self.capture_step("pull", dump_issue or Evidence.PULL,
                                    self.run, "exec-out", "cat", remote)
            if self.capture is not None:
                self.capture.xml = "failed"
            try:
                root = ET.fromstring(xml)
            except (ET.ParseError, LookupError, ValueError):
                raise FixtureEvidenceError(dump_issue or Evidence.XML) from None
            if self.capture is not None:
                self.capture.xml = "ok"
        except Exception as primary:
            # Never recover an explicitly empty capture unless its cleanup succeeded.
            try:
                self.capture_step("cleanup", Evidence.CLEANUP, self.shell, "rm", "-f", remote)
            except FixtureEvidenceError:
                if isinstance(primary, ConfirmedNoSnapshot):
                    raise
            raise
        self.capture_step("cleanup", Evidence.CLEANUP, self.shell, "rm", "-f", remote)
        if not (root.tag == "hierarchy" and root.get("rotation") == "0"
                and len(root) == 1 and root[0].get("package") == PACKAGE):
            raise FixtureEvidenceError(Evidence.FOREGROUND)
        return root

    def pause(self):
        time.sleep(0.4)


class Journey:
    def __init__(self, device):
        self.device = device
        self.stage = "launch"
        self.touch_recapture_used = False
        self.initial_plum_observed = False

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

    def scroll_to(self, key, *, trace_teal=False):
        # Only fixed markers: never include selectors, node contents or shell output.
        previous = "toggle"
        for attempt in range(1, 6):
            if trace_teal:
                self.stage = f"select-teal-locate-read-{attempt}-after-{previous}"
            node = resource(self.device.ui(), key)
            if clickable(node):
                return node
            state = "missing" if node is None else "unavailable"
            if attempt != 5:
                if trace_teal:
                    self.stage = f"select-teal-locate-scroll-{attempt}-{state}"
                observe(Evidence.SWIPE, self.device.shell,
                        "input", "swipe", "540", "1520", "540", "620", "350")
                self.device.pause()
                previous = f"scroll-{state}"
        if trace_teal:
            self.stage = f"select-teal-locate-exhausted-{state}"
        raise FixtureAssertion("Fixture control not visible")

    def replay(self):
        self.replay_appearance()
        self.character_settings()

    def replay_appearance(self):
        self.enter(cold=False)
        self.stage = "initial-plum"
        self.verify_color(PLUM)
        self.initial_plum_observed = True
        print("Fixture checkpoint: initial plum rendered", flush=True)

        self.stage = "open-service-fixtures"
        self.device.shell("input", "swipe", "180", "720", "880", "720", "350")
        toggle = self.wait_for(lambda root: resource(root, "service_fixture_toggle"))
        self.stage = "open-service-fixtures-toggle"
        self.tap(toggle)

        control = self.scroll_to("bird_teal", trace_teal=True)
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

    @classmethod
    def touch_settings_pair(cls, root):
        # Services can be scrolled past its grid or developer toggle. Require its
        # named native settings slot and one direct sibling pair instead.
        workspace = resource(root, "workspace")
        slot = resource(root, "service_role_settings")
        show = resource(root, "companion_show_character")
        touch = resource(root, "companion_touch_character")
        if (cls.offline_button(root) is not None or workspace is None
                or workspace.get("enabled") != "true" or slot is None
                or slot.get("class") != "android.widget.FrameLayout"
                or not any(node is slot for node in workspace.iter("node"))
                or not cls.character_switch(show) or not cls.character_switch(touch)):
            raise FixtureEvidenceError(Evidence.FOREGROUND)

        # API 28's uncompressed dump includes visible non-important layout
        # ancestors. Do not infer shared ownership from flattened controls.
        owners = [group for group in slot if group.tag == "node"
                  and group.get("package") == PACKAGE
                  and group.get("class") == "android.widget.LinearLayout"
                  and show in group and touch in group]
        if len(owners) != 1:
            raise FixtureEvidenceError(Evidence.FOREGROUND)
        group = owners[0]
        if list(group).index(show) >= list(group).index(touch):
            raise FixtureEvidenceError(Evidence.FOREGROUND)

        def inside(outer, inner):
            ol, ot, oright, ob = outer
            il, it, ir, ib = inner
            return ol <= il < ir <= oright and ot <= it < ib <= ob

        region = bounds(group)
        slot_bounds = bounds(slot)
        show_bounds, touch_bounds = bounds(show), bounds(touch)
        if (not inside(bounds(workspace), slot_bounds) or not inside(slot_bounds, region)
                or not all(inside(region, row) and row[0] <= 180 < 880 < row[2]
                           for row in (show_bounds, touch_bounds))
                or show_bounds[3] > touch_bounds[1]):
            # Both match_parent rows must expose the two existing swipe x anchors;
            # a clipped edge preview or overlapping rows cannot prove Services.
            raise FixtureEvidenceError(Evidence.FOREGROUND)
        return show, touch

    def change_touch_setting(self, step, expected):
        """Only the two Services touch-row observations may reacquire one null root."""
        self.stage = step + "-click"
        owner = focused_window(self.device)
        if owner is None or owner[1] != LAUNCHER:
            raise FixtureEvidenceError(Evidence.FOREGROUND)

        def same_window():
            if focused_window(self.device) != owner:
                raise FixtureEvidenceError(Evidence.FOREGROUND)

        def read_pair():
            same_window()
            root = self.device.ui(touch_check=True)
            same_window()
            return self.touch_settings_pair(root)

        # Tie a fresh actionable row and the input to the same pre-tap owner.
        show, touch = read_pair()
        require_state(self.character_switch(show, "true") and touch.get("checked") != expected,
                      "Unexpected character settings before touch change")
        self.tap(touch)
        self.stage = step + "-checked"
        for attempt in range(5):
            recovered = False
            try:
                show, touch = read_pair()
            except ConfirmedNoSnapshot as error:
                if error.evidence is not Evidence.NULL_ROOT or self.touch_recapture_used:
                    raise
                self.touch_recapture_used = True
                recovered = True
                show, touch = read_pair()  # Independent path and evidence; no input.
            require_state(self.character_switch(show, "true"), "Touch change also hid character")
            if self.character_switch(touch, expected):
                return
            if recovered or attempt == 4:
                raise FixtureAssertion("Expected touch setting not observed")
            self.device.pause()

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
        self.change_touch_setting(step, "false")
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
        self.open_character_settings(step)
        self.change_touch_setting(step, "true")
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


def verified_device(serial, apk, device_class=FixtureAVD):
    """Verify the one candidate APK on the existing isolated device profile."""
    links = subprocess.run(["ip", "-o", "link", "show"], capture_output=True, check=True,
                           timeout=4).stdout.splitlines()
    require(len(links) == 1 and re.match(rb"^\d+: lo:", links[0]),
            "Isolated loopback-only namespace required")
    device = device_class(serial)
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
        # The ordinary synthetic companion case is the only diagnostic observer.
        device.report_capture = True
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
        message = ("BLOCKED candidate-only companion fixture at " + journey.stage
                   + " (evidence=" + error.evidence.value + ")")
        receipt = getattr(error, "capture", None)
        if receipt is not None:
            native = native_observation(device.serial)
            control = "observed" if journey.initial_plum_observed else "not-observed"
            message += " (" + receipt.line(native) + " initial-plum=" + control + ")"
        print(message, file=sys.stderr)
        return 2
    except Exception:
        # Only explicit functional assertions can authorize the aggregate to continue.
        print("BLOCKED candidate-only companion fixture at " + journey.stage
              + " (execution or evidence blocked)", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
