"""Controls for candidate first-run replay. All screens and input events are synthetic."""

from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
import sys
import unittest
from unittest.mock import patch
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools" / "verification"))
import first_run_fixture as f


ORDER = (f.WELCOME, f.AGREEMENT, f.CAREER, f.DATE, f.NAME, f.HOME_CHOICE, f.CONFIRM, f.UNAVAILABLE)


def maintained_string(name):
    strings = ROOT / "app/src/main/res/values/strings.xml"
    (value,) = ET.parse(strings).findall(f"./string[@name='{name}']")
    return value.text


def maintained_initial_name():
    return maintained_string("guide_initial_name")


class Fixture:
    def __init__(self, wrong=None):
        self.wrong = wrong
        self.page = f.WELCOME
        self.initial = "Mimikko" if wrong == "legacy-seed" else maintained_initial_name()
        self.entered = self.initial
        self.saved = False
        self.selected = False
        self.keyboard = False
        self.actions = []
        self.cold = 0
        self.edge_preview = False

    def act(self, package, step):
        assert package == f.PACKAGE
        if step == ["back"]:
            assert self.keyboard
            self.keyboard = False
            if self.wrong == "ime-leaves-name":
                self.page = f.DATE
            return
        assert step in (["icon"], ["cold"])
        if step == ["icon"] and self.page == "workspace":
            if self.wrong == "forget-offline-session":
                self.page = f.UNAVAILABLE
            return
        if step == ["cold"]:
            self.cold += 1
        if self.cold == 1 and self.wrong == "persist-draft":
            self.saved = True
        if self.cold == 2 and self.wrong == "forget-completion":
            self.saved = False
        self.page = f.UNAVAILABLE if self.saved else f.WELCOME
        self.selected = False
        self.entered = self.initial

    def pause(self):
        pass

    def ui(self):
        root = ET.Element("hierarchy")
        self.targets = {}

        def node(text, kind="TextView", target=None, parent=root, **attrs):
            x = 20 + len(self.targets) * 50
            if target is not None:
                self.targets[x + 10] = target
            if "resource_id" in attrs:
                attrs["resource-id"] = attrs.pop("resource_id")
            attrs.setdefault("bounds", f"[{x},0][{x+20},50]")
            return ET.SubElement(parent, "node", package=f.PACKAGE, text=text,
                          attrib={"class": "android.widget." + kind, "enabled": "true",
                                  "clickable": str(target is not None).lower(), **attrs})

        node(self.page)
        if self.page in (f.CAREER, f.HOME_CHOICE):
            label, action = ("Employed", "employed") if self.page == f.CAREER else ("Do not set", "decline")
            node(label, "RadioButton", action, checkable="true", checked=str(self.selected).lower())
        if self.page == f.NAME:
            node(self.entered, "EditText", "edit", **{"content-desc": f.NAME})
        if self.page == f.CONFIRM:
            for label in ("Name", self.entered, "Role", "Employed", "Default Home",
                          "Yes" if self.wrong == "granted-role" else "No"):
                node(label)
        if self.page == f.UNAVAILABLE:
            node("RETRY", "Button", "retry")
            if self.wrong != "missing-offline-exit":
                node(maintained_string("guide_offline").upper(), "Button", "offline-exit")
            if self.wrong == "preparation-over-workspace":
                node("", resource_id=f.PACKAGE + ":id/workspace")
        elif self.page in ("workspace", "services"):
            # Services is real Workspace content, even with no companion.
            workspace = None
            if self.wrong != "missing-service-workspace" or self.page != "services":
                workspace = node("", resource_id=f.PACKAGE + ":id/workspace",
                                 bounds="[0,64][1080,1888]")
            if (self.page == "services" and self.wrong != "broken-service") or self.edge_preview:
                parent = workspace if workspace is not None and self.wrong != "wrong-service-parent" else root
                grid = node("", parent=parent, resource_id=f.PACKAGE + ":id/service_grid",
                            enabled="false" if self.wrong == "disabled-service" else "true",
                            bounds="[0,64][1,1584]" if self.edge_preview else "[0,64][1080,1584]")
                if self.wrong != "wrong-service-class":
                    grid.set("class", "android.support.v7.widget.RecyclerView")
            if self.page == "services" and self.wrong == "preparation-over-services":
                node(f.UNAVAILABLE)
        else:
            node("NEXT", "Button", "next")
        return root

    def shell(self, *args):
        if args == ("dumpsys", "window", "windows"):
            return "  mCurrentFocus=Window{a12 u0 " + f.PACKAGE + "/com.android.launcher3.Launcher}"
        if args == ("cmd", "package", "resolve-activity", "--brief",
                    "-a", "android.intent.action.MAIN", "-c", "android.intent.category.HOME"):
            if self.wrong == "invalid-home":
                return "No activity found"
            if self.wrong == "silent-grant" and self.page == f.CONFIRM:
                return f.PACKAGE + "/.Launcher"
            if self.wrong == "changed-fallback" and self.cold == 2:
                return "other/.Home"
            return "priority=0\nandroid/com.android.internal.app.ResolverActivity"
        if args[:2] == ("input", "tap"):
            target = self.targets[int(args[2])]
            self.actions.append(target)
            if target == "edit":
                self.keyboard = True
            elif target in ("employed", "decline"):
                self.selected = True
            elif target == "offline-exit":
                assert self.page == f.UNAVAILABLE
                if self.wrong != "preparation-over-workspace":
                    self.page = "workspace"
            elif target == "next":
                if self.page == f.NAME and not self.entered and self.wrong != "accept-empty":
                    return
                if self.page in (f.CAREER, f.HOME_CHOICE):
                    assert self.selected
                self.page = ORDER[ORDER.index(self.page) + 1]
                if self.page == f.UNAVAILABLE:
                    self.saved = True
                self.selected = False
            else:
                raise AssertionError("Unexpected action")
        elif args == ("input", "swipe", "180", "720", "880", "720", "350"):
            assert self.page == "workspace"
            self.actions.append("swipe-to-services")
            if self.wrong == "edge-preview-no-switch":
                self.edge_preview = True
            else:
                self.page = "services"
        elif args == ("input", "swipe", "880", "720", "180", "720", "350"):
            assert self.page == "services" or self.edge_preview
            self.actions.append("swipe-to-home")
            self.edge_preview = False
            if self.wrong != "stuck-on-services":
                self.page = "workspace"
        elif args[:2] == ("input", "keyevent"):
            assert self.keyboard
            if args[2] != "KEYCODE_MOVE_END":
                assert set(args[2:]) == {"KEYCODE_DEL"}
                self.entered = self.entered[:max(0, len(self.entered) - len(args[2:]))]
        elif args[:2] == ("input", "text"):
            assert self.keyboard and args[2] in (f.DRAFT, f.PROFILE)
            self.entered += args[2]
        elif args == ("dumpsys", "input_method"):
            return (" mShowRequested=true mInputShown=" + str(self.keyboard).lower() +
                    "\n  mImeWindowVis=" + ("Active|Visible" if self.keyboard else "Active") + "\n")
        else:
            raise AssertionError("Unexpected shell input")


