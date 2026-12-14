"""Controls for the Back-only Settings cancellation journey. All observations are synthetic."""

from contextlib import redirect_stdout
from io import StringIO
import unittest
from xml.etree import ElementTree as ET

from test_first_run_fixture import Fixture
import first_run_fixture as f
import first_run_settings_cancel as c


class SettingsFixture(Fixture):
    def __init__(self, wrong=None):
        super().__init__()
        self.wrong = wrong
        self.in_settings = False
        self.returned = False
        self.requests = 0
        self.backs = 0
        self.home_queries = 0
        self.dumps_removed = 0

    def ui(self):
        if self.in_settings:
            raise AssertionError("Candidate selector used in Settings")
        root = super().ui()
        if self.page == f.HOME_CHOICE:
            ET.SubElement(root, "node", attrib={
                "package": f.PACKAGE, "text": "Set", "class": "android.widget.RadioButton",
                "bounds": "[20,100][180,150]", "enabled": "true", "clickable": "true",
                "checkable": "true", "checked": "false" if self.wrong == "lost-choice" and self.returned
                else "true",
            })
        return root

    def act(self, package, step):
        if self.in_settings:
            if package != f.PACKAGE or step != ["back"]:
                raise AssertionError("Only Back is permitted in Settings")
            self.in_settings = False
            self.returned = True
            self.backs += 1
            if self.wrong == "auto-advanced":
                self.page = f.CONFIRM
            return
        super().act(package, step)

    def shell(self, *args):
        if args == ("am", "get-current-user"):
            return "0"
        if args[:3] == ("cmd", "package", "resolve-activity"):
            assert args[3:] == ("--components", "--user", "0", "-a", "android.intent.action.MAIN",
                                "-c", "android.intent.category.HOME", "-c", "android.intent.category.DEFAULT")
            self.home_queries += 1
            if self.wrong == "no-fallback":
                return "android/com.android.internal.app.ResolverActivity"
            if self.wrong == "candidate-held":
                return f.PACKAGE + "/.Launcher"
            if self.wrong == "changed-home" and self.home_queries > 1:
                return "org.example.launcher/.Alternate"
            return "com.android.launcher3/.Launcher"
        if self.in_settings:
            if args[:2] == ("uiautomator", "dump"):
                return ""
            if args[:2] == ("rm", "-f"):
                self.dumps_removed += 1
                return ""
            raise AssertionError("Unexpected Settings action")
        if self.page == f.HOME_CHOICE and args[:2] == ("input", "tap"):
            if self.targets[int(args[2])] != "next":
                raise AssertionError("No role choice may be changed")
            if not self.returned:
                self.requests += 1
                self.in_settings = True
                return ""
            self.selected = True
        return super().shell(*args)

    def run(self, *args):
        if not self.in_settings or args[:2] != ("exec-out", "cat"):
            raise AssertionError("Unexpected Settings snapshot command")
        owner = "org.example.foreign" if self.wrong == "foreign" else c.SETTINGS
        title = "Home app" if self.wrong == "wrong-panel" else c.TITLE
        return (f'<hierarchy rotation="0"><node package="{owner}"><node package="{owner}" '
                f'class="android.widget.TextView" text="{title}"/></node></hierarchy>').encode()


class SettingsCancellationTest(unittest.TestCase):
    def test_public_settings_back_then_explicit_next_preserve_fallback(self):
        device = SettingsFixture()
        out = StringIO()
        with redirect_stdout(out):
            c.SettingsCancellation(device).run()
        self.assertEqual(device.requests, 1)
        self.assertEqual(device.backs, 1)
        self.assertEqual(device.home_queries, 2)
        self.assertEqual(device.dumps_removed, 1)
        self.assertEqual(device.page, f.CONFIRM)
        self.assertEqual(out.getvalue().count("Settings cancellation checkpoint:"), 2)

    def test_block_before_settings_without_a_real_fallback(self):
        for wrong in ("no-fallback", "candidate-held"):
            with self.subTest(wrong=wrong):
                device = SettingsFixture(wrong)
                scene = c.SettingsCancellation(device)
                with self.assertRaisesRegex(ValueError, "resolved fallback Home"):
                    scene.run()
                self.assertEqual(device.requests, 0)

    def test_foreign_or_wrong_settings_panel_never_receives_back(self):
        for wrong in ("foreign", "wrong-panel"):
            with self.subTest(wrong=wrong):
                device = SettingsFixture(wrong)
                with self.assertRaisesRegex(ValueError, "Default apps page"):
                    c.SettingsCancellation(device).run()
                self.assertEqual(device.requests, 1)
                self.assertEqual(device.backs, 0)
                self.assertEqual(device.dumps_removed, 1)

    def test_cancel_does_not_auto_advance_drop_choice_or_change_home(self):
        for wrong, stage in (("auto-advanced", "settings-back"),
                             ("lost-choice", "settings-back"),
                             ("changed-home", "home-no")):
            with self.subTest(wrong=wrong), redirect_stdout(StringIO()):
                device = SettingsFixture(wrong)
                scene = c.SettingsCancellation(device)
                with self.assertRaises(ValueError):
                    scene.run()
                self.assertEqual(scene.stage, stage)
                self.assertEqual(device.requests, 1)
                self.assertEqual(device.backs, 1)


if __name__ == "__main__":
    unittest.main()
