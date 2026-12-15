"""Host controls for the candidate-only Settings cancellation boundary."""

from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
import sys
import unittest
from xml.etree import ElementTree as ET

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools" / "verification"))
import guide_settings_cancellation as case


SETTINGS = "com.android.settings/.Settings$HomeSettingsActivity"
HOME = "com.android.launcher3/.Launcher"
CANDIDATE = case.PACKAGE + "/com.android.launcher3.Launcher"


class Guest:
    def __init__(self, fault=None):
        self.fault = fault
        self.phase = "choice"
        self.actions = []
        self.next_count = 0

    def ui(self):
        root = ET.Element("hierarchy")
        active = False

        def node(label, kind="TextView", target=None, **attrs):
            attrs = {k.replace("_", "-"): v for k, v in attrs.items()}
            return ET.SubElement(root, "node", attrib={
                "package": case.PACKAGE, "class": "android.widget." + kind,
                "text": label, "bounds": "[0,0][100,100]" if target != "next" else "[120,0][220,100]",
                "enabled": "true", "clickable": "true" if target else "false", **attrs,
            })

        if self.phase == "choice":
            node(case.HOME_CHOICE)
            active = self.fault != "cleared-choice" or not self.actions
            node("Set", "RadioButton", "radio", checkable="true", checked=str(active).lower())
            if self.fault != "disabled-next" or not self.actions:
                node("Next", "Button", "next")
        elif self.phase == "confirm":
            for text in (case.CONFIRM, "Name", case.PROFILE, "Role", "Employed", "Default Home",
                         "Yes" if self.fault == "wrong-confirmation" else "No"):
                node(text)
        elif self.phase == "agreement":
            node(case.AGREEMENT)
            node("Other terms")
            node("Next", "Button", "next")
        else:
            raise AssertionError("Do not read app controls from Settings")
        return root

    def pause(self):
        pass

    def act(self, package, input_step):
        assert package == case.PACKAGE
        if input_step == ["icon"]:
            return
        assert input_step == ["back"] and self.phase == "settings"
        self.actions.append("back")
        self.phase = "confirm" if self.fault == "auto-advance" else "choice"

    def shell(self, *args):
        if args[:4] == ("cmd", "package", "resolve-activity", "--brief"):
            if args[-1] == "android.settings.HOME_SETTINGS":
                return "unknown/.Fake" if self.fault == "foreign-settings" else SETTINGS
            return (case.PACKAGE + "/.Launcher"
                    if self.phase != "choice" and self.fault == "role-granted" else HOME)
        if args == ("dumpsys", "activity", "activities"):
            current = SETTINGS if self.phase == "settings" else CANDIDATE
            if self.phase == "settings" and self.fault == "unrelated-focus":
                current = "unknown/.Fake"
            return "  mResumedActivity: ActivityRecord{123abc u0 " + current + " t4}"
        if args[:2] == ("input", "tap"):
            if args[-2] == "50":
                return  # Already checked at clean entry.
            assert args[-2] == "170" and self.phase == "choice"
            self.next_count += 1
            self.actions.append("next")
            self.phase = "settings" if self.next_count == 1 else "confirm"
            return
        raise AssertionError(args)


class CancellationTest(unittest.TestCase):
    def test_explicit_second_next_and_back_only(self):
        guest = Guest()
        with redirect_stdout(StringIO()) as output:
            case.Cancellation(guest).cancel()
        self.assertEqual(guest.actions, ["next", "back", "next"])
        self.assertEqual(guest.phase, "confirm")
        self.assertEqual(output.getvalue().count("checkpoint:"), 3)

    def test_fail_closed_on_wrong_owner_or_cancel_state(self):
        for fault, stage, actions in (
                ("foreign-settings", "settings-plan", []),
                ("unrelated-focus", "open-home-settings", ["next"]),
                ("role-granted", "open-home-settings", ["next"]),
                ("auto-advance", "cancel-settings-by-back", ["next", "back"]),
                ("cleared-choice", "cancel-settings-by-back", ["next", "back"]),
                ("disabled-next", "cancel-settings-by-back", ["next", "back"]),
                ("wrong-confirmation", "second-next-home-no", ["next", "back", "next"])):
            with self.subTest(fault=fault), redirect_stdout(StringIO()):
                guest = Guest(fault)
                journey = case.Cancellation(guest)
                with self.assertRaises(ValueError):
                    journey.cancel()
                self.assertEqual(journey.stage, stage)
                self.assertEqual(guest.actions, actions)

    def test_unknown_terms_never_receive_next(self):
        guest = Guest()
        guest.phase = "agreement"
        journey = case.Cancellation(guest)
        journey.wait_title = lambda _: None

        def first_next():
            journey.next = lambda: self.fail("Candidate notice not verified")
        journey.next = first_next
        with self.assertRaises(case.FixtureAssertion):
            journey.open_choice()
        self.assertEqual(guest.actions, [])
        self.assertEqual(journey.stage, "verify-candidate-no-terms")

    def test_missing_or_ambiguous_activity_is_not_inferred(self):
        signal = f"mResumedActivity: ActivityRecord{{ffff u0 {SETTINGS} t4}}"
        self.assertEqual(case.canonical(SETTINGS), case.resumed(signal))
        self.assertIsNone(case.resumed(signal + "\n" + signal))
        self.assertIsNone(case.resumed("previous: " + signal))


if __name__ == "__main__":
    unittest.main()
