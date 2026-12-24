"""Host negative controls for the candidate-only Android journey, not Android evidence."""

from contextlib import redirect_stderr
from io import BytesIO, StringIO
from pathlib import Path
import subprocess
import sys
import unittest
from unittest.mock import patch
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


def settings_group(parent):
    """Mirror home_services.xml's named slot and companion_settings.xml's rows."""
    service = ET.SubElement(parent, "node", {"package": fixture.PACKAGE,
                                           "class": "android.widget.ScrollView",
                                           "bounds": "[0,0][1080,1920]"})
    body = ET.SubElement(service, "node", {"package": fixture.PACKAGE,
                                         "class": "android.widget.LinearLayout",
                                         "bounds": "[0,0][1080,1920]"})
    slot = ET.SubElement(body, "node", {"package": fixture.PACKAGE,
                                       "resource-id": fixture.PACKAGE + ":id/service_role_settings",
                                       "class": "android.widget.FrameLayout",
                                       "bounds": "[0,780][1080,1200]"})
    group = ET.SubElement(slot, "node", {"package": fixture.PACKAGE,
                                       "class": "android.widget.LinearLayout",
                                       "bounds": "[0,780][1080,1200]"})
    return slot, group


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

    def ui(self, *, touch_check=False):
        if self.screen == "services":
            switch = {"checkable": "true", "class": "android.widget.CheckBox"}
            settings = [control("companion_show_character", 850, **switch,
                                checked=str(self.show).lower()),
                        control("companion_touch_character", 1000, **switch,
                                checked=str(self.touch).lower())]
            root = xml({"resource-id": fixture.PACKAGE + ":id/workspace", "enabled": "true",
                        "bounds": FIGURE["bounds"]})
            _, group = settings_group(root[0])
            group.extend(xml(*settings))
            root[0].extend(xml(control("service_fixture_toggle", 100)))
            return root
        if self.screen == "home":
            workspace = {"resource-id": fixture.PACKAGE + ":id/workspace", "enabled": "true",
                         "bounds": FIGURE["bounds"]}
            if not self.show:
                return xml(workspace)
            return xml(workspace, {**FIGURE, "clickable": str(self.touch).lower(),
                                  "content-desc": FIGURE["content-desc"] + f" · {self.taps} touches"})
        return super().ui()

    def shell(self, *command):
        if command == ("dumpsys", "window", "windows"):
            return "mCurrentFocus=Window{a12 u0 " + fixture.PACKAGE + "/com.android.launcher3.Launcher}"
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


