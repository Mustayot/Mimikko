"""Synthetic controls for identifying a pinned WebView without clicking it."""
from pathlib import Path
import sys
import unittest
from xml.etree import ElementTree as ET

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools" / "verification"))
import l1_agreement_visibility as visibility


APP = visibility.PACKAGE
PROFILE = "b" * 64


def node(parent, key=None, *, package=APP, bounds="[0,0][1080,1920]", kind="android.view.View",
         text="", active=False, visible=True):
    args = {"package": package, "bounds": bounds, "class": kind, "text": text,
            "enabled": "true", "clickable": str(active).lower(), "visible-to-user": str(visible).lower()}
    if key:
        args["resource-id"] = package + ":id/" + key
    return ET.SubElement(parent, "node", args)


def page(*, named=False, heading=True, marker="inside", left=40, wrong_id=None, extra_web=False):
    root = ET.Element("hierarchy", {"rotation": "0"})
    app = node(root)
    host = node(app, "aej")
    title = node(host, "t6", bounds="[50,80][1050,135]")
    if heading:
        node(title, bounds="[65,90][380,128]", kind="android.widget.TextView",
             text=visibility.NATIVE_TITLE)
    footer = node(host, "a26", bounds="[50,1600][1030,1790]")
    node(footer, "c4", bounds="[55,1620][290,1740]", active=True, text="private caption one")
    node(footer, "c5", bounds="[770,1620][1025,1740]", active=True, text="private caption two")
    web = node(host, wrong_id or ("af2" if named else None), bounds=f"[{left},161][1040,1550]",
               kind="android.webkit.WebView")
    if marker == "inside":
        node(web, bounds="[60,420][650,490]", text="1    " + visibility.SECTION_TITLE)
    elif marker == "outside":
        node(host, bounds="[60,420][650,490]", text=visibility.SECTION_TITLE)
    elif marker == "hidden":
        node(web, bounds="[60,420][650,490]", text=visibility.SECTION_TITLE, visible=False)
    elif marker == "unowned":
        node(web, package="example.foreign", bounds="[60,420][650,490]", text=visibility.SECTION_TITLE)
    if extra_web:
        node(host, bounds="[40,161][1040,1550]", kind="android.webkit.WebView")
    return ET.tostring(root)


def welcome():
    root = ET.Element("hierarchy", {"rotation": "0"})
    host = node(node(root), "aej")
    node(host, "e_", bounds="[430,1650][650,1770]", active=True)
    return ET.tostring(root)


class Device:
    def __init__(self, profile=PROFILE):
        self.actions = []
        self._profile = profile

    def profile(self):
        return self._profile

    def installed(self, track, pin):
        assert track == "l1" and pin == visibility.classic.L1

    def act(self, package, steps):
        assert package == APP and steps == ["tap", 540, 1710]
        self.actions.append(steps)


class IdentificationTest(unittest.TestCase):
    def run_capture(self, images, profile=PROFILE):
        events = []
        device = Device(profile)
        images = iter(images)
        outcome = visibility.observe_only(device, {"profile": PROFILE}, lambda _: next(images),
                                          lambda _: None, events.append)
        return outcome, events, device.actions

    def test_anchor_persists_as_id_disappears(self):
        outcome, events, actions = self.run_capture(
            [welcome(), welcome(), page(named=True, marker="none"), page(), page()])
        self.assertIsNone(outcome)
        self.assertIn("L1 OBSERVED agreement-visible-id-absent", events)
        self.assertIn("L1 ANCHOR matched", events)
        self.assertEqual(actions, [["tap", 540, 1710]])
        for marked in (visibility.NATIVE_TITLE, visibility.SECTION_TITLE, "private caption"):
            self.assertNotIn(marked, "\n".join(events))

    def test_two_independently_identified_anonymous_samples_are_distinct_from_anchor(self):
        outcome, events, actions = self.run_capture([welcome(), welcome(), page(), page()])
        self.assertIsNone(outcome)
        self.assertIn("L1 ANCHOR not-observed", events)
        self.assertEqual(len(actions), 1)

    def test_heading_marker_visibility_chrome_and_ownership_are_required(self):
        for mismatch in (page(heading=False), page(marker="outside"), page(marker="hidden"),
                         page(marker="unowned"), page(wrong_id="other"), page(extra_web=True)):
            with self.subTest(mismatch=mismatch):
                outcome, events, actions = self.run_capture([welcome(), welcome()] + [mismatch] * 6)
                self.assertEqual(outcome, "document-visibility")
                self.assertNotIn("L1 OBSERVED agreement-visible-id-absent", events)
                self.assertEqual(len(actions), 1)

    def test_named_anchor_cannot_follow_a_moved_viewport(self):
        outcome, events, actions = self.run_capture(
            [welcome(), welcome(), page(named=True, marker="none"), page(left=51)])
        self.assertEqual(outcome, "frame-changed")
        self.assertEqual(actions, [["tap", 540, 1710]])
        self.assertNotIn("L1 OBSERVED agreement-visible-id-absent", events)

    def test_profile_drift_does_not_report_agreement(self):
        device = Device()
        images = iter([welcome(), welcome(), page(), page()])
        events = []

        def capture(_):
            frame = next(images)
            if device.actions:
                device._profile = "changed"
            return frame

        outcome = visibility.observe_only(device, {"profile": PROFILE}, capture,
                                          lambda _: None, events.append)
        self.assertEqual(outcome, "profile")
        self.assertFalse(any("agreement-visible" in event for event in events))
        self.assertEqual(device.actions, [["tap", 540, 1710]])

    def test_never_tap_on_invalid_profile_or_initial_pane(self):
        for profile, frames, reason in (("different", [], "profile"), (PROFILE, [page()] * 5, "welcome")):
            outcome, _, actions = self.run_capture(frames, profile)
            self.assertEqual(reason, outcome)
            self.assertEqual([], actions)


if __name__ == "__main__":
    unittest.main()
