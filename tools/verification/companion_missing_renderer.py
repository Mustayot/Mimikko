"""Optional candidate-only journey for Home with the synthetic renderer omitted."""

from io import BytesIO
import subprocess
from xml.etree import ElementTree as ET

from PIL import Image

from companion_fixture import (Journey, MIN_SOLID_PIXELS, PLUM, SIZE, TEAL, bounds, clickable,
                               missing_failure_evidence, require_state, resource)
from classic_parity import require


class MissingRendererFailure(ValueError):
    """Preserve only the fixed stage and evidence class, never a device exception message."""

    def __init__(self, stage, evidence):
        super().__init__(f"Missing-renderer fixture blocked at {stage}")
        self.stage = stage
        self.evidence = evidence


class MissingRendererJourney(Journey):
    """Extend the existing appearance journey without owning device setup or reset."""

    def open_services(self):
        self.device.shell("input", "swipe", "180", "720", "880", "720", "350")

    def find_omission_control(self, checked):
        control = self.scroll_to("bird_omit")
        require_state(self.omission_control(control, checked), "Unexpected omission control")
        return control

    def change_omission(self, control, checked_after, *, trace_omit=False):
        if trace_omit:
            self.stage = "missing-renderer-omit-tap"
        self.tap(control)
        if trace_omit:
            self.stage = "missing-renderer-omit-confirm"

        def settled(root):
            return True if self.omission_control(resource(root, "bird_omit"), checked_after) else None
        self.wait_for(settled)

    @staticmethod
    def omission_control(node, checked):
        return (clickable(node) and node.get("class") == "android.widget.CheckBox"
                and node.get("checkable") == "true" and node.get("checked") == checked)

    def verify_missing_workspace(self, previous_figure):
        left, top, right, bottom = bounds(previous_figure)
        dx, dy = (right - left) // 4, (bottom - top) // 4
        crop = (left + dx, top + dy, right - dx, bottom - dy)

        def observed(root):
            workspace = resource(root, "workspace")
            if (workspace is None or workspace.get("enabled") != "true"
                    or resource(root, "bird_return") is not None or self.figure(root) is not None):
                return None
            wl, wt, wr, wb = bounds(workspace)
            if not (wl <= crop[0] < crop[2] <= wr and wt <= crop[1] < crop[3] <= wb):
                return None
            with Image.open(BytesIO(self.device.run("exec-out", "screencap", "-p"))) as image:
                require(image.size == SIZE, "Unexpected frame size")
                # Decode palette/channel transparency before sampling. Transparent pixels do
                # not show that the Workspace replaced the previously visible figure.
                rgba = image.convert("RGBA").crop(crop)
                require(rgba.getchannel("A").getextrema() == (255, 255), "Nonopaque Workspace sample")
                sample = rgba.convert("RGB")
                histogram = {rgb: count for count, rgb in sample.getcolors(sample.width * sample.height)}
            if any(histogram.get(color, 0) >= MIN_SOLID_PIXELS for color in (PLUM, TEAL)):
                return None
            return True
        self.wait_for(observed)

    def replay(self):
        # Start from persisted teal without repeating the independent settings journey.
        self.replay_appearance()
        self.stage = "missing-renderer-open-settings"
        previous_figure = self.wait_for(self.figure)
        self.open_services()
        self.tap(self.wait_for(lambda root: resource(root, "service_fixture_toggle")))

        self.stage = "missing-renderer-omit-locate"
        control = self.find_omission_control("false")
        self.change_omission(control, "true", trace_omit=True)
        self.stage = "missing-renderer-omit-return-locate"
        return_control = self.scroll_to("bird_return")
        self.stage = "missing-renderer-omit-return-tap"
        self.tap(return_control)

        self.stage = "missing-renderer-workspace"
        self.verify_missing_workspace(previous_figure)

        self.stage = "missing-renderer-navigate"
        self.open_services()
        # This is the same service view, already expanded during this Home session.
        control = self.find_omission_control("true")
        print("Fixture checkpoint: workspace usable without renderer", flush=True)

        self.stage = "missing-renderer-restore"
        self.change_omission(control, "false")
        self.stage = "missing-renderer-restored-teal"
        self.tap(self.scroll_to("bird_return"))
        self.verify_color(TEAL)
        print("Fixture checkpoint: saved teal rendered after renderer restoration", flush=True)


def run(device, *, caller_evidence=None):
    """Run using the caller's verified disposable, freshly installed candidate device."""
    journey = MissingRendererJourney(device)
    try:
        journey.replay()
    except (OSError, subprocess.SubprocessError, ET.ParseError, ValueError) as error:
        evidence = missing_failure_evidence(error)
        # The CLI runner is __main__ and owns the AVD exceptions; the
        # adapter's imported Journey owns its own assertions.
        if evidence == "unclassified" and caller_evidence is not None:
            evidence = caller_evidence(error)
        raise MissingRendererFailure(journey.stage, evidence) from None