class CaptureControls(unittest.TestCase):
    target = "mCurrentFocus=Window{a12 u0 " + f.PACKAGE + "/com.android.launcher3.Launcher}"
    idle = b"ERROR: could not get idle state."
    null = b"ERROR: null root node returned by UiTestAutomationBridge."

    def capture(self, dumps, windows=(), *, cleanup=True, foreign=False):
        device = f.FirstRunAVD("emulator-5554")
        remaining = iter(windows)
        paths, reads, removed = [], [], []
        self.operations = (paths, reads, removed)

        def execute(args, **kwargs):
            self.assertEqual(args[:3], ["adb", "-s", "emulator-5554"])
            tail = args[3:]
            output = err = b""
            if tail[:3] == ["shell", "uiautomator", "dump"]:
                paths.append(tail[3])
                status, err = dumps[len(paths) - 1]
                if status:
                    raise f.subprocess.CalledProcessError(status, args, stderr=err)
            elif tail[:2] == ["exec-out", "cat"]:
                reads.append(tail[2])
                # Even a failed capture would return convincing, owned XML if read.
                package = "other" if foreign else f.PACKAGE
                serial = paths.index(tail[2])
                output = f'<hierarchy rotation="0"><node package="{package}" text="{serial}"/></hierarchy>'.encode()
            elif tail[:3] == ["shell", "rm", "-f"]:
                removed.append(tail[3])
                if not cleanup:
                    raise OSError("private cleanup")
            elif tail == ["shell", "dumpsys", "window", "windows"]:
                output = next(remaining).encode()
            else:
                self.fail("Unexpected input or command")
            return f.subprocess.CompletedProcess(args, 0, output, err)

        with patch.object(f.subprocess, "run", side_effect=execute):
            return device, device.ui()

    def test_recaptures_only_the_fresh_coherent_window(self):
        for signal in (self.idle, self.null):
            with self.subTest(signal=signal):
                device, root = self.capture([(0, signal), (0, b"")], (self.target, self.target))
                paths, reads, removed = self.operations
                self.assertEqual(2, len(set(paths)))
                self.assertEqual([paths[1]], reads)
                self.assertEqual(paths, removed)
                self.assertEqual("1", root[0].get("text"))
                self.assertTrue(device.recovered_snapshot)
                with patch.object(f.FixtureAVD, "dump", return_value=f.Evidence.NULL_ROOT), patch.object(
                        device, "shell", return_value="") as shell:
                    with self.assertRaises(f.ConfirmedNoSnapshot):
                        device.ui()
                    self.assertEqual(["rm"], [call.args[0] for call in shell.call_args_list])

    def test_capture_refuses_changed_foreign_or_ambiguous_window(self):
        for owner in (self.target.replace("a12", "a13"), self.target + "\n" + self.target,
                      self.target.replace("u0", "u10"), self.target.replace("Launcher}", "Other}")):
            with self.subTest(owner=owner), self.assertRaises(f.FixtureObservationBlocked) as err:
                self.capture([(0, self.idle), (0, b"")], (self.target, owner))
            self.assertEqual("capture-window-owner", f.evidence_failure(err.exception))
        with self.assertRaises(f.FixtureObservationBlocked) as err:
            self.capture([(0, self.null)], ("mCurrentFocus=null",))
        self.assertEqual("capture-window-owner", f.evidence_failure(err.exception))
        self.assertEqual([], self.operations[1])

    def test_recovery_does_not_relax_transport_cleanup_or_foreground(self):
        for dumps, windows, cleanup, foreign, label, count, reads in (
                ([(1, self.null)], (), True, False, "uiautomator-dump", 1, 0),
                ([(9, b"private")], (), True, False, "uiautomator-dump", 1, 0),
                ([(0, self.idle)], (), False, False, "uiautomator-cleanup", 1, 0),
                ([(0, self.null), (0, self.idle)], (self.target,), True, False, "uiautomator-idle", 2, 0),
                ([(0, self.idle), (0, self.null)], (self.target,), True, False, "uiautomator-null-root", 2, 0),
                ([(0, self.idle), (0, b"")], (self.target,), True, True, "target-foreground", 2, 1)):
            with self.subTest(label=label), self.assertRaises(f.FixtureObservationBlocked) as err:
                self.capture(dumps, windows, cleanup=cleanup, foreign=foreign)
            self.assertEqual(label, f.evidence_failure(err.exception))
            self.assertEqual(count, len(self.operations[0]))
            self.assertEqual(reads, len(self.operations[1]))
            self.assertNotIn("private", str(err.exception))


