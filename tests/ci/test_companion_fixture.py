"""Host negative controls for the candidate-only Android journey, not Android evidence."""

from io import BytesIO
from pathlib import Path
import sys
import unittest
from unittest import mock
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

    def focus(self):
        return None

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


class CharacterAVD(AVD):
    def __init__(self, ignore_touch=False, reset_settings=False, still_drawn=None,
                 linger_guide=False, wrong_service=False):
        super().__init__()
        self.show = True
        self.touch = True
        self.taps = 0
        self.cold = 0
        self.ignore_touch = ignore_touch
        self.reset_settings = reset_settings
        self.still_drawn = still_drawn
        self.linger_guide = linger_guide
        self.wrong_service = wrong_service
        self.blank = frame()
        self.hidden_samples = []

    def act(self, package, action):
        if action == ["cold"]:
            self.cold += 1
        # Starting the activity does not prove entry to Home, including the second cold start.
        super().act(package, action)
        if self.cold == 2 and self.reset_settings:
            self.show = self.touch = True

    def ui(self):
        if self.screen == "services":
            switch = {"checkable": "true", "class": "android.widget.CheckBox"}
            settings = [control("companion_show_character", 850, **switch,
                                checked=str(self.show).lower()),
                        control("companion_touch_character", 1000, **switch,
                                checked=str(self.touch).lower())]
            return xml(control("service_fixture_toggle", 100), *settings)
        if self.screen == "home":
            workspace = {"resource-id": fixture.PACKAGE + ":id/workspace", "enabled": "true",
                         "bounds": FIGURE["bounds"]}
            if not self.show:
                return xml(workspace)
            return xml(workspace, {**FIGURE, "clickable": str(self.touch).lower(),
                                  "content-desc": FIGURE["content-desc"] + f" · {self.taps} touches"})
        return super().ui()

    def shell(self, *command):
        if (self.wrong_service and self.cold == 1 and self.screen == "home"
                and command[:2] == ("input", "swipe")):
            # Same package and a stable XML dump, but never the target service page.
            return
        if (self.linger_guide and self.cold == 2 and self.screen == "guide"
                and command[:2] == ("input", "tap")):
            self.events.append("offline-home-blocked")
        elif command[:2] == ("input", "swipe") and self.screen == "services":
            if command[2] == command[4]:
                assert command[3] != command[5]
            else:
                assert command[2:6] == ("880", "720", "180", "720")
                self.screen = "home"
        elif command[:2] == ("input", "tap") and self.screen == "services" and command[3] == "900":
            self.show = not self.show
        elif command[:2] == ("input", "tap") and self.screen == "services" and command[3] == "1050":
            self.touch = not self.touch
        elif command[:2] == ("input", "tap") and self.screen == "home":
            assert command[2] == "540" and 790 < int(command[3]) < 800
            if self.touch or self.ignore_touch:
                self.taps += 1
        else:
            super().shell(*command)

    def run(self, *args):
        if not self.show:
            assert self.screen == "home" and args == ("exec-out", "screencap", "-p")
            self.hidden_samples.append(self.cold)
            if self.still_drawn == self.cold:
                return self.teal if self.cold == 1 else self.plum
            return self.blank
        return super().run(*args)