class TouchCaptureControls(unittest.TestCase):
    owner = "mCurrentFocus=Window{a12 u0 " + fixture.PACKAGE + "/com.android.launcher3.Launcher}"
    null = b"ERROR: null root node returned by UiTestAutomationBridge."
    idle = b"ERROR: could not get idle state."

    def exercise(self, *, step="character-disable-touch", expected="false", trouble=None,
                 second=False, spent=False):
        """Drive the real adb adapter; every allowed input is recorded and bounded."""
        device = fixture.FixtureAVD("emulator-5554")
        journey = fixture.Journey(device)
        journey.touch_recapture_used = spent
        self.dumps, self.reads, self.cleanups, self.inputs = [], [], [], []
        self.focus_reads = 0
        prior = "false" if expected == "true" else "true"

        def execute(args, **kwargs):
            self.assertEqual(args[:3], ["adb", "-s", "emulator-5554"])
            tail = args[3:]
            output = err = b""
            if tail == ["shell", "dumpsys", "window", "windows"]:
                self.focus_reads += 1
                owner = self.owner
                if trouble == "pre-owner" and not self.inputs:
                    owner = owner.replace("Launcher}", "Other}")
                if self.focus_reads == 5 and trouble == "changed-before-fresh":
                    owner = owner.replace("a12", "abc")
                if self.focus_reads == 6:
                    if trouble == "changed-after-fresh":
                        owner = owner.replace("a12", "abc")
                    if trouble == "foreign-owner":
                        owner = owner.replace(fixture.PACKAGE, "foreign")
                    if trouble == "duplicate-focus":
                        owner += "\n" + owner
                output = owner.encode()
            elif tail[:3] == ["shell", "uiautomator", "dump"]:
                self.dumps.append(tail[3])
                n = len(self.dumps)
                if trouble == "pre-null" and n == 1:
                    err = self.null
                if n == 2 or (n == 3 and second):
                    if trouble == "transport-null":
                        raise fixture.subprocess.CalledProcessError(1, args, stderr=self.null)
                    if trouble == "timeout":
                        raise fixture.subprocess.TimeoutExpired(args, 1, stderr=self.null)
                    err = (self.idle if trouble == "idle" else
                           b"unexpected status" if trouble == "unknown" else self.null)
            elif tail[:2] == ["exec-out", "cat"]:
                self.reads.append(tail[2])
                n = self.dumps.index(tail[2]) + 1
                if n == 3 and trouble == "pull":
                    raise OSError("private-device-output")
                root = ET.Element("hierarchy", rotation="0")
                page = ET.SubElement(root, "node", package=fixture.PACKAGE)
                ws = ET.SubElement(page, "node", **control("workspace", 1), package=fixture.PACKAGE)
                ws.set("bounds", "[0,0][1080,1920]")
                slot, group = settings_group(ws)
                for key, y, value in (("companion_show_character", 850, "true"),
                                      ("companion_touch_character", 1000, prior if n == 1 else expected)):
                    attrs = control(key, y, checkable="true", checked=value,
                                    **{"class": "android.widget.CheckBox", "package": fixture.PACKAGE})
                    node = ET.SubElement(group, "node", attrs)
                    if n == 3 and key == "companion_show_character":
                        if trouble == "changed-show":
                            node.set("checked", "false")
                        if trouble == "missing-show":
                            group.remove(node)
                    if n == 3 and key == "companion_touch_character":
                        if trouble == "wrong-touch":
                            node.set("checked", prior)
                        elif trouble == "detached":
                            group.remove(node)
                            page.append(node)
                        elif trouble == "duplicate":
                            group.append(ET.Element("node", attrs))
                        elif trouble == "foreign-switch":
                            node.set("package", "foreign")
                        elif trouble == "disabled":
                            node.set("enabled", "false")
                        elif trouble == "wrong-class":
                            node.set("class", "android.widget.Button")
                if n == 3 and trouble == "split-page":
                    other_slot, other = settings_group(ws)
                    del other_slot.attrib["resource-id"]  # Unnamed sibling page.
                    touch = group[1]
                    group.remove(touch)
                    other.append(touch)
                if n == 3 and trouble == "edge":
                    group[0].set("bounds", "[1079,850][1080,950]")
                    group[1].set("bounds", "[1079,1000][1080,1100]")
                if n == 3 and trouble == "overlap":
                    group[1].set("bounds", "[100,900][900,1000]")
                if n == 3 and trouble == "reverse":
                    touch = group[1]
                    group.remove(touch)
                    group.insert(0, touch)
                if n == 3 and trouble == "flattened":
                    ws.extend(list(group))
                    slot.remove(group)
                if n == 3 and trouble == "foreign-root":
                    page.set("package", "foreign")
                if n == 3 and trouble == "workspace":
                    ws.set("resource-id", "")
                if n == 3 and trouble == "outside":
                    ws.set("bounds", "[0,0][1080,980]")
                output = b"broken" if n == 3 and trouble == "xml" else ET.tostring(root)
            elif tail[:3] == ["shell", "rm", "-f"]:
                self.cleanups.append(tail[3])
                if trouble == "cleanup" and len(self.cleanups) == 2:
                    raise OSError("private-device-output")
            elif tail == ["shell", "input", "tap", "500", "1050"]:
                self.inputs.append(tuple(tail))
            else:
                self.fail("Unexpected device command")
            return fixture.subprocess.CompletedProcess(args, 0, output, err)

        with patch.object(fixture.subprocess, "run", side_effect=execute):
            journey.change_touch_setting(step, expected)
        return journey

    def test_zero_exit_null_recaptures_once_and_never_repeats_either_tap(self):
        for step, checked in (("character-disable-touch", "false"), ("character-reenable-touch", "true")):
            with self.subTest(step=step):
                journey = self.exercise(step=step, expected=checked)
                self.assertTrue(journey.touch_recapture_used)
                self.assertEqual(journey.stage, step + "-checked")
                self.assertEqual(len(set(self.dumps)), 3)
                self.assertEqual(self.reads, [self.dumps[0], self.dumps[2]])
                self.assertEqual(self.cleanups, self.dumps)
                self.assertEqual(len(self.inputs), 1)

    def test_no_recovery_on_failed_transport_or_other_signal(self):
        for trouble in ("idle", "unknown", "transport-null", "timeout", "cleanup"):
            with self.subTest(trouble=trouble), self.assertRaises(fixture.FixtureBoundaryError):
                self.exercise(trouble=trouble)
            self.assertEqual(len(self.dumps), 2)
            self.assertEqual(self.reads, self.dumps[:1])
            self.assertEqual(self.cleanups, self.dumps)
            self.assertEqual(len(self.inputs), 1)
        with self.assertRaises(fixture.ConfirmedNoSnapshot):
            self.exercise(trouble="pre-null")
        self.assertEqual((len(self.dumps), self.reads, self.inputs), (1, [], []))

    def test_spent_budget_or_second_null_blocks_without_input_replay(self):
        for second, spent, count in ((False, True, 2), (True, False, 3)):
            with self.subTest(second=second), self.assertRaises(fixture.ConfirmedNoSnapshot):
                self.exercise(second=second, spent=spent)
            self.assertEqual(len(self.dumps), count)
            self.assertEqual(self.reads, self.dumps[:1])
            self.assertEqual(self.cleanups, self.dumps)
            self.assertEqual(len(self.inputs), 1)

    def test_refuses_owner_and_capture_failures(self):
        for trouble in ("pre-owner", "changed-before-fresh", "changed-after-fresh", "foreign-owner",
                        "duplicate-focus", "pull", "xml", "foreign-root"):
            with self.subTest(trouble=trouble), self.assertRaises(fixture.FixtureBoundaryError):
                self.exercise(trouble=trouble)
            self.assertEqual(self.cleanups, self.dumps)
            self.assertEqual(len(self.inputs), int(trouble != "pre-owner"))

    def test_refuses_wrong_page_row_or_independent_setting(self):
        for trouble in ("changed-show", "missing-show", "wrong-touch", "workspace", "outside",
                        "duplicate", "foreign-switch", "disabled", "wrong-class"):
            with self.subTest(trouble=trouble), self.assertRaises(
                    (fixture.FixtureBoundaryError, fixture.FixtureAssertion)):
                self.exercise(trouble=trouble)
            self.assertEqual(len(self.dumps), 3)
            self.assertEqual(len(self.inputs), 1)


    def test_refuses_split_page_edge_overlap_and_detached_controls(self):
        for trouble in ("split-page", "edge", "overlap", "reverse", "flattened", "detached"):
            with self.subTest(trouble=trouble), self.assertRaises(fixture.FixtureEvidenceError) as error:
                self.exercise(trouble=trouble)
            self.assertIs(error.exception.evidence, fixture.Evidence.FOREGROUND)
            self.assertEqual(len(self.dumps), 3)
            self.assertEqual(len(self.inputs), 1)