class FirstRunFixtureTest(unittest.TestCase):
    def test_replay_name_matches_maintained_first_run_resource(self):
        self.assertEqual("兽耳桌面", maintained_initial_name())
        self.assertEqual(maintained_initial_name(), f.INITIAL)

    def test_refuse_legacy_name_before_editing_or_confirming(self):
        device = Fixture("legacy-seed")
        with redirect_stdout(StringIO()) as report, self.assertRaises(ValueError):
            f.FirstRun(device).replay()
        self.assertEqual(f.NAME, device.page)
        self.assertNotIn("edit", device.actions)
        self.assertNotIn("decline", device.actions)
        self.assertFalse(device.saved)
        self.assertEqual("", report.getvalue())

    def test_candidate_uses_real_checkpoint_order_and_only_decline(self):
        device = Fixture()
        with redirect_stdout(StringIO()) as report:
            f.FirstRun(device).replay()
        self.assertEqual(report.getvalue().count("First-run checkpoint:"), 7)
        self.assertEqual([action for action in device.actions
                          if action in {"offline-exit", "swipe-to-services", "swipe-to-home"}],
                         ["offline-exit", "swipe-to-services", "swipe-to-home"])
        self.assertEqual(f.UNAVAILABLE, device.page)
        self.assertEqual(device.actions.count("decline"), 1)
        self.assertEqual(device.cold, 2)
        self.assertTrue(device.saved)

    def test_ime_barrier_is_observed_and_never_sends_two_backs(self):
        class Delayed(Fixture):
            def __init__(self, dismiss):
                super().__init__()
                self.page = f.NAME
                self.backs = 0
                self.samples_after_back = 0
                self.dismiss = dismiss

            def act(self, package, step):
                assert step == ["back"] and package == f.PACKAGE
                self.backs += 1

            def shell(self, *args):
                if args == ("dumpsys", "input_method") and self.backs:
                    self.samples_after_back += 1
                    if self.dismiss and self.samples_after_back >= 2:
                        self.keyboard = False
                    # API28 IMMS accepts the hide request before the IME reports
                    # that its previously visible window is actually closed.
                    return super().shell(*args).replace("mInputShown=true", "mInputShown=false")
                return super().shell(*args)

            def ui(self):
                assert not self.keyboard, "hierarchy read before dismissal"
                return super().ui()

        for dismiss in (True, False):
            device = Delayed(dismiss)
            replay = f.FirstRun(device)
            if dismiss:
                replay.replace_name(f.INITIAL, "")
            else:
                with self.assertRaises(f.FixtureObservationBlocked) as e:
                    replay.replace_name(f.INITIAL, "")
                self.assertEqual("name-ime-dismiss", f.evidence_failure(e.exception))
            self.assertEqual(1, device.backs)
            self.assertGreaterEqual(device.samples_after_back, 2)

    def test_initial_ime_transition_does_not_send_back(self):
        class AlreadyHiding(Fixture):
            def __init__(self, settle):
                super().__init__()
                self.page = f.NAME
                self.samples = 0
                self.settle = settle

            def act(self, *args):
                raise AssertionError("Back during a hide already in flight")

            def shell(self, *args):
                if args == ("dumpsys", "input_method"):
                    self.samples += 1
                    if self.settle and self.samples >= 2:
                        self.keyboard = False
                    return super().shell(*args).replace("mInputShown=true", "mInputShown=false")
                return super().shell(*args)

            def ui(self):
                assert not self.keyboard, "hierarchy read before dismissal"
                return super().ui()

        device = AlreadyHiding(True)
        f.FirstRun(device).replace_name(f.INITIAL, "")
        self.assertEqual(2, device.samples)
        with self.assertRaises(f.FixtureObservationBlocked) as e:
            f.FirstRun(AlreadyHiding(False)).replace_name(f.INITIAL, "")
        self.assertEqual("name-ime-settle", f.evidence_failure(e.exception))

    def test_ime_visibility_requires_both_unambiguous_fields(self):
        class Report:
            def __init__(self, text):
                self.text = text

            def shell(self, *args):
                assert args == ("dumpsys", "input_method")
                return self.text

        for vis in ("", "Active", "Visible", "Active|Visible"):
            for shown in ("true", "false"):
                with self.subTest(visibility=vis, requested=shown):
                    report = Report("  mImeWindowVis=" + vis + "\n  mShowRequested=true mInputShown=" + shown)
                    self.assertEqual((shown == "true", "Visible" in vis),
                                     f.FirstRun(report).keyboard_state())

        for fields in ("mInputShown=false", "mImeWindowVis=Active",
                       "mInputShown=false\nmImeWindowVis=Other", "mInputShown=false\nmImeWindowVis=Active|",
                       "mInputShown=false\nmImeWindowVis=Active | Visible",
                       "mInputShown=false\nmImeWindowVis=Active|Visible|",
                       "mInputShown=false\nmImeWindowVis=Visible|Active",
                       "mInputShown=falseish\nmImeWindowVis=Active",
                       "mInputShown=false mInputShown=junk\nmImeWindowVis=Active",
                       "mInputShown=false\nmImeWindowVis=Active\nmImeWindowVis=Private"):
            with self.subTest(fields=fields), self.assertRaises(f.FixtureObservationBlocked) as e:
                f.FirstRun(Report(fields)).keyboard_state()
            self.assertEqual("name-ime-state", f.evidence_failure(e.exception))
            self.assertNotIn(fields, str(e.exception))

    def test_unknown_or_changed_focus_cannot_receive_name_input(self):
        primary = "mCurrentFocus=Window{a12 u0 " + f.PACKAGE + "/com.android.launcher3.Launcher}"
        for other in (primary.replace("a12", "b13"), primary.replace("u0", "u10"),
                      primary.replace(f.PACKAGE, f.PACKAGE + ".other"),
                      primary + "\n" + primary, "mCurrentFocus=null"):
            class Foreign(Fixture):
                def shell(self, *args):
                    if args[:2] == ("dumpsys", "window"):
                        return other if self.keyboard else primary
                    if args[:2] in (("input", "keyevent"), ("input", "text")):
                        raise AssertionError("wrote after focus change")
                    return super().shell(*args)

            device = Foreign()
            device.page = f.NAME
            with self.subTest(other=other), self.assertRaises(f.FixtureObservationBlocked) as e:
                f.FirstRun(device).replace_name(f.INITIAL, "")
            self.assertEqual("name-input-owner", f.evidence_failure(e.exception))
            self.assertEqual(f.INITIAL, device.entered)

    def test_reject_wrong_transitions(self):
        for wrong, stage in (("ime-leaves-name", "blank-name-observe-value"),
                             ("accept-empty", "blank-name-rejection"),
                             ("persist-draft", "discard-unconfirmed-name"),
                             ("granted-role", "confirm-without-home-role"),
                             ("invalid-home", "home-before-decline"),
                             ("silent-grant", "confirm-without-home-role"),
                             ("changed-fallback", "home-after-cold-preparation"),
                             ("forget-completion", "cold-preparation"),
                             ("missing-offline-exit", "prep-offline-exit"),
                             ("preparation-over-workspace", "prep-home-workspace"),
                             ("broken-service", "prep-home-open-services"),
                             ("disabled-service", "prep-home-open-services"),
                             ("preparation-over-services", "prep-home-open-services"),
                             ("stuck-on-services", "prep-services-return-home"),
                             ("forget-offline-session", "warm-offline-home")):
            with self.subTest(wrong=wrong):
                journey = f.FirstRun(Fixture(wrong))
                with redirect_stdout(StringIO()), self.assertRaises(ValueError):
                    journey.replay()
                self.assertEqual(journey.stage, stage)

    def test_offline_round_trip_rejects_an_edge_preview_or_unowned_service_page(self):
        for wrong in ("edge-preview-no-switch", "wrong-service-parent",
                      "missing-service-workspace", "wrong-service-class"):
            with self.subTest(wrong=wrong):
                device = Fixture(wrong)
                journey = f.FirstRun(device)
                with redirect_stdout(StringIO()) as report, self.assertRaises(f.FixtureAssertion):
                    journey.replay()
                self.assertEqual("prep-home-open-services", journey.stage)
                self.assertNotIn("swipe-to-home", device.actions)
                self.assertNotIn("explicit offline exit reached usable Home", report.getvalue())
                if wrong == "edge-preview-no-switch":
                    self.assertEqual("workspace", device.page)
                    self.assertTrue(device.edge_preview)

    def test_evidence_failures_are_bounded_and_not_functional_failures(self):
        device = Fixture("invalid-home")
        with redirect_stdout(StringIO()), self.assertRaises(ValueError) as raised:
            f.FirstRun(device).replay()
        self.assertNotIsInstance(raised.exception, f.FixtureAssertion)
        self.assertNotIn("decline", device.actions)
        self.assertEqual("home-resolution", f.evidence_failure(raised.exception))
        for phase in ("uiautomator-dump", "uiautomator-pull", "uiautomator-xml",
                      "uiautomator-cleanup", "target-foreground"):
            with self.subTest(phase=phase):
                error = f.FixtureObservationBlocked(phase)
                self.assertIsInstance(error, f.FixtureBoundaryError)
                self.assertNotIsInstance(error, f.FixtureAssertion)
                self.assertEqual(phase, f.evidence_failure(error))
        for error, category in (
                (f.FixtureObservationBlocked("private raw observation"), "ui-observation"),
                (f.FixtureBoundaryError("private"), "foreground"),
                (f.subprocess.TimeoutExpired("private", 1), "adb-timeout"),
                (f.subprocess.CalledProcessError(1, "private"), "adb-operation"),
                (ET.ParseError("private"), "ui-xml"),
                (ValueError("private"), "invalid-evidence"),
                (ValueError("Ambiguous fixture control"), "ambiguous-control"),
                (RuntimeError("private"), "execution")):
            self.assertEqual(category, f.evidence_failure(error))

    def test_reject_foreign_duplicate_or_disabled_controls(self):
        root = Fixture().ui()
        button = f.control(root, "Next")
        self.assertIsNotNone(button)
        button.set("enabled", "false")
        self.assertIsNone(f.control(root, "Next"))
        button.set("enabled", "true")
        button.set("package", "foreign")
        self.assertIsNone(f.control(root, "Next"))
        button.set("package", f.PACKAGE)
        ET.SubElement(root, "node", attrib=button.attrib)
        with self.assertRaises(ValueError):
            f.control(root, "Next")


if __name__ == "__main__":
    unittest.main()
