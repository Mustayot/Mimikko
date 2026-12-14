"""Host negative controls for the candidate-only Android journey, not Android evidence."""

from io import BytesIO
from pathlib import Path
import sys
import unittest
from xml.etree import ElementTree as ET

from PIL import Image

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/verification"))
import companion_fixture as fixture


FIGURE = {"content-desc": fixture.FINCH + "1", "bounds": "[0,0][1080,1920]"}


def xml(*attributes):
    root = ET.Element("hierarchy")
    for attributes in attributes:
        ET.SubElement(root, "node", {"package": fixture.PACKAGE, **attributes})
    return root


def control(key, top, **attributes):
    return {"resource-id": fixture.PACKAGE + ":id/" + key, "enabled": "true",
            "clickable": "true", "bounds": f"[100,{top}][900,{top + 100}]", **attributes}


def frame(*colors):
    image = Image.new("RGB", fixture.SIZE, (255, 255, 255))
    for index, color in enumerate(colors):
        image.paste(color, (400 + 20 * index, 930, 415 + 20 * index, 945))
    result = BytesIO()
    image.save(result, "PNG")
    return result.getvalue()


class AVD:
    def __init__(self, persist=True, ambiguous=False, capitalize=False):
        self.screen = "guide"
        self.checked = False
        self.plum = frame(fixture.PLUM)
        self.teal = frame(fixture.TEAL)
        self.persist = persist
        self.ambiguous = ambiguous
        self.events = []
        self.guide_label = fixture.SKIP.upper() if capitalize else fixture.SKIP

    def act(self, package, action):
        assert package == fixture.PACKAGE
        self.events.append(action[0])
        self.screen = "guide"
        if action == ["cold"] and not self.persist:
            self.checked = False

    def ui(self):
        if self.screen == "guide":
            return xml({"text": self.guide_label, "class": "android.widget.Button",
                        "bounds": "[100,1600][900,1700]",
                        "enabled": "true", "clickable": "true"})
        if self.screen == "home":
            return xml(FIGURE)
        if self.screen == "services":
            return xml(control("service_fixture_toggle", 100))
        teal = control("bird_teal", 300, checkable="true",
                       checked="true" if self.checked else "false")
        back = control("bird_return", 700)
        return xml(teal, back, teal) if self.ambiguous else xml(teal, back)

    def shell(self, *command):
        assert command[:1] == ("input",)
        if command[1] == "swipe" and self.screen == "home":
            self.events.append("services")
            self.screen = "services"
        elif command[1] == "tap" and self.screen == "guide" and command[3] == "1650":
            self.events.append("offline-home")
            self.screen = "home"
        elif command[1] == "tap" and self.screen == "services" and command[3] == "150":
            self.events.append("toggle")
            self.screen = "options"
        elif command[1] == "tap" and self.screen == "options" and command[3] == "350":
            self.events.append("choose-teal")
            self.checked = True
        elif command[1] == "tap" and self.screen == "options" and command[3] == "750":
            self.events.append("return")
            self.screen = "home"
        else:
            raise AssertionError("Tap outside a fixture control")

    def run(self, *args):
        assert args == ("exec-out", "screencap", "-p") and self.screen == "home"
        return self.teal if self.checked else self.plum

    def pause(self):
        pass


class FixtureControls(unittest.TestCase):
    def test_requires_render_before_after_return_and_after_cold(self):
        avd = AVD()
        fixture.Journey(avd).replay()
        self.assertEqual(avd.events, ["icon", "offline-home", "services", "toggle", "choose-teal",
                                      "return", "cold", "offline-home"])

    def test_capitalized_android_button_reaches_home_on_both_icon_entries(self):
        avd = AVD(capitalize=True)
        fixture.Journey(avd).replay()
        self.assertEqual(avd.events.count("offline-home"), 2)
        self.assertEqual(avd.events[-2:], ["cold", "offline-home"])

    def test_offline_label_does_not_match_other_windows_or_non_button_text(self):
        button = {"class": "android.widget.Button", "text": fixture.SKIP.upper(),
                  "enabled": "true", "clickable": "true"}
        for node in [{"class": "android.widget.TextView"}, {"enabled": "false"},
                     {"package": "org.example.fixture"}, {"text": "GO TO HOME"}]:
            with self.subTest(node=node):
                self.assertIsNone(fixture.Journey.offline_button(xml({**button, **node})))

    def test_checked_preference_does_not_pass_if_figure_does_not_change(self):
        avd = AVD()
        avd.teal = avd.plum
        journey = fixture.Journey(avd)
        with self.assertRaisesRegex(ValueError, "Expected state"):
            journey.replay()
        self.assertEqual(journey.stage, "return-teal")

    def test_color_reset_after_cold_is_not_a_pass(self):
        avd = AVD(persist=False)
        journey = fixture.Journey(avd)
        with self.assertRaisesRegex(ValueError, "Expected state"):
            journey.replay()
        self.assertEqual(journey.stage, "cold-reopen-teal")

    def test_ambiguous_checkbox_refuses_to_tap(self):
        avd = AVD(ambiguous=True)
        with self.assertRaisesRegex(ValueError, "Ambiguous fixture control"):
            fixture.Journey(avd).replay()
        self.assertNotIn("choose-teal", avd.events)

    def test_mixed_colors_and_wrong_owner_are_not_evidence(self):
        self.assertFalse(fixture.color_visible(frame(fixture.PLUM, fixture.TEAL),
                                               ET.Element("node", FIGURE), fixture.TEAL))
        foreign = xml({**FIGURE, "package": "org.example.fixture"})
        self.assertIsNone(fixture.Journey.figure(foreign))