class ObservationDiagnosticControls(unittest.TestCase):
    FOCUS = ("mCurrentFocus=Window{a12 u0 " + fixture.LAUNCHER_COMPONENT + "}\n"
             "mFocusedApp=AppWindowToken{b23 token=Token{c34 ActivityRecord{d45 u0 "
             + fixture.LAUNCHER_COMPONENT + " t3}}}\n")
    TREE = ("TASK private.affinity id=3 userId=0\n"
            "  ACTIVITY " + fixture.LAUNCHER_COMPONENT + " d45 pid=439\n"
            "    Local Activity f12 State:\n"
            "      mResumed=true mStopped=false mFinished=false\n"
            "    ViewRoot:\n"
            "      mAdded=true mRemoved=false\n"
            "    View Hierarchy:\n"
            "      DecorView@1a[PRIVATE-TITLE]\n"
            "        android.widget.FrameLayout{b23 V.E...... ........ 0,0-1080,1920}\n"
            "    Misc:\n")
    NULL = b"ERROR: null root node returned by UiTestAutomationBridge."

    @staticmethod
    def result(stdout=b"", stderr=b""):
        return subprocess.CompletedProcess([], 0, stdout, stderr)

    def test_exact_owner_native_tree_and_bounded_commands(self):
        with patch.object(fixture.subprocess, "run", side_effect=[
            self.result(self.FOCUS.encode()), self.result(self.TREE.encode()),
            self.result(self.FOCUS.encode()),
        ]) as run:
            self.assertEqual(fixture.native_observation("emulator-5554"), "live-attached")
        self.assertEqual([call.args[0] for call in run.call_args_list], [
            ["adb", "-s", "emulator-5554", "shell", "dumpsys", "-t", "1", "window", "windows"],
            ["adb", "-s", "emulator-5554", "shell", "dumpsys", "-t", "1", "activity",
             fixture.LAUNCHER_COMPONENT],
            ["adb", "-s", "emulator-5554", "shell", "dumpsys", "-t", "1", "window", "windows"],
        ])
        for call in run.call_args_list:
            self.assertEqual(call.kwargs, {"capture_output": True, "stdin": subprocess.DEVNULL,
                                           "check": True, "timeout": 2})

    def test_native_scope_rejects_foreign_or_changed_owners(self):
        for focus in (self.FOCUS + self.FOCUS, self.FOCUS.replace(" u0 ", " u10 "),
                      self.FOCUS.replace(fixture.LAUNCHER_COMPONENT, "foreign/Foreign"),
                      self.FOCUS.replace(" u0 ", " u1 ", 1),
                      self.FOCUS + "*** SERVICE 'window' DUMP TIMEOUT (1s) EXPIRED ***",
                      self.FOCUS.replace("ActivityRecord{d45 u0", "ActivityRecord{d45 u1")):
            with self.subTest(focus=focus), patch.object(fixture.subprocess, "run",
                                                        return_value=self.result(focus.encode())) as run:
                self.assertEqual(fixture.native_observation("emulator-5554"), "unknown")
                self.assertEqual(run.call_count, 1)
        for after in (self.FOCUS.replace("Window{a12", "Window{f34"),
                      self.FOCUS.replace("ActivityRecord{d45", "ActivityRecord{a54"),
                      self.FOCUS.replace(" t3}", " t4}"),
                      self.FOCUS + "*** SERVICE 'window' DUMP TIMEOUT (1s) EXPIRED ***"):
            with self.subTest(after=after), patch.object(fixture.subprocess, "run", side_effect=[
                self.result(self.FOCUS.encode()), self.result(self.TREE.encode()),
                self.result(after.encode()),
            ]):
                self.assertEqual(fixture.native_observation("emulator-5554"), "unknown")

    def test_rejects_stale_ambiguous_detached_and_truncated_trees(self):
        owner = fixture.focused_activity(self.FOCUS)
        self.assertTrue(fixture.live_activity_tree(self.TREE, owner))
        for tree in (self.TREE + self.TREE, self.TREE.replace(" d45 pid=", " a45 pid="),
                     self.TREE.replace(" id=3 ", " id=4 "), self.TREE.replace("userId=0", "userId=1"),
                     self.TREE.replace("mResumed=true", "mResumed=false"),
                     self.TREE.replace("mFinished=false", "mFinished=true"),
                     self.TREE.replace("mRemoved=false", "mRemoved=true"),
                     self.TREE.replace("mAdded=true", "mAdded=false"),
                     self.TREE.rsplit("\n", 2)[0], self.TREE + "*** DUMP TIMEOUT ***"):
            with self.subTest(tree=tree):
                self.assertFalse(fixture.live_activity_tree(tree, owner))

    def test_transport_or_stderr_in_native_sample_is_unknown_without_retry(self):
        for error in (self.result(self.TREE.encode(), b"private stderr"),
                      OSError("private path"), subprocess.TimeoutExpired("private command", 2),
                      subprocess.CalledProcessError(7, "private command")):
            with self.subTest(error=type(error)), patch.object(fixture.subprocess, "run", side_effect=[
                self.result(self.FOCUS.encode()), error,
            ]) as run:
                self.assertEqual(fixture.native_observation("emulator-5554"), "unknown")
                self.assertEqual(run.call_count, 2)

    def test_receipt_distinguishes_historical_same_label_without_changing_status(self):
        valid = f'<hierarchy rotation="0"><node package="{fixture.PACKAGE}"/></hierarchy>'.encode()
        for dump, pull, cleanup, expected, command, xml_state in (
            (self.result(stderr=self.NULL), b"<invalid", None, fixture.Evidence.NULL_ROOT, "zero", "failed"),
            (subprocess.CalledProcessError(7, "private", stderr=self.NULL), None, None,
             fixture.Evidence.NULL_ROOT, "nonzero", "not-run"),
            (subprocess.TimeoutExpired("private", 60, stderr=self.NULL), None, None,
             fixture.Evidence.NULL_ROOT, "timeout", "not-run"),
            (self.result(), valid, OSError("private"), fixture.Evidence.CLEANUP, "zero", "ok"),
        ):
            with self.subTest(command=command, phase=expected):
                device = fixture.FixtureAVD("emulator-5554")
                device.report_capture = True
                with (patch.object(fixture.subprocess, "run", side_effect=[dump]),
                      patch.object(device, "run", return_value=pull) as cat,
                      patch.object(device, "shell", side_effect=[cleanup]) as rm,
                      self.assertRaises(fixture.FixtureEvidenceError) as error):
                    device.ui()
                got = error.exception
                self.assertIs(got.evidence, expected)
                self.assertEqual(got.capture.command, command)
                self.assertEqual(got.capture.xml, xml_state)
                self.assertEqual(got.capture.pull, "ok" if command == "zero" else "not-run")
                self.assertEqual(got.capture.cleanup, "failed" if cleanup is not None else "ok")
                self.assertIsNone(device.capture)
                self.assertEqual(cat.call_count, int(command == "zero"))
                rm.assert_called_once()

    def test_only_terminal_ordinary_capture_reports_and_stays_exit_two(self):
        device = fixture.FixtureAVD("emulator-5554")
        failed = fixture.FixtureEvidenceError(fixture.Evidence.NULL_ROOT)
        failed.capture = fixture.CaptureReceipt("zero", "ui-dump-null-root", "failed", "not-run", "ok")

        def replay(journey):
            self.assertTrue(journey.device.report_capture)
            journey.initial_plum_observed = True
            journey.stage = "select-teal-confirm-state"
            raise failed

        args = ["fixture", "--serial", "emulator-5554", "--apk", "not-opened"]
        out = StringIO()
        with (patch.object(sys, "argv", args), patch.object(fixture, "verified_device", return_value=device),
              patch.object(fixture.Journey, "replay", autospec=True, side_effect=replay),
              patch.object(fixture.subprocess, "run", side_effect=[
                  self.result(self.FOCUS.encode()), self.result(self.TREE.encode()),
                  self.result(self.FOCUS.encode()),
              ]) as run, redirect_stderr(out)):
            self.assertEqual(fixture.main(), 2)
        self.assertEqual(run.call_count, 3)
        self.assertEqual(out.getvalue(), (
            "BLOCKED candidate-only companion fixture at select-teal-confirm-state "
            "(evidence=ui-dump-null-root) "
            "(observation: command=zero signal=ui-dump-null-root pull=failed xml=not-run "
            "cleanup=ok native=live-attached initial-plum=observed)\n"))
        for extra, effect, status in (
            (["--verify-only"], AssertionError("not a journey"), 0),
            (["--case", "companion-missing-renderer"], AssertionError("not the ordinary journey"), 0),
            ([], fixture.FixtureEvidenceError(fixture.Evidence.SELECTOR), 2),
            ([], fixture.FixtureAssertion("private"), 1), ([], None, 0),
        ):
            with self.subTest(extra=extra, status=status):
                device = fixture.FixtureAVD("emulator-5554")
                out = StringIO()
                with (patch.object(sys, "argv", args + extra),
                      patch.object(fixture, "verified_device", return_value=device),
                      patch.object(fixture, "run_missing_renderer", return_value=0),
                      patch.object(fixture.Journey, "replay", side_effect=effect),
                      patch.object(fixture, "native_observation") as probe, redirect_stderr(out)):
                    self.assertEqual(fixture.main(), status)
                probe.assert_not_called()
                self.assertNotIn("observation:", out.getvalue())
                if extra:
                    self.assertFalse(device.report_capture)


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