class FixtureControls(unittest.TestCase):
    def test_teal_lookup_reports_exact_snapshot_without_new_device_commands(self):
        class LocateAVD:
            def __init__(self, states):
                self.states = iter(states)
                self.commands = []

            def ui(self):
                self.commands.append("read")
                state = next(self.states)
                if state == "root-unavailable":
                    raise fixture.FixtureEvidenceError(fixture.Evidence.NULL_ROOT)
                if state == "missing":
                    return xml(control("service_fixture_toggle", 100))
                return xml(control("bird_teal", 300, enabled=str(state == "ready").lower()))

            def shell(self, *args):
                assert args == ("input", "swipe", "540", "1520", "540", "620", "350")
                self.commands.append("scroll")

            def pause(self):
                self.commands.append("settle")

        cases = (
            (["root-unavailable"], "read-1-after-toggle", ["read"]),
            (["missing", "root-unavailable"], "read-2-after-scroll-missing",
             ["read", "scroll", "settle", "read"]),
            (["unavailable", "root-unavailable"], "read-2-after-scroll-unavailable",
             ["read", "scroll", "settle", "read"]),
        )
        for states, suffix, commands in cases:
            with self.subTest(suffix=suffix):
                avd = LocateAVD(states)
                journey = fixture.Journey(avd)
                with self.assertRaises(fixture.FixtureEvidenceError) as error:
                    journey.scroll_to("bird_teal", trace_teal=True)
                self.assertIs(error.exception.evidence, fixture.Evidence.NULL_ROOT)
                self.assertEqual(journey.stage, f"select-teal-locate-{suffix}")
                self.assertEqual(avd.commands, commands)

        for states, will_find in ((["missing", "ready"], True), (["missing"] * 5, False)):
            command_logs = []
            for trace in (False, True):
                avd = LocateAVD(states)
                journey = fixture.Journey(avd)
                if will_find:
                    self.assertTrue(fixture.clickable(journey.scroll_to("bird_teal", trace_teal=trace)))
                else:
                    with self.assertRaises(fixture.FixtureAssertion):
                        journey.scroll_to("bird_teal", trace_teal=trace)
                    if trace:
                        self.assertEqual(journey.stage, "select-teal-locate-exhausted-missing")
                command_logs.append(avd.commands)
            self.assertEqual(*command_logs)

    def test_character_preferences_and_ignored_touch(self):
        avd = CharacterAVD()
        fixture.Journey(avd).replay()
        self.assertEqual((avd.cold, avd.taps, avd.show, avd.touch), (2, 1, True, True))
        self.assertEqual(avd.events.count("offline-home"), 3)
        self.assertEqual(avd.hidden_samples, [1, 1, 2, 2])

    def test_character_rejects_visual_only_touch_setting(self):
        journey = fixture.Journey(CharacterAVD(ignore_touch=True))
        with self.assertRaisesRegex(fixture.FixtureAssertion, "still reacts"):
            journey.replay()
        self.assertEqual(journey.stage, "character-disable-touch-fixture-inert")

    def test_character_rejects_show_reset_on_cold_reopen(self):
        journey = fixture.Journey(CharacterAVD(reset_settings=True))
        with self.assertRaisesRegex(fixture.FixtureAssertion, "node or pixels"):
            journey.replay()
        self.assertEqual(journey.stage, "character-hide-cold-still-rendered")

    def test_character_rejects_hidden_node_but_drawn_pixels_before_or_after_cold(self):
        for cold, stage in [(1, "warm"), (2, "cold")]:
            with self.subTest(stage=stage):
                journey = fixture.Journey(CharacterAVD(still_drawn=cold))
                with self.assertRaisesRegex(fixture.FixtureAssertion, "node or pixels"):
                    journey.replay()
                self.assertEqual(journey.stage, "character-hide-" + stage + "-still-rendered")

    def test_character_never_treats_guide_as_hidden_workspace(self):
        avd = CharacterAVD(linger_guide=True)
        journey = fixture.Journey(avd)
        with self.assertRaises(fixture.FixtureBoundaryError):
            journey.replay()
        self.assertEqual(journey.stage, "character-hide-cold-home")
        self.assertEqual(avd.hidden_samples, [1, 1])

    def test_character_never_scrolls_unproven_service_page(self):
        journey = fixture.Journey(CharacterAVD(wrong_service=True))
        with self.assertRaises(fixture.FixtureBoundaryError):
            journey.replay()
        self.assertEqual(journey.stage, "character-disable-touch-service-ready")

    def test_ui_observation_reports_only_fixed_failed_operation(self):
        class FailedDevice(fixture.FixtureAVD):
            def __init__(self, phase):
                self.phase = phase

            def dump(self, remote):
                return fixture.observe(fixture.Evidence.DUMP, self.shell, "uiautomator", "dump", remote)

            def shell(self, verb, *_):
                if self.phase == {"uiautomator": "uiautomator-dump",
                                  "rm": "uiautomator-cleanup"}[verb]:
                    raise OSError("do not expose raw transport output")

            def run(self, *_):
                if self.phase == "uiautomator-pull":
                    raise OSError("do not expose raw transport output")
                if self.phase == "uiautomator-xml":
                    return b"not XML"
                owner = "org.example.other" if self.phase == "target-foreground" else fixture.PACKAGE
                return f'<hierarchy rotation="0"><node package="{owner}" /></hierarchy>'.encode()

        for phase in ("uiautomator-dump", "uiautomator-pull", "uiautomator-xml",
                      "uiautomator-cleanup", "target-foreground"):
            with self.subTest(phase=phase), self.assertRaises(fixture.FixtureObservationBlocked) as error:
                FailedDevice(phase).ui()
            self.assertEqual(error.exception.phase, phase)
            self.assertEqual(str(error.exception), phase)

    def test_activity_identity_changes_with_window_app_token_record_or_task(self):
        component = fixture.LAUNCHER_COMPONENT
        def sample(window="aa", token="bb", record="cc", task="11"):
            return (f"  mCurrentFocus=Window{{{window} u0 {component}}}\n"
                    f"  mFocusedApp=AppWindowToken{{{token} token=Token{{dd ActivityRecord{{{record} u0 "
                    f"{component} t{task}}}}}}}")
        identity = fixture.focused_activity(sample())
        self.assertEqual(identity, ("aa", "bb", "cc", "11"))
        for k in ("window", "token", "record", "task"):
            self.assertNotEqual(identity, fixture.focused_activity(sample(**{k: "99"})))
        self.assertIsNone(fixture.focused_activity(sample() + "\n" + sample()))
        self.assertIsNone(fixture.focused_activity(sample().replace(component, "other/app")))

    def test_only_zero_exit_exact_null_and_cleaned_file_can_be_reacquired(self):
        marker = b"ERROR: null root node returned by UiTestAutomationBridge."
        dev = fixture.FixtureAVD("emulator-5554")
        import subprocess
        for code, stderr, cleanup, recoverable in (
                (0, marker, True, True), (1, marker, True, False),
                (0, marker, False, False), (0, b"another failure", True, False)):
            with self.subTest(code=code, cleanup=cleanup, stderr=stderr):
                def run(*args, **kwargs):
                    if code:
                        raise subprocess.CalledProcessError(code, "adb", stderr=stderr)
                    return subprocess.CompletedProcess(args, code, b"", stderr)
                with mock.patch.object(fixture.subprocess, "run", side_effect=run), \
                     mock.patch.object(dev, "run", side_effect=OSError), \
                     mock.patch.object(dev, "shell", side_effect=None if cleanup else OSError) as clean:
                    with self.assertRaises(fixture.FixtureEvidenceError) as err:
                        dev.ui(watch_null_root=True)
                    self.assertEqual(isinstance(err.exception, fixture.CleanNullRoot), recoverable)
                    clean.assert_called_once()

    def test_normal_fresh_xml_keeps_baseline_stderr_policy_but_recovery_is_strict(self):
        dev = fixture.FixtureAVD("emulator-5554")
        warning = b"unrecognized utility warning"
        result = fixture.subprocess.CompletedProcess(["adb"], 0, b"", warning)
        valid = b'<hierarchy rotation="0"><node package="org.mimikko.launcher"/></hierarchy>'
        foreign = valid.replace(b"org.mimikko.launcher", b"other.app")
        with mock.patch.object(fixture.subprocess, "run", return_value=result), \
             mock.patch.object(dev, "shell", return_value=b""):
            with mock.patch.object(dev, "run", return_value=valid) as pull:
                self.assertEqual(dev.ui(watch_null_root=True).tag, "hierarchy")
                pull.assert_called_once()
                pull.reset_mock()
                with self.assertRaises(fixture.FixtureEvidenceError) as err:
                    dev.ui(recovery_read=True)
                self.assertEqual(err.exception.evidence, fixture.Evidence.DUMP)
                self.assertNotIsInstance(err.exception, fixture.CleanNullRoot)
                pull.assert_not_called()
            for invalid in (b"", b"not XML", foreign):
                with self.subTest(invalid=invalid), mock.patch.object(dev, "run", return_value=invalid):
                    with self.assertRaises(fixture.FixtureEvidenceError) as err:
                        dev.ui(watch_null_root=True)
                    self.assertNotIsInstance(err.exception, fixture.CleanNullRoot)

    def test_missing_or_changed_focus_proof_never_overrules_ordinary_xml_or_allows_retry(self):
        class Probe(AVD):
            def __init__(self, unavailable_at, sample, null_root):
                super().__init__()
                self.unavailable_at = unavailable_at
                self.sample = sample
                self.null_root = null_root
                self.probes = 0
                self.confirmations = []

            def focus(self):
                self.probes += 1
                return self.sample if self.probes == self.unavailable_at else ("a", "b", "c", "1")

            def ui(self, *, watch_null_root=False, recovery_read=False):
                root = super().ui()
                if self.screen != "options":
                    return root
                slot = ET.SubElement(root, "node",
                                     {"package": fixture.PACKAGE, **control("service_role_fixture", 0),
                                      "class": "android.widget.FrameLayout"})
                for node in list(root)[:-1]:
                    root.remove(node)
                    slot.append(node)
                fixture.resource(root, "bird_teal").set("class", "android.widget.CheckBox")
                if self.checked and not self.confirmations:
                    self.confirmations.append((watch_null_root, recovery_read))
                    if self.null_root:
                        marker = fixture.CleanNullRoot if watch_null_root else fixture.FixtureEvidenceError
                        raise marker(fixture.Evidence.NULL_ROOT)
                elif self.checked and (watch_null_root or recovery_read):
                    self.confirmations.append((watch_null_root, recovery_read))
                return root

        # Proof absent before locating, immediately before tapping, or before
        # the first post-tap read. Also test a positively different Launcher token.
        for attempt, sample in ((1, None), (2, None), (3, None), (2, ("x", "b", "c", "1"))):
            for null in (False, True):
                with self.subTest(probe=attempt, sample=sample, null=null):
                    device = Probe(attempt, sample, null)
                    if null:
                        with self.assertRaises(fixture.FixtureEvidenceError) as err:
                            fixture.Journey(device).replay_appearance()
                        self.assertEqual(err.exception.evidence, fixture.Evidence.NULL_ROOT)
                        self.assertNotIn("return", device.events)
                    else:
                        fixture.Journey(device).replay_appearance()
                        self.assertIn("cold", device.events)
                    self.assertEqual(device.confirmations, [(False, False)])
                    self.assertEqual(device.events.count("choose-teal"), 1)

    def test_teal_reacquisition_is_owned_read_only_and_bounded(self):
        class Probe(AVD):
            def __init__(self, mode):
                super().__init__()
                self.mode = mode
                self.reads = 0
                self.owner = ("a", "b", "c", "1")

            def focus(self):
                return self.owner

            def ui(self, *, watch_null_root=False, recovery_read=False):
                root = super().ui()
                if self.screen != "options":
                    return root
                slot = ET.SubElement(root, "node",
                                     {"package": fixture.PACKAGE, **control("service_role_fixture", 0),
                                      "class": "android.widget.FrameLayout"})
                for node in list(root)[:-1]:
                    root.remove(node)
                    slot.append(node)
                node = fixture.resource(root, "bird_teal")
                node.set("class", "android.widget.CheckBox")
                if watch_null_root or recovery_read:
                    self.reads += 1
                    if self.mode in ("saving", "save-stuck"):
                        assert node.get("checked") == "true"
                        if self.mode == "save-stuck" or self.reads == 1:
                            node.set("enabled", "false")
                        return root
                    if self.reads == 1:
                        if self.mode == "changed":
                            self.owner = ("b", "b", "c", "1")
                        if self.mode == "lost-proof":
                            self.owner = None
                        if self.mode in ("cleanup", "nonzero"):
                            raise fixture.FixtureEvidenceError(fixture.Evidence.CLEANUP
                                if self.mode == "cleanup" else fixture.Evidence.NULL_ROOT)
                        raise fixture.CleanNullRoot(fixture.Evidence.NULL_ROOT)
                    if self.mode == "second-null":
                        raise fixture.CleanNullRoot(fixture.Evidence.NULL_ROOT)
                    if self.mode == "wrong-page":
                        root.remove(slot)
                    if self.mode == "unchecked":
                        node.set("checked", "false")
                    if self.mode == "disabled":
                        node.set("enabled", "false")
                    if self.mode == "wrong-slot":
                        slot.set("class", "android.widget.LinearLayout")
                    if self.mode == "changed-after":
                        self.owner = None
                return root

        for mode, reads in (("ok", 2), ("saving", 2), ("save-stuck", 5),
                            ("changed", 1), ("lost-proof", 1), ("changed-after", 2), ("nonzero", 1),
                            ("cleanup", 1), ("second-null", 2), ("wrong-page", 2),
                            ("wrong-slot", 2), ("unchecked", 2), ("disabled", 2)):
            with self.subTest(mode=mode):
                device = Probe(mode)
                if mode in ("ok", "saving"):
                    fixture.Journey(device).replay_appearance()
                    self.assertIn("cold", device.events)
                else:
                    with self.assertRaises((fixture.FixtureAssertion, fixture.FixtureEvidenceError)):
                        fixture.Journey(device).replay_appearance()
                    self.assertNotIn("return", device.events)
                self.assertEqual(device.reads, reads)
                self.assertEqual(device.events.count("choose-teal"), 1)

    def test_requires_render_before_after_return_and_after_cold(self):
        avd = AVD()
        fixture.Journey(avd).replay_appearance()
        self.assertEqual(avd.events, ["icon", "offline-home", "services", "toggle", "choose-teal",
                                      "return", "cold", "offline-home"])

    def test_capitalized_android_button_reaches_home_on_both_icon_entries(self):
        avd = AVD(capitalize=True)
        fixture.Journey(avd).replay_appearance()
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
            journey.replay_appearance()
        self.assertEqual(journey.stage, "return-teal")

    def test_color_reset_after_cold_is_not_a_pass(self):
        avd = AVD(persist=False)
        journey = fixture.Journey(avd)
        with self.assertRaisesRegex(ValueError, "Expected state"):
            journey.replay_appearance()
        self.assertEqual(journey.stage, "cold-reopen-teal")

    def test_ambiguous_checkbox_refuses_to_tap(self):
        avd = AVD(ambiguous=True)
        with self.assertRaisesRegex(ValueError, "Ambiguous fixture control"):
            fixture.Journey(avd).replay_appearance()
        self.assertNotIn("choose-teal", avd.events)

    def test_mixed_colors_and_wrong_owner_are_not_evidence(self):
        self.assertFalse(fixture.color_visible(frame(fixture.PLUM, fixture.TEAL),
                                               ET.Element("node", FIGURE), fixture.TEAL))
        foreign = xml({**FIGURE, "package": "org.example.fixture"})
        self.assertIsNone(fixture.Journey.figure(foreign))
