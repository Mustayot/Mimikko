"""Controls for candidate first-run replay. All screens and input events are synthetic."""

from contextlib import redirect_stderr, redirect_stdout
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
        self.floating = self.assistant = self.exited = self.returned = False
        self.scrolled_settings = False
        self.service_scrolled = False
        self.service_swipes = 0
        self.page_swipes = 0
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

    def ui(self):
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
        if self.page == f.WELCOME:
            if self.wrong != "shortcut-no-title":
                root[-1].set("resource-id", f.PACKAGE + ":id/first_run_welcome_title")
            if self.wrong == "shortcut-wrong-title":
                root[-1].set("text", f.AGREEMENT)
            node("Wrong exit" if self.wrong == "shortcut-wrong-label" else maintained_string("guide_offline").upper(),
                 "Button", "welcome-offline", resource_id=f.PACKAGE + ":id/first_run_offline_exit")
            if self.wrong == "shortcut-disabled":
                root[-1].set("enabled", "false")
            if self.wrong == "shortcut-foreign":
                root[-1].set("package", "other")
            if self.wrong == "shortcut-wrong-id":
                root[-1].set("resource-id", f.PACKAGE + ":id/other")
            if self.wrong == "shortcut-duplicate":
                root.append(ET.fromstring(ET.tostring(root[-1])))
            if self.wrong == "shortcut-preparation":
                node(f.UNAVAILABLE)
            if self.wrong == "shortcut-changed-before-tap":
                self.welcome_reads = getattr(self, "welcome_reads", 0) + 1
                if self.welcome_reads == 2:
                    root[-1].set("bounds", "[30,0][50,50]")
            if self.wrong == "shortcut-null-read":
                raise f.FixtureObservationBlocked("uiautomator-dump")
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
                root[-1].set("class", "android.view.ViewGroup")
        elif self.page == "workspace":
            node("", resource_id=f.PACKAGE + ":id/workspace")
            root[-1].set("class", "android.view.ViewGroup")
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
            node("No original Assistant is prepared" if self.wrong == "generic-profile-label" else
                 "Original assistant not configured", resource_id=f.PACKAGE + ":id/my_assistant_profile_name")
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
            # Actual P9 is inside Workspace with the retained outer ServiceScroll.
            node("", resource_id=f.PACKAGE + ":id/workspace")
            root[-1].set("class", "android.view.ViewGroup")
            node("", "ScrollView", scrollable="true")
            scroll = root[-1]
            scroll.set("bounds", "[0,0][1080,1800]")
            if not self.service_scrolled and self.wrong != "missing-services-settings":
                node("", "TextView", "service-settings", resource_id=f.PACKAGE + ":id/service_settings",
                     enabled=str(self.wrong != "disabled-services-settings").lower())
                child = root[-1]; root.remove(child); scroll.append(child)
            if self.wrong != "broken-service":
                node("", "Button", "service-toggle",
                     resource_id=f.PACKAGE + ":id/service_fixture_toggle")
                child = root[-1]; root.remove(child); scroll.append(child)
        elif self.page == "fixture-menu":
            node("", "Button", "return-home", resource_id=f.PACKAGE + ":id/bird_return")
        else:
            node("NEXT", "Button", "next")
        return root

    def shell(self, *args):
        if args == ("cmd", "package", "resolve-activity", "--brief",
                    "-a", "android.intent.action.MAIN", "-c", "android.intent.category.HOME"):
            if self.wrong == "shortcut-home-changed" and "welcome-offline" in self.actions:
                return "other/.Home"
            if self.wrong == "invalid-home":
                return "No activity found"
            if self.wrong == "silent-grant" and self.page == f.CONFIRM:
                return f.PACKAGE + "/.Launcher"
            if self.wrong == "changed-on-assistant-return" and self.exited:
                return "other/.Home"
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
            if self.wrong == "shortcut-replaced-owner" and "welcome-offline" in self.actions:
                identity = "abc9"
            task = 10 if self.page == "m128" and self.wrong == "wrong-assistant-task" else 9
            component = f"{f.PACKAGE}/{name}"
            record = f"ActivityRecord{{{identity} u0 {component} t{task}}}"
            if args[1] == "activity":
                return "  mResumedActivity: " + record
            window = {f.WELCOME: "8001", "profile": "8002", "assistant-settings": "8003"}.get(self.page, identity)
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
            elif target == "welcome-offline":
                assert self.page == f.WELCOME
                if self.wrong != "shortcut-no-exit":
                    self.page = "workspace"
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
                self.service_scrolled = True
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
            self.page_swipes += 1
            self.page = "services"
        elif args == ("input", "swipe", "880", "720", "180", "720", "350"):
            assert self.page == "services"
            self.page = "workspace"
        elif args == ("input", "swipe", "540", "450", "540", "1350", "350"):
            assert self.page == "services"
            self.service_swipes += 1
            self.actions.append("scroll-services-top")
            if self.wrong != "stuck-services-scroll":
                self.service_scrolled = False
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
    def test_standalone_assistant_enters_through_welcome_without_completing_guide(self):
        device = Fixture()
        with redirect_stdout(StringIO()) as output:
            f.FirstRun(device).offline_shortcut()
        self.assertEqual(device.actions[:2], ["welcome-offline", "service-settings"])
        self.assertEqual(device.actions[-1], "m128-exit")
        self.assertEqual(device.page, "workspace")
        self.assertEqual(device.cold, 0)
        self.assertFalse(device.saved)
        self.assertTrue(device.exited)
        self.assertEqual(device.actions.count("welcome-offline"), 1)
        for action in ("next", "edit", "decline", "offline-exit", "service-toggle"):
            self.assertNotIn(action, device.actions)
        self.assertIn("Welcome shortcut: explicit offline exit reached the same Launcher", output.getvalue())
        self.assertIn("Candidate-only M128 checkpoint:", output.getvalue())

    def test_shortcut_requires_the_actual_welcome_and_same_visible_native_button(self):
        for wrong in ("shortcut-no-title", "shortcut-wrong-title", "shortcut-disabled", "shortcut-foreign",
                      "shortcut-wrong-id", "shortcut-wrong-label", "shortcut-duplicate", "shortcut-preparation",
                      "shortcut-changed-before-tap", "shortcut-null-read"):
            with self.subTest(wrong=wrong):
                device = Fixture(wrong)
                journey = f.FirstRun(device)
                with self.assertRaises(ValueError), redirect_stdout(StringIO()):
                    journey.offline_shortcut()
                self.assertNotIn("welcome-offline", device.actions)
                self.assertEqual(device.actions, [])

    def test_shortcut_rejects_stale_guide_or_changed_home_before_visiting_services(self):
        for wrong in ("shortcut-no-exit", "shortcut-replaced-owner", "shortcut-home-changed"):
            with self.subTest(wrong=wrong):
                device = Fixture(wrong)
                with self.assertRaises(ValueError), redirect_stdout(StringIO()):
                    f.FirstRun(device).offline_shortcut()
                self.assertEqual(device.actions, ["welcome-offline"])

    def test_shortcut_never_samples_the_retiring_dialog_and_proves_its_successor(self):
        class Dismissing(Fixture):
            def __init__(self):
                super().__init__()
                self.old_samples = 0
                self.settles = 0

            def shell(self, *args):
                result = super().shell(*args)
                if ("welcome-offline" in self.actions and not self.settles
                        and args[:3] == ("dumpsys", "-t", "1")):
                    # The accessibility snapshot or the next bounded settle may
                    # occur after Dialog.dismiss has changed the focused Window.
                    return result.replace("Window{aaa1 ", "Window{8001 ")
                return result

            def ui(self):
                if "welcome-offline" in self.actions and not self.settles:
                    self.old_samples += 1
                    self.settles += 1
                return super().ui()

            def pause(self):
                if "welcome-offline" in self.actions:
                    self.settles += 1

        device = Dismissing()
        with redirect_stdout(StringIO()) as report:
            f.FirstRun(device).offline_shortcut()
        self.assertEqual(0, device.old_samples)
        self.assertEqual(1, device.actions.count("welcome-offline"))
        self.assertTrue(device.exited)
        self.assertIn("Candidate-only M128 checkpoint:", report.getvalue())

    def test_shortcut_refuses_unqualified_dialog_successor(self):
        for wrong in ("changed-app", "changed-activity", "changed-task", "foreign", "null-focus",
                      "third-window", "old-focus-with-workspace", "stale-dialog-in-new-window",
                      "null-root", "wrong-workspace-class"):
            with self.subTest(wrong=wrong):
                class InvalidHandoff(Fixture):
                    successor_reads = 0

                    def shell(self, *args):
                        raw = super().shell(*args)
                        if "welcome-offline" not in self.actions:
                            return raw
                        if args[:3] == ("dumpsys", "-t", "1"):
                            if wrong == "changed-app":
                                return raw.replace("AppWindowToken{aaa1 ", "AppWindowToken{eeee ")
                            if wrong == "changed-activity":
                                return raw.replace("ActivityRecord{aaa1 ", "ActivityRecord{eeee ")
                            if wrong == "changed-task":
                                return raw.replace(" t9}", " t10}")
                            if wrong == "foreign":
                                return raw.replace(f.PACKAGE + "/", "foreign/")
                            if wrong == "null-focus":
                                return raw.replace(f"Window{{aaa1 u0 {f.PACKAGE}/{f.HOME_ACTIVITY}}}", "null")
                            if wrong == "old-focus-with-workspace":
                                return raw.replace("Window{aaa1 ", "Window{8001 ")
                            if wrong == "third-window" and self.successor_reads > 0:
                                return raw.replace("Window{aaa1 ", "Window{eeee ")
                        return raw

                    def ui(self):
                        root = super().ui()
                        if "welcome-offline" in self.actions:
                            self.successor_reads += 1
                            if wrong == "stale-dialog-in-new-window":
                                title = ET.SubElement(root, "node", package=f.PACKAGE, text=f.WELCOME)
                                title.set("resource-id", f.PACKAGE + ":id/first_run_welcome_title")
                            if wrong == "null-root":
                                raise f.FixtureEvidenceError(f.Evidence.NULL_ROOT)
                            if wrong == "wrong-workspace-class" and f.resource(root, "workspace") is not None:
                                f.resource(root, "workspace").set("class", "android.widget.TextView")
                        return root

                device = InvalidHandoff()
                journey = f.FirstRun(device)
                with self.assertRaises(ValueError), redirect_stdout(StringIO()) as report:
                    journey.offline_shortcut()
                self.assertEqual("shortcut-workspace", journey.stage)
                self.assertEqual(["welcome-offline"], device.actions)
                self.assertNotIn("Welcome shortcut:", report.getvalue())
                self.assertNotIn("Candidate-only M128 checkpoint:", report.getvalue())
                if wrong == "old-focus-with-workspace":
                    self.assertEqual(0, device.successor_reads)

    def test_shortcut_carries_exact_workspace_owner_into_first_assistant_proof(self):
        # A replacement occurs only after the shortcut's Workspace proof, while
        # HOME resolution still returns the unchanged system component.
        for replacement_at in (2, 3):
            for replacement in ("activity", "window", "app-window-token", "task"):
                with self.subTest(replacement_at=replacement_at, replacement=replacement):
                    class ReplacedAfterShortcut(Fixture):
                        resolutions = 0

                        def shell(self, *args):
                            state = super().shell(*args)
                            if args[:3] == ("cmd", "package", "resolve-activity"):
                                self.resolutions += 1
                            if (self.resolutions >= replacement_at
                                    and args[:2] == ("dumpsys", "activity")
                                    and replacement == "activity"):
                                return state.replace("ActivityRecord{aaa1 ", "ActivityRecord{eee8 ")
                            if self.resolutions >= replacement_at and args[:3] == ("dumpsys", "-t", "1"):
                                if replacement == "activity":
                                    return state.replace("ActivityRecord{aaa1 ", "ActivityRecord{eee8 ")
                                if replacement == "window":
                                    return state.replace("Window{aaa1 ", "Window{eee8 ")
                                if replacement == "app-window-token":
                                    return state.replace("AppWindowToken{aaa1 ", "AppWindowToken{eee8 ")
                                if replacement == "task":
                                    return state.replace(" t9}", " t10}")
                            if (self.resolutions >= replacement_at
                                    and args[:2] == ("dumpsys", "activity")
                                    and replacement == "task"):
                                return state.replace(" t9}", " t10}")
                            return state

                    device = ReplacedAfterShortcut()
                    journey = f.FirstRun(device)
                    with redirect_stdout(StringIO()) as report, self.assertRaises(f.FixtureObservationBlocked):
                        journey.offline_shortcut()
                    self.assertEqual("m128-home-owner", journey.stage)
                    self.assertEqual(["welcome-offline"], device.actions)
                    self.assertNotIn("Candidate-only M128 checkpoint:", report.getvalue())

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
        self.assertEqual(device.actions.count("m128-exit"), 1)
        self.assertIn("Candidate-only M128 checkpoint:", report.getvalue())
        self.assertTrue(device.exited)
        self.assertEqual(1, device.service_swipes)  # bird_return retained P9 scroll on warm Home
        self.assertEqual(device.cold, 2)
        self.assertTrue(device.saved)

    def test_reject_wrong_transitions(self):
        for wrong, stage in (("ime-leaves-name", "blank-name"),
                             ("accept-empty", "blank-name"),
                             ("persist-draft", "discard-unconfirmed-name"),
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
        assistant = ET.parse(files / "values/my_assistant.xml")
        self.assertEqual(f.M122_UNCONFIGURED,
                         assistant.find("./string[@name='my_assistant_source_unconfigured']").text)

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
                                 ("generic-profile-label", "open-assistant-settings"),
                                 ("disabled-settings", "open-assistant-settings"),
                                 ("foreign-settings", "open-assistant-settings"),
                                 ("skip-profile-return", "back-profile"),
                                 ("replaced-m128", "m128-exit"),
                                 ("replaced-home", None),
                                 ("changed-on-assistant-return", None)):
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

    def test_m128_reaches_settings_from_already_scrolled_services_or_warm_home(self):
        for page in ("services", "workspace"):
            with self.subTest(page=page):
                device = Fixture()
                device.page = page
                device.service_scrolled = True
                journey = f.FirstRun(device)
                with redirect_stdout(StringIO()) as report:
                    journey.assistant_offline("android/com.android.internal.app.ResolverActivity")
                self.assertEqual(int(page == "workspace"), device.page_swipes)
                self.assertEqual(1, device.service_swipes)
                self.assertLess(device.actions.index("scroll-services-top"),
                                device.actions.index("service-settings"))
                self.assertIn("Candidate-only M128 checkpoint:", report.getvalue())

    def test_m128_services_disabled_or_missing_row_does_not_replay_page_or_click(self):
        for wrong, scrolls in (("disabled-services-settings", 0), ("missing-services-settings", 1),
                               ("stuck-services-scroll", 1)):
            with self.subTest(wrong=wrong):
                device = Fixture(wrong)
                device.page = "services"
                device.service_scrolled = wrong == "stuck-services-scroll"
                journey = f.FirstRun(device)
                expected = f.FixtureAssertion if wrong == "disabled-services-settings" else f.FixtureObservationBlocked
                with redirect_stdout(StringIO()) as report, self.assertRaises(expected) as raised:
                    journey.assistant_offline("android/com.android.internal.app.ResolverActivity")
                if expected == f.FixtureObservationBlocked:
                    self.assertEqual("service-scroll-no-progress", f.evidence_failure(raised.exception))
                self.assertEqual(0, device.page_swipes)
                self.assertEqual(scrolls, device.service_swipes)
                self.assertNotIn("service-settings", device.actions)
                self.assertNotIn("Candidate-only M128 checkpoint:", report.getvalue())

    def test_m128_services_scroll_proof_rejects_foreign_ambiguous_and_changed_trees(self):
        for wrong in ("foreign-marker", "ambiguous-marker", "foreign-scroll", "ambiguous-scroll",
                      "null", "moved-marker", "moved-owner"):
            class InvalidServices(Fixture):
                reads = 0

                def ui(self):
                    root = super().ui()
                    self.reads += 1
                    scroll = next(node for node in root.iter("node")
                                  if node.get("class") == "android.widget.ScrollView")
                    marker = f.resource(root, "service_fixture_toggle")
                    if wrong == "foreign-marker":
                        marker.set("package", "foreign")
                    elif wrong == "ambiguous-marker":
                        ET.SubElement(scroll, "node", marker.attrib)
                    elif wrong == "foreign-scroll":
                        scroll.set("package", "foreign")
                    elif wrong == "ambiguous-scroll":
                        duplicate = ET.Element("node", scroll.attrib)
                        root.remove(scroll); duplicate.append(scroll); root.append(duplicate)
                    elif self.reads == 4:  # fresh authorization read of first vertical scroll
                        if wrong == "null":
                            raise f.FixtureEvidenceError(f.Evidence.NULL_ROOT)
                        if wrong == "moved-marker":
                            marker.set("bounds", "[20,10][60,60]")
                    return root

                def shell(self, *args):
                    result = super().shell(*args)
                    if wrong == "moved-owner" and self.reads == 4 and args == ("dumpsys", "activity", "activities"):
                        return result.replace("aaa1", "bbb1")
                    return result

            with self.subTest(wrong=wrong):
                device = InvalidServices()
                device.page = "services"
                device.service_scrolled = True
                journey = f.FirstRun(device)
                with redirect_stdout(StringIO()) as report, self.assertRaises(f.FixtureObservationBlocked):
                    journey.assistant_offline("android/com.android.internal.app.ResolverActivity")
                self.assertEqual([], device.actions)
                self.assertEqual(0, device.page_swipes)
                self.assertEqual(0, device.service_swipes)
                self.assertNotIn("Candidate-only M128 checkpoint:", report.getvalue())

    def test_m128_missing_target_then_different_activity_is_not_a_functional_failure(self):
        class LaterOwner(Fixture):
            def pause(self):
                self.page = "launcher-settings"

        device = LaterOwner()
        device.page = "workspace"
        for prior in (None, (f.HOME_ACTIVITY, "aaa1", "9")):
            device.page = "workspace"
            with self.subTest(prior=prior), self.assertRaises(f.FixtureObservationBlocked):
                f.FirstRun(device).native_proof(lambda root: None, f.HOME_ACTIVITY, prior)
            self.assertEqual([], device.actions)

    def test_m122_refusal_requires_original_only_rows_and_progression_absent(self):
        # Exercise both the original profile entry and the return from Settings.
        for after_settings in (False, True):
            for hidden in (*f.M122_NO_ROLE_HIDDEN, "generic-label"):
                class FalseRefusal(Fixture):
                    def ui(self):
                        root = super().ui()
                        if self.page == "profile" and ("back-settings" in self.actions) == after_settings:
                            if hidden == "generic-label":
                                f.resource(root, "my_assistant_profile_name").set(
                                    "text", "No original Assistant is prepared")
                                return root
                            progression = hidden in ("my_assistant_profile_level", "my_assistant_guest_rewards")
                            ET.SubElement(root, "node", {
                                "package": f.PACKAGE, "resource-id": f.PACKAGE + ":id/" + hidden,
                                "class": "android.widget.TextView" if progression else "android.widget.Button",
                                "enabled": "true", "clickable": str(not progression).lower(),
                                "bounds": "[40,100][180,150]", "text": "Unsupported original data",
                            })
                        return root

                with self.subTest(after_settings=after_settings, hidden=hidden):
                    device = FalseRefusal()
                    device.page = "workspace"
                    journey = f.FirstRun(device)
                    with redirect_stdout(StringIO()) as report, self.assertRaises(f.FixtureAssertion):
                        journey.assistant_offline("android/com.android.internal.app.ResolverActivity")
                    self.assertEqual("m128-profile-back-to-stage" if after_settings else
                                     "m128-open-assistant-settings", journey.stage)
                    self.assertEqual("profile", device.page)
                    self.assertEqual(after_settings, "open-assistant-settings" in device.actions)
                    self.assertEqual(after_settings, "back-settings" in device.actions)
                    self.assertNotIn("back-profile", device.actions)
                    self.assertNotIn("m128-exit", device.actions)
                    self.assertNotIn("Candidate-only M128 checkpoint:", report.getvalue())

    def test_m128_wrong_activity_is_an_observation_block(self):
        device = Fixture()
        device.page = "profile"
        with self.assertRaises(f.FixtureObservationBlocked) as raised:
            f.FirstRun(device).native_tap(lambda root: f.action(root, "my_assistant_settings"),
                                          f.HOME_ACTIVITY)
        self.assertEqual("target-foreground", f.evidence_failure(raised.exception))
        self.assertEqual([], device.actions)

    def test_m128_null_root_and_selector_diagnostics_never_repeat_input(self):
        for signal in (f.Evidence.NULL_ROOT, f.Evidence.IDLE_TIMEOUT, f.Evidence.SELECTOR):
            class FailedRead(Fixture):
                reads = 0

                def ui(self):
                    root = super().ui()
                    self.reads += 1
                    if self.reads == 2:
                        raise f.FixtureEvidenceError(signal, "private raw observation")
                    return root

            with self.subTest(signal=signal):
                device = FailedRead()
                device.page = "profile"
                journey = f.FirstRun(device)
                journey.stage = "m128-open-assistant-settings"
                def replay():
                    journey.native_tap(lambda root: f.action(root, "my_assistant_settings"),
                                       f.ASSISTANT_ACTIVITY)
                journey.replay = replay
                with patch.object(sys, "argv", ["fixture", "--serial", "emulator-5554", "--apk", "fake.apk"]), \
                        patch.object(f, "verified_device", return_value=device), \
                        patch.object(f, "FirstRun", return_value=journey), redirect_stderr(StringIO()) as errors:
                    self.assertEqual(2, f.main())
                self.assertEqual([], device.actions)
                self.assertEqual(2, device.reads)
                self.assertEqual(
                    "BLOCKED candidate-only first-run at m128-open-assistant-settings "
                    "(execution or evidence blocked: " + signal.value + ")\n", errors.getvalue())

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
