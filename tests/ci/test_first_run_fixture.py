"""Controls for candidate first-run replay. All screens and input events are synthetic."""

from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
import subprocess
import sys
import unittest
from unittest.mock import patch
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools" / "verification"))
import first_run_fixture as f
import companion_fixture as companion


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
        self.floating = self.assistant = self.exited = self.returned = False
        self.scrolled_settings = False
        self.profile_dumped = False

    def act(self, package, step):
        assert package == f.PACKAGE
        if step == ["back"]:
            prior = {"floating": "tools", "tools": "launcher-settings", "launcher-settings": "services"}
            if self.page in prior:
                self.actions.append("back-" + self.page)
                self.page = prior[self.page]
                return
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

    def ui(self, *, watch_null_root=False, recovery_read=False):
        root = ET.Element("hierarchy")
        self.targets = {}

        def node(text, kind="TextView", target=None, **attrs):
            x = 20 + len(self.targets) * 50
            if target is not None:
                self.targets[x + 10] = target
            if "resource_id" in attrs:
                attrs["resource-id"] = attrs.pop("resource_id")
            ET.SubElement(root, "node", package=f.PACKAGE, text=text,
                          bounds=f"[{x},0][{x+20},50]",
                          attrib={"class": "android.widget." + kind, "enabled": "true",
                                  "clickable": str(target is not None).lower(), **attrs})

        node(self.page)
        if self.page in {"launcher-settings", "tools", "floating"}:
            node("", "ImageButton", "launcher-back", resource_id=f.PACKAGE + ":id/launcher_settings_back",
                 **{"content-desc": "Back"})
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
        elif self.page == "workspace":
            node("", resource_id=f.PACKAGE + ":id/workspace")
            if self.floating and self.assistant:
                node("", "FrameLayout", "floating-assistant", **{"content-desc": "Assistant page"})
        elif self.page == "launcher-settings":
            node("Launcher settings", resource_id=f.PACKAGE + ":id/launcher_settings_heading")
            node("", "ScrollView", resource_id=f.PACKAGE + ":id/launcher_settings_scroll_area",
                 scrollable="true")
            if self.scrolled_settings:
                node("", "Button", "open-tools", resource_id=f.PACKAGE + ":id/launcher_settings_tools",
                     **{"content-desc": "Desktop tools"})
        elif self.page == "tools":
            node("Desktop tools", resource_id=f.PACKAGE + ":id/launcher_settings_heading")
            node("", "Button", "open-floating", **{"content-desc": "Floating control"})
        elif self.page == "floating":
            node("Floating control", resource_id=f.PACKAGE + ":id/launcher_settings_heading")
            for label, action, checked in (
                    ("Enable floating control", "enable-floating", self.floating),
                    ("Use Assistant actions", "enable-assistant", self.assistant)):
                node(label, "Switch", action, checkable="true", checked=str(checked).lower())
        elif self.page == "m128":
            if self.wrong != "no-unavailable-notice":
                node("The full-size original character is not available here yet.",
                     resource_id=f.PACKAGE + ":id/floating_assistant_unavailable")
            for key, label, target in (
                    ("mine", "Assistant", "open-profile"), ("bangumi", "Bangumi", "bangumi"),
                    ("schedule", "Roster", "roster"), ("exit", "Exit", "m128-exit")):
                if self.wrong == "missing-roster" and key == "schedule":
                    continue
                node(label, "Button", target,
                     resource_id=f.PACKAGE + ":id/floating_assistant_" + key)
                last = root[-1]
                # The Activity's four controls stack vertically down the end edge.
                y = 120 + len(self.targets) * 80
                last.set("bounds", f"[800,{y}][850,{y+48}]")
                self.targets[825, y + 24] = target
        elif self.page == "profile":
            self.profile_dumped = True
            node("No original Assistant is prepared",
                 resource_id=f.PACKAGE + ":id/my_assistant_profile_name")
            node("", "ImageButton", "back-profile",
                 resource_id=f.PACKAGE + ":id/my_assistant_screen_back", **{"content-desc": "Back"})
            node("", "LinearLayout", "open-assistant-settings",
                 resource_id=f.PACKAGE + ":id/my_assistant_settings",
                 enabled=str(self.wrong != "disabled-settings").lower(),
                 **{"content-desc": "Assistant settings"})
            if self.wrong == "foreign-settings":
                root[-1].set("package", "foreign")
        elif self.page == "assistant-settings":
            node("Assistant settings", resource_id=f.PACKAGE + ":id/assistant_page_title")
            node("Companion voice reminders", "Switch", "voice-master",
                 resource_id=f.PACKAGE + ":id/my_assistant_voice_master", checkable="true")
            node("", "ImageButton", "back-settings",
                 resource_id=f.PACKAGE + ":id/my_assistant_screen_back", **{"content-desc": "Back"})
        elif self.page == "services":
            node("", "TextView", "service-settings", resource_id=f.PACKAGE + ":id/service_settings")
            if self.wrong != "broken-service":
                node("", "Button", "service-toggle",
                     resource_id=f.PACKAGE + ":id/service_fixture_toggle")
        elif self.page == "fixture-menu":
            node("", "Button", "return-home", resource_id=f.PACKAGE + ":id/bird_return")
        else:
            node("NEXT", "Button", "next")
        return root

    def shell(self, *args):
        if args == ("cmd", "package", "resolve-activity", "--brief",
                    "-a", "android.intent.action.MAIN", "-c", "android.intent.category.HOME"):
            if self.wrong == "invalid-home":
                return "No activity found"
            if self.wrong == "silent-grant" and self.page == f.CONFIRM:
                return f.PACKAGE + "/.Launcher"
            if self.wrong == "changed-fallback" and self.cold == 2:
                return "other/.Home"
            return "priority=0\nandroid/com.android.internal.app.ResolverActivity"
        if args in (("dumpsys", "activity", "activities"), ("dumpsys", "-t", "1", "window", "windows")):
            if self.page in {"m128", "profile", "assistant-settings"}:
                name = ".proxy.ServantProxyActivity"
                identity = "aaa4" if self.returned and self.wrong == "replaced-m128" else "aaa3"
            elif self.page in {"launcher-settings", "tools", "floating"}:
                name = "com.android.launcher3.DesktopTools"
                identity = {"launcher-settings": "aaa2", "tools": "aaa6", "floating": "aaa7"}[self.page]
            else:
                name = "com.android.launcher3.Launcher"
                identity = "aaa5" if self.exited and self.wrong == "replaced-home" else "aaa1"
            task = 10 if self.page == "m128" and self.wrong == "wrong-assistant-task" else 9
            component = f"{f.PACKAGE}/{name}"
            record = f"ActivityRecord{{{identity} u0 {component} t{task}}}"
            if args[1] == "activity":
                return "  mResumedActivity: " + record
            window = {"profile": "8002", "assistant-settings": "8003"}.get(self.page, identity)
            return (f"  mCurrentFocus=Window{{{window} u0 {component}}}\n"
                    f"  mFocusedApp=AppWindowToken{{{identity} token=Token{{cc {record}}}}}")
        if args[:2] == ("input", "tap"):
            point = (int(args[2]), int(args[3]))
            target = self.targets[point if point in self.targets else point[0]]
            self.actions.append(target)
            if target == "edit":
                self.keyboard = True
            elif target in ("employed", "decline"):
                self.selected = True
            elif target == "offline-exit":
                assert self.page == f.UNAVAILABLE
                if self.wrong != "preparation-over-workspace":
                    self.page = "workspace"
            elif target == "service-toggle":
                assert self.page == "services"
                self.page = "fixture-menu"
            elif target == "return-home":
                assert self.page == "fixture-menu"
                self.page = "workspace"
            elif target == "service-settings":
                assert self.page == "services"
                self.page = "launcher-settings"
            elif target == "open-tools":
                assert self.page == "launcher-settings" and self.scrolled_settings
                self.page = "tools"
            elif target == "open-floating":
                assert self.page == "tools"
                self.page = "floating"
            elif target == "enable-floating":
                assert self.page == "floating"
                self.floating = True
            elif target == "enable-assistant":
                assert self.page == "floating" and self.floating
                self.assistant = True
            elif target == "floating-assistant":
                assert self.page == "workspace" and self.assistant and self.floating
                self.page = "m128"
            elif target == "open-profile":
                assert self.page == "m128"
                self.page = "profile"
            elif target == "open-assistant-settings":
                assert self.page == "profile"
                self.page = "assistant-settings"
            elif target == "back-settings":
                assert self.page == "assistant-settings"
                self.page = "m128" if self.wrong == "skip-profile-return" else "profile"
            elif target == "back-profile":
                assert self.page == "profile"
                self.page = "m128"
                self.returned = True
            elif target == "m128-exit":
                assert self.page == "m128"
                self.page = "workspace"
                self.exited = True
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
            self.page = "services"
        elif args == ("input", "swipe", "880", "720", "180", "720", "350"):
            assert self.page == "services"
            self.page = "workspace"
        elif args == ("input", "swipe", "80", "38", "80", "12", "350"):
            assert self.page == "launcher-settings"
            self.scrolled_settings = True
            self.actions.append("scroll-launcher-settings")
        elif args[:2] == ("input", "keyevent"):
            assert self.keyboard
            if args[2] != "KEYCODE_MOVE_END":
                assert set(args[2:]) == {"KEYCODE_DEL"}
                self.entered = self.entered[:max(0, len(self.entered) - len(args[2:]))]
        elif args[:2] == ("input", "text"):
            assert self.keyboard and args[2] in (f.DRAFT, f.PROFILE)
            self.entered += args[2]
        elif args == ("dumpsys", "input_method"):
            return "mInputShown=" + str(self.keyboard).lower()
        else:
            raise AssertionError("Unexpected shell input")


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
                          if action in {"offline-exit", "service-toggle", "return-home"}],
                         ["offline-exit", "service-toggle", "return-home"])
        self.assertEqual(f.UNAVAILABLE, device.page)
        self.assertEqual(device.actions.count("decline"), 1)
        self.assertEqual(device.cold, 2)
        self.assertTrue(device.saved)

    def test_reject_wrong_transitions(self):
        for wrong, stage in (("ime-leaves-name", "blank-name"),
                             ("accept-empty", "blank-name"),
                             ("persist-draft", "discard-unconfirmed-name-welcome"),
                             ("granted-role", "confirm-without-home-role"),
                             ("invalid-home", "home-before-decline"),
                             ("silent-grant", "confirm-without-home-role"),
                             ("changed-fallback", "home-after-cold-preparation"),
                             ("forget-completion", "cold-preparation"),
                             ("missing-offline-exit", "prep-offline-exit"),
                             ("preparation-over-workspace", "prep-home-workspace"),
                             ("broken-service", "prep-home-service-round-trip"),
                             ("forget-offline-session", "warm-offline-home")):
            with self.subTest(wrong=wrong):
                journey = f.FirstRun(Fixture(wrong))
                with redirect_stdout(StringIO()), self.assertRaises(ValueError):
                    journey.replay()
                self.assertEqual(journey.stage, stage)

    def test_m128_tab_selectors_follow_the_maintained_native_layout_order(self):
        android = "{http://schemas.android.com/apk/res/android}"
        files = ROOT / "app/src/main/res"
        layout = ET.parse(files / "layout/floating_assistant_page.xml")
        labels = ET.parse(files / "values/floating_servant.xml")
        actual = [(button.get(android + "id").removeprefix("@+id/floating_assistant_"),
                   labels.find(f"./string[@name='{button.get(android + 'text')[8:]}']").text)
                  for button in layout.iter("Button")]
        self.assertEqual(f.M128_TABS, tuple(actual))
        notice = labels.find("./string[@name='floating_servant_missing_renderer']")
        self.assertEqual(f.M128_UNAVAILABLE, notice.text)

    def test_m128_native_candidate_round_trip_keeps_the_same_home_and_profile_route(self):
        device = Fixture()
        device.page = "workspace"
        journey = f.FirstRun(device)
        with redirect_stdout(StringIO()) as report:
            journey.assistant_offline("android/com.android.internal.app.ResolverActivity")
        self.assertEqual(device.actions, [
            "service-settings", "scroll-launcher-settings", "open-tools", "open-floating",
            "enable-floating", "enable-assistant", "back-floating", "back-tools",
            "back-launcher-settings", "floating-assistant", "open-profile",
            "open-assistant-settings", "back-settings", "back-profile", "m128-exit",
        ])
        self.assertEqual("workspace", device.page)
        self.assertIn("Candidate-only M128 checkpoint:", report.getvalue())

    def test_m128_refuses_a_missing_control_or_wrong_native_return_before_further_input(self):
        for wrong, forbidden in (("no-unavailable-notice", "open-profile"),
                                 ("missing-roster", "open-profile"),
                                 ("wrong-assistant-task", "open-profile"),
                                 ("disabled-settings", "open-assistant-settings"),
                                 ("foreign-settings", "open-assistant-settings"),
                                 ("skip-profile-return", "back-profile"),
                                 ("replaced-m128", "m128-exit"),
                                 ("replaced-home", None)):
            with self.subTest(wrong=wrong):
                device = Fixture(wrong)
                device.page = "workspace"
                journey = f.FirstRun(device)
                with redirect_stdout(StringIO()) as report, self.assertRaises(ValueError):
                    journey.assistant_offline("android/com.android.internal.app.ResolverActivity")
                self.assertNotIn(forbidden, device.actions)
                self.assertNotIn("Candidate-only M128 checkpoint:", report.getvalue())

    def test_m128_does_not_tap_a_profile_read_from_a_replaced_focused_window(self):
        class CoveredProfile(Fixture):
            def shell(self, *args):
                if args == ("dumpsys", "-t", "1", "window", "windows"):
                    window = "9002" if self.profile_dumped else "9001"
                    activity = f.PACKAGE + "/.proxy.ServantProxyActivity"
                    return (f"  mCurrentFocus=Window{{{window} u0 {activity}}}\n"
                            f"  mFocusedApp=AppWindowToken{{ab token=Token{{ac ActivityRecord{{aaa3 u0 {activity} t9}}}}}}")
                return super().shell(*args)

        device = CoveredProfile()
        device.page = "profile"
        before = f.activity_owner(device)
        journey = f.FirstRun(device)
        with self.assertRaises(f.FixtureObservationBlocked):
            journey.native_tap(lambda root: f.action(root, "my_assistant_settings"),
                               f.ASSISTANT_ACTIVITY, before)
        self.assertEqual(before, f.activity_owner(device))
        self.assertNotIn("open-assistant-settings", device.actions)

    def test_m128_requires_a_fresh_unique_unchanged_target_on_the_same_window(self):
        class ChangedTarget(Fixture):
            reads = 0

            def ui(self):
                root = super().ui()
                self.reads += 1
                if self.reads == 2:
                    node = f.resource(root, "my_assistant_settings")
                    if self.wrong == "resized":
                        node.set("bounds", "[400,400][500,500]")
                    elif self.wrong == "foreign":
                        node.set("package", "foreign")
                    else:
                        ET.SubElement(root, "node", node.attrib)
                return root

        for wrong in ("resized", "foreign", "ambiguous"):
            with self.subTest(wrong=wrong):
                device = ChangedTarget(wrong)
                device.page = "profile"
                with self.assertRaises(f.FixtureObservationBlocked):
                    f.FirstRun(device).native_tap(lambda root: f.action(root, "my_assistant_settings"),
                                                  f.ASSISTANT_ACTIVITY)
                self.assertEqual(2, device.reads)
                self.assertEqual([], device.actions)

    def test_m128_refuses_window_replacement_before_footer_swipe(self):
        class ReplacementFooter(Fixture):
            reads = 0

            def ui(self):
                root = super().ui()
                if self.page == "launcher-settings":
                    self.reads += 1
                return root

            def shell(self, *args):
                output = super().shell(*args)
                if args == ("dumpsys", "-t", "1", "window", "windows") and self.reads == 2:
                    return output.replace("Window{aaa2", "Window{b001")
                return output

        device = ReplacementFooter()
        device.page = "workspace"
        journey = f.FirstRun(device)
        with self.assertRaises(f.FixtureObservationBlocked):
            journey.assistant_offline("android/com.android.internal.app.ResolverActivity")
        self.assertEqual("m128-open-desktop-tools", journey.stage)
        self.assertNotIn("scroll-launcher-settings", device.actions)

    def test_m128_refuses_back_after_the_focused_app_token_changes_during_final_dump(self):
        class ReplacementPanel(Fixture):
            reads = 0

            def ui(self):
                self.reads += 1
                return super().ui()

            def shell(self, *args):
                output = super().shell(*args)
                if args == ("dumpsys", "-t", "1", "window", "windows") and self.reads == 2:
                    return output.replace("AppWindowToken{aaa7", "AppWindowToken{b002")
                return output

        device = ReplacementPanel()
        device.page = "floating"
        journey = f.FirstRun(device)
        candidate = journey.native_proof(lambda root: f.action(root, "launcher_settings_back"), f.TOOLS_ACTIVITY)
        with self.assertRaises(f.FixtureObservationBlocked):
            journey.native_send(candidate, lambda _: device.act(f.PACKAGE, ["back"]))
        self.assertEqual("floating", device.page)
        self.assertEqual([], device.actions)

    def test_m128_wms_disagrees_with_foreign_or_ambiguous_focused_windows(self):
        for wrong in ("foreign-package", "wrong-window-owner", "ambiguous-window"):
            class InvalidFocus(Fixture):
                def shell(self, *args):
                    output = super().shell(*args)
                    if args == ("dumpsys", "-t", "1", "window", "windows"):
                        if wrong == "foreign-package":
                            return output.replace(f.PACKAGE, "other.application", 1)
                        if wrong == "wrong-window-owner":
                            return output.replace(".proxy.ServantProxyActivity", ".OtherActivity", 1)
                        return output + "\n" + output.splitlines()[0]
                    return output

            with self.subTest(wrong=wrong):
                device = InvalidFocus()
                device.page = "profile"
                with self.assertRaises(f.FixtureObservationBlocked):
                    f.FirstRun(device).native_tap(lambda root: f.action(root, "my_assistant_settings"),
                                                  f.ASSISTANT_ACTIVITY)
                self.assertEqual([], device.actions)

    def test_initial_name_transition_reacquires_only_one_qualified_null_root(self):
        marker = b"ERROR: null root node returned by UiTestAutomationBridge."
        for mode, ready, expected_reads, taps in (
            ("normal", True, 0, 5),
            ("normal-without-focus-proof", True, 0, 5),
            ("before-next", False, 0, 4),
            ("before-next-popup-during-final-am", False, 0, 4),
            ("before-next-covered", False, 0, 4),
            ("after-next", True, 1, 5),
            ("wrong-owner", False, 0, 5),
            ("covered", False, 0, 5),
            ("different-task", False, 0, 5),
            ("changed-window", False, 0, 5),
            ("changed-token", False, 0, 5),
            ("changed-record", False, 0, 5),
            ("changed-after", False, 1, 5),
            ("popup-during-final-am", False, 1, 5),
            ("foreign-dom", False, 1, 5),
            ("old-page", False, 1, 5),
            ("nonzero", False, 0, 5),
            ("idle", False, 0, 5),
            ("unknown-warning", False, 0, 5),
            ("dirty", False, 0, 5),
            ("interrupted", False, 1, 5),
            ("second-null", False, 1, 5),
            ("another-null-after-recovery", False, 1, 5),
        ):
            with self.subTest(mode=mode):
                scene = Fixture()
                device = companion.FixtureAVD("emulator-5554")
                state = {"failed": False, "recovery": 0, "failed_path": None,
                         "paths": [], "cleaned": [], "launches": 0, "inputs": 0,
                         "date_seen": 0, "name_seen": 0, "popup": False}
                payloads = {}

                def executed(args, **kwargs):
                    self.assertEqual(["adb", "-s", "emulator-5554"], args[:3])
                    tail = args[3:]
                    verb = tuple(tail[1:3])
                    out = err = b""
                    if tail[:4] == ["shell", "am", "start", "-W"]:
                        state["launches"] += 1
                        scene.act(f.PACKAGE, ["icon"])
                        out = b"Status: ok"
                    elif tail[:3] == ["shell", "input", "tap"]:
                        state["inputs"] += 1
                        self.assertFalse(state["popup"], "Stale recovered Date snapshot sent input to popup")
                        self.assertFalse(state["failed"] and not mode.startswith("before-next"))
                        scene.shell(*tail[1:])
                    elif tail[:3] == ["shell", "uiautomator", "dump"]:
                        remote = tail[-1]
                        self.assertNotIn(remote, state["paths"])
                        state["paths"].append(remote)
                        if scene.page == f.DATE:
                            state["date_seen"] += 1
                        elif scene.page == f.NAME:
                            state["name_seen"] += 1
                        target = ((scene.page == f.NAME and state["name_seen"] == 1 and not mode.startswith("before-next"))
                                  or (scene.page == f.DATE and state["date_seen"] == 2 and mode.startswith("before-next")))
                        if not mode.startswith("normal") and not state["failed"] and target:
                            state["failed"] = True
                            state["failed_path"] = remote
                            if mode == "nonzero":
                                raise subprocess.CalledProcessError(1, args, stderr=marker)
                            err = {
                                "idle": b"ERROR: could not get idle state.",
                                "unknown-warning": b"unrecognized " + marker,
                            }.get(mode, marker)
                            if mode == "unknown-warning":
                                # Unknown output remains an ordinary missing-XML failure.
                                return subprocess.CompletedProcess(args, 0, out, err)
                        elif (state["failed"] and state["recovery"] == 0):
                            # An actual extra snapshot of the same substage, not an input resend.
                            state["recovery"] += 1
                            if mode == "interrupted":
                                raise subprocess.TimeoutExpired(args, 60)
                            if mode == "second-null":
                                err = marker
                            elif mode == "another-null-after-recovery":
                                pass
                        elif mode == "another-null-after-recovery" and scene.page == f.NAME:
                            err = marker

                        if not err:
                            xml = scene.ui()
                            package = ("other.application" if mode == "foreign-dom" and state["failed"]
                                       else f.PACKAGE)
                            if mode == "old-page" and state["failed"]:
                                xml[0].set("text", f.DATE)
                            wrapper = ET.Element("hierarchy", rotation="0")
                            ET.SubElement(wrapper, "node", package=package).extend(xml)
                            payloads[remote] = ET.tostring(wrapper)
                    elif tail[:2] == ["exec-out", "cat"]:
                        if tail[-1] not in payloads:
                            raise subprocess.CalledProcessError(1, args, stderr=b"private shell output")
                        out = payloads[tail[-1]]
                    elif tail[:3] == ["shell", "rm", "-f"]:
                        state["cleaned"].append(tail[-1])
                        if mode == "dirty" and tail[-1] == state["failed_path"]:
                            raise subprocess.CalledProcessError(1, args, stderr=b"private cleanup output")
                    elif verb in (("dumpsys", "-t"), ("dumpsys", "activity")):
                        text = scene.shell(*tail[1:])
                        if verb == ("dumpsys", "-t"):
                            if mode == "normal-without-focus-proof":
                                text = "DUMP TIMEOUT"
                            elif mode == "wrong-owner" or (
                                    mode in ("covered", "before-next-covered") and state["failed"]):
                                text = text.replace(f.PACKAGE, "other.application", 1)
                            elif state["popup"] or (mode == "changed-window" and state["failed"]) or (
                                    mode == "changed-after" and state["recovery"] > 0):
                                text = text.replace("Window{aaa1", "Window{bbb1")
                            elif mode == "changed-token" and state["failed"]:
                                text = text.replace("AppWindowToken{aaa1", "AppWindowToken{bbb1")
                        elif state["failed"]:
                            # WMS focus changes as AM completes, while its ActivityRecord is unchanged.
                            if mode.endswith("popup-during-final-am") and state["recovery"] == 1:
                                state["popup"] = True
                            if mode == "different-task":
                                text = text.replace(" t9", " t10")
                            elif mode == "changed-record":
                                text = text.replace("ActivityRecord{aaa1", "ActivityRecord{bbb1")
                        out = text.encode()
                    else:
                        self.fail("Unexpected launch/observation command")
                    return subprocess.CompletedProcess(args, 0, out, err)

                journey = f.FirstRun(device)
                with patch.object(subprocess, "run", side_effect=executed), patch.object(
                    device, "pause"
                ), redirect_stdout(StringIO()) as trace:
                    if ready:
                        try:
                            journey.open_name(cold=False)
                        except f.FixtureObservationBlocked as error:
                            self.fail(f"Qualified APK observation did not recover: {error}")
                        self.assertEqual(f.NAME, scene.page)
                    else:
                        with self.assertRaises(f.FixtureObservationBlocked) as failure:
                            journey.open_name(cold=False)
                        self.assertNotIn("private", str(failure.exception))
                        step = "initial-icon-name-next" if mode.startswith("before-next") else "initial-icon-name"
                        self.assertEqual(step, journey.stage)
                self.assertEqual(1, state["launches"])
                self.assertEqual(taps, state["inputs"])
                self.assertEqual(state["paths"], state["cleaned"])
                self.assertEqual(expected_reads, state["recovery"])
                self.assertEqual(
                    1 if mode in ("after-next", "another-null-after-recovery") else 0,
                    trace.getvalue().count("one guarded Name-transition read recovered"))
                self.assertNotIn("UiTestAutomationBridge", trace.getvalue())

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
