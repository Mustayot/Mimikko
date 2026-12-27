"""Keep the candidate desktop journey fail-closed without touching an emulator."""
import contextlib
from io import StringIO
from pathlib import Path
import subprocess
import sys
import unittest
from unittest.mock import Mock, patch
from xml.etree.ElementTree import Element, SubElement

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools" / "verification"))
import desktop_fixture as fixture


def hierarchy(*apps):
    root = Element("hierarchy")
    folder = SubElement(root, "node", attrib={
        "package": fixture.PACKAGE, "resource-id": fixture.PACKAGE + ":id/folder_content"})
    for title, bounds in apps:
        SubElement(folder, "node", attrib={
            "package": fixture.PACKAGE, "text": title, "bounds": bounds,
            "clickable": "true", "enabled": "true"})
    return root


class DesktopFixtureTest(unittest.TestCase):
    def test_child_order_is_from_positions_inside_folder_not_xml_order(self):
        root = hierarchy((fixture.ALPHA, "[90,20][120,60]"),
                         (fixture.BETA, "[30,20][60,60]"))
        self.assertEqual(fixture.leaf_order(root), (fixture.BETA, fixture.ALPHA))

    def test_missing_duplicate_outside_and_foreign_rows_do_not_qualify(self):
        root = hierarchy((fixture.BETA, "[30,20][60,60]"))
        self.assertIsNone(fixture.leaf_order(root))
        root = hierarchy((fixture.ALPHA, "[90,20][120,60]"),
                         (fixture.BETA, "[30,20][60,60]"))
        root[0][1].set("package", fixture.DEVICE_FIXTURE)
        self.assertIsNone(fixture.leaf_order(root))
        root[0][1].set("package", fixture.PACKAGE)
        SubElement(root[0], "node", attrib=root[0][1].attrib)
        self.assertIsNone(fixture.leaf_order(root))
        self.assertIsNone(fixture.leaf_order(Element("hierarchy")))

    def test_third_folder_cell_cannot_pass_even_if_disabled(self):
        root = hierarchy((fixture.ALPHA, "[90,20][120,60]"),
                         (fixture.BETA, "[30,20][60,60]"),
                         ("Unexpected", "[140,20][170,60]"))
        self.assertIsNone(fixture.leaf_order(root))
        root[0][2].set("enabled", "false")
        root[0][2].set("clickable", "false")
        self.assertIsNone(fixture.leaf_order(root))

    def test_each_retry_checks_own_home_before_dumping(self):
        device = Mock()
        device.ui.return_value = Element("hierarchy")
        device.shell.side_effect = ["mResumedActivity: ActivityRecord{a u0 " + fixture.HOME + " t8}",
                                    "mResumedActivity: ActivityRecord{b u0 other.test/.Asset t8}"]
        journey = fixture.DesktopJourney(device)
        with self.assertRaises(fixture.FixtureBoundaryError):
            journey.wait_for(lambda _: None)
        device.ui.assert_called_once()
        device.ui.reset_mock()
        device.shell.side_effect = None
        device.shell.return_value = "mResumedActivity: ActivityRecord{a u10 " + fixture.HOME + " t8}"
        with self.assertRaises(fixture.FixtureBoundaryError):
            journey.visible("workspace")
        device.ui.assert_not_called()

    def test_external_or_ambiguous_foreground_never_sends_input(self):
        device = Mock()
        for output in ("", "mResumedActivity: ActivityRecord{a u0 other.test/.Asset",
                       "mResumedActivity: ActivityRecord{a u0 " + fixture.HOME
                       + "\nmResumedActivity: ActivityRecord{b u0 " + fixture.BETA_ACTIVITY):
            device.shell.reset_mock()
            device.shell.return_value = output
            with self.assertRaises(fixture.FixtureBoundaryError):
                fixture.DesktopJourney(device).key("KEYCODE_BACK")
            device.shell.assert_called_once_with("dumpsys", "activity", "activities")

    def test_background_process_absence_requires_exit_status_not_empty_output(self):
        self.assertTrue(fixture.process_absent("result=1"))
        for out in ("", "413\nresult=0", "pidof: not found\nresult=127", "result=0"):
            self.assertFalse(fixture.process_absent(out))

    def test_back_stops_as_soon_as_surface_with_input_focus_is_gone(self):
        journey = fixture.DesktopJourney(Mock())
        journey.visible = Mock(side_effect=[True, True, False])
        journey.key = Mock()
        journey.back_until_hidden("folder_content")
        self.assertEqual(journey.key.call_count, 2)
        journey.key.assert_called_with("KEYCODE_BACK")
        journey.visible = Mock(return_value=True)
        with self.assertRaises(fixture.FixtureAssertion):
            journey.back_until_hidden("folder_content")

    def test_local_preflight_rejects_non_emulator_serial_before_any_command(self):
        with patch.object(fixture.subprocess, "run") as run:
            with self.assertRaises(ValueError):
                fixture.preflight("physical", Path("candidate.apk"), Path("fixture.apk"))
            run.assert_not_called()

    def test_no_adb_invocation_when_local_preflight_is_incomplete(self):
        for links, env, adb in (
                (b"1: lo: <UP>\n2: eth0: <UP>\n", {}, "/tools/adb"),
                (b"1: lo: <UP>\n", {"ADB_SERVER_SOCKET": "other"}, "/tools/adb"),
                (b"1: lo: <UP>\n", {"ANDROID_ADB_SERVER_ADDRESS": "other"}, "/tools/adb"),
                (b"1: lo: <UP>\n", {"ANDROID_ADB_SERVER_PORT": "1234"}, "/tools/adb"),
                (b"1: lo: <UP>\n", {}, None)):
            with patch.dict(fixture.os.environ, env, clear=True), \
                    patch.object(fixture.shutil, "which", return_value=adb), \
                    patch.object(fixture.subprocess, "run", return_value=Mock(stdout=links)) as run:
                with self.assertRaises(ValueError):
                    fixture.preflight("emulator-5554", Path("candidate.apk"), Path("fixture.apk"))
                run.assert_called_once_with(["ip", "-o", "link", "show"], capture_output=True,
                                            timeout=4, check=True)

    def test_local_isolation_precedes_adb_listing_and_extra_devices_block_app_probe(self):
        outputs = [Mock(stdout=b"1: lo: <LOOPBACK,UP>\n"),
                   Mock(stdout=b"List of devices attached\nemulator-5554\tdevice\nphone\tdevice\n")]
        with patch.dict(fixture.os.environ, {}, clear=True), \
                patch.object(fixture.shutil, "which", return_value="/tools/adb"), \
                patch.object(fixture.subprocess, "run", side_effect=outputs) as run, \
                patch.object(fixture, "verified_device") as verified:
            with self.assertRaises(ValueError):
                fixture.preflight("emulator-5554", Path("candidate.apk"), Path("fixture.apk"))
            self.assertEqual([call.args[0][0] for call in run.call_args_list], ["ip", "adb"])
            verified.assert_not_called()

    def test_preflight_does_not_proceed_after_fixture_digest_mismatch(self):
        device = Mock()
        device.shell.side_effect = ["0", "package:/data/app/fixture/base.apk"]
        device.run.return_value = b"installed"
        with patch.object(fixture, "local_preflight"), \
                patch.object(fixture.subprocess, "run", return_value=Mock(
                stdout=b"List of devices attached\nemulator-5554\tdevice")), \
                patch.object(fixture, "verified_device", return_value=device), \
                patch.object(Path, "read_bytes", return_value=b"different"):
            with self.assertRaises(ValueError):
                fixture.preflight("emulator-5554", Path("candidate.apk"), Path("fixture.apk"))
        self.assertEqual(device.shell.call_count, 2)

    def test_warm_return_requires_the_same_single_positive_pid(self):
        device = Mock()
        journey = fixture.DesktopJourney(device)
        journey.key = Mock()
        journey.poll_foreground = Mock()
        with patch.object(fixture, "check_home"):
            device.shell.return_value = "134"
            self.assertEqual(journey.return_home(warm_pid="134"), "134")
            with self.assertRaises(fixture.FixtureAssertion):
                journey.return_home(warm_pid="133")
            for value in ("", "0", "133 134", "unexpected"):
                device.shell.return_value = value
                with self.assertRaises(fixture.FixtureBoundaryError):
                    journey.return_home(warm_pid="134")

    def test_old_or_duplicate_title_cannot_satisfy_rename_observation(self):
        root = Element("hierarchy")
        for title in (fixture.CREATED, fixture.RENAMED):
            SubElement(root, "node", attrib={"package": fixture.PACKAGE,
                "content-desc": "Folder: " + title})
        with self.assertRaises(fixture.FixtureAssertion):
            fixture.check_folder_titles(root, absent=(fixture.CREATED, fixture.RENAMED))
        with self.assertRaises(fixture.FixtureAssertion):
            fixture.check_folder_titles(root, present=fixture.RENAMED, absent=(fixture.CREATED,))
        root.remove(root[0])
        self.assertIs(fixture.check_folder_titles(root, present=fixture.RENAMED,
                                                   absent=(fixture.CREATED,)), root[0])
        SubElement(root, "node", attrib=root[0].attrib)
        with self.assertRaises(fixture.FixtureBoundaryError):
            fixture.check_folder_titles(root, present=fixture.RENAMED, absent=(fixture.CREATED,))

    def test_classic_rail_requires_short_overlay_and_owned_letter(self):
        root = Element("hierarchy")

        def node(parent, key, box, **attributes):
            return SubElement(parent, "node", attrib={"package": fixture.PACKAGE,
                "resource-id": fixture.PACKAGE + ":id/" + key, "bounds": box, **attributes})

        drawer = node(root, "apps_view", "[0,0][1080,1872]")
        node(drawer, "search_container_all_apps", "[0,64][1080,180]")
        listing = node(drawer, "apps_list_view", "[0,180][1080,1872]")
        rail = node(drawer, "drawer_section_rail", "[1018,895][1080,1115]")
        letter = node(rail, "", "[1018,895][1080,935]", text="A", enabled="true",
                      clickable="true", **{"content-desc": "Jump to A"})
        self.assertIs(fixture.classic_rail_letter(root), letter)
        for target, attribute, bad in (
                (listing, "bounds", "[0,180][996,1872]"),
                (rail, "bounds", "[996,180][1080,1872]"),
                (rail, "bounds", "[1000,250][1080,390]"),
                (letter, "bounds", "[1000,895][1080,935]"),
                (letter, "package", "foreign"),
                (letter, "enabled", "false"),
                (letter, "content-desc", "Jump to B")):
            original = target.get(attribute)
            target.set(attribute, bad)
            self.assertIsNone(fixture.classic_rail_letter(root))
            target.set(attribute, original)
        rail.remove(letter)
        drawer.append(letter)
        self.assertIsNone(fixture.classic_rail_letter(root))

    def test_classic_slot_is_unique_and_owned_by_settled_workspace_not_dock(self):
        root = Element("hierarchy")
        space = SubElement(root, "node", attrib={"package": fixture.PACKAGE,
            "resource-id": fixture.PACKAGE + ":id/workspace", "enabled": "true",
            "bounds": "[0,80][1080,1760]"})
        attrs = {"package": fixture.PACKAGE, "text": fixture.ALPHA, "enabled": "true",
                 "clickable": "true", "bounds": "[50,90][160,250]"}
        slot = SubElement(space, "node", attrib=attrs)
        SubElement(root, "node", attrib=attrs)  # Same label outside Workspace cannot qualify.
        self.assertEqual(fixture.classic_workspace_slot(root, fixture.ALPHA), (50, 90, 160, 250))
        slot.set("bounds", "[0,90][1,250]")
        self.assertIsNone(fixture.classic_workspace_slot(root, fixture.ALPHA))
        slot.set("bounds", attrs["bounds"])
        SubElement(space, "node", attrib=attrs)
        with self.assertRaises(fixture.FixtureBoundaryError):
            fixture.classic_workspace_slot(root, fixture.ALPHA)
        space.clear()
        self.assertIsNone(fixture.classic_workspace_slot(root, fixture.ALPHA))

    def test_classic_remaining_requires_one_consistent_en_us_count(self):
        root = Element("hierarchy")
        count = SubElement(root, "node", attrib={"package": fixture.PACKAGE, "text": "1 space left"})
        self.assertEqual(fixture.classic_remaining(root), 1)
        count.set("text", "0 spaces left")
        self.assertEqual(fixture.classic_remaining(root), 0)
        for bad in ("0 space left", "1 spaces left", "01 space left", "-1 spaces left"):
            count.set("text", bad)
            self.assertIsNone(fixture.classic_remaining(root))
        count.set("text", "2 spaces left")
        SubElement(root, "node", attrib=count.attrib)
        with self.assertRaises(fixture.FixtureBoundaryError):
            fixture.classic_remaining(root)

    def test_classic_refusal_selectors_match_only_exact_owned_native_actions(self):
        root = Element("hierarchy")

        def node(key, widget, x, name="", caption=""):
            return SubElement(root, "node", attrib={"package": fixture.PACKAGE,
                "resource-id": fixture.PACKAGE + ":id/" + key, "class": "android.widget." + widget,
                "bounds": f"[{x},80][{x+80},160]", "enabled": "true", "clickable": "true",
                "content-desc": name, "text": caption})

        title = node("first_run_welcome_title", "FrameLayout", 20)
        next_button = node("first_run_welcome_next", "FrameLayout", 120)
        self.assertIs(fixture.classic_welcome_next(root), next_button)
        exit_button = node("first_run_offline_exit", "Button", 220, caption="Use Home without agreeing")
        self.assertIsNone(fixture.classic_welcome_next(root))
        self.assertIs(fixture.classic_refusal_exit(root), exit_button)
        exit_button.set("text", "Skip")
        self.assertIsNone(fixture.classic_refusal_exit(root))
        for child in (title, next_button, exit_button):
            root.remove(child)

        reader = node("guide_terms_browser", "WebView", 20)
        reader.set("class", "android.webkit.WebView")
        disagree = node("guide_disagree", "Button", 120, name="Disagree")
        agree = node("guide_agree", "Button", 220, name="Agree")
        self.assertIs(fixture.classic_disagree(root), disagree)
        for target, attr, bad in ((reader, "class", "android.widget.TextView"),
                                  (disagree, "content-desc", "Agree"),
                                  (agree, "bounds", disagree.get("bounds")),
                                  (agree, "package", "foreign"),
                                  (disagree, "clickable", "false")):
            original = target.get(attr)
            target.set(attr, bad)
            self.assertIsNone(fixture.classic_disagree(root))
            target.set(attr, original)
        SubElement(root, "node", attrib=disagree.attrib)
        with self.assertRaises(fixture.FixtureBoundaryError):
            fixture.classic_disagree(root)

    def test_classic_refusal_replay_never_accepts_or_requests_home(self):
        device = Mock()
        journey = fixture.DesktopJourney(device)
        next_button, disagree, exit_button, workspace = object(), object(), object(), object()
        journey.wait_for = Mock(side_effect=[next_button, disagree, next_button, disagree, exit_button, workspace])
        journey.require_foreground = Mock()
        journey.poll_foreground = Mock()
        journey.tap = Mock()
        journey.key = Mock()
        fallback = "com.android.launcher3/com.android.launcher3.Launcher"
        with patch.object(fixture, "resolved_home", return_value=fallback):
            self.assertEqual(journey.enter_classic_offline(), fallback)
        device.act.assert_called_once_with(fixture.PACKAGE, ["icon"])
        self.assertEqual([args[0] for args, _ in journey.tap.call_args_list],
                         [next_button, next_button, disagree, exit_button])
        journey.key.assert_called_once_with("KEYCODE_BACK")
        journey.require_foreground.assert_called_once_with(fallback)
        journey.poll_foreground.assert_called_once_with(fixture.HOME)
        device.reset_mock()
        with patch.object(fixture, "resolved_home", return_value=fixture.HOME):
            with self.assertRaises(ValueError):
                journey.enter_classic_offline()
        device.act.assert_not_called()

    def test_ordinary_preflight_stays_strict_where_classic_makes_no_home_key_request(self):
        device = Mock()
        device.shell.side_effect = ["0", "package:/data/app/fixture/base.apk",
                                    "0", "package:/data/app/fixture/base.apk"]
        device.run.return_value = b"fixture"
        with patch.object(fixture, "local_preflight"), patch.object(fixture.subprocess, "run",
                return_value=Mock(stdout=b"List of devices attached\nemulator-5554\tdevice")), \
                patch.object(fixture, "verified_device", return_value=device), \
                patch.object(Path, "read_bytes", return_value=b"fixture"), \
                patch.object(fixture, "check_home") as check_home, \
                patch.object(fixture, "foreground", return_value=fixture.HOME) as foreground:
            fixture.preflight("emulator-5554", Path("app.apk"), Path("fixture.apk"))
            check_home.assert_called_once_with(device)
            foreground.assert_called_once_with(device)
            check_home.reset_mock()
            foreground.reset_mock()
            fixture.preflight("emulator-5554", Path("app.apk"), Path("fixture.apk"),
                              allow_visible_classic=True)
            check_home.assert_not_called()
            foreground.assert_not_called()

    def test_classic_opt_in_cannot_replace_the_existing_route(self):
        args = ["tool", "--serial", "emulator-5554", "--apk", "app.apk",
                "--fixture-apk", "fixture.apk"]
        for flag, expected in (([], "replay"), (["--classic-placement"], "replay_classic")):
            with patch.object(sys, "argv", args + flag), patch.object(fixture, "preflight"), \
                    patch.object(fixture, "DesktopJourney") as desktop, \
                    contextlib.redirect_stdout(StringIO()):
                self.assertEqual(fixture.main(), 0)
                getattr(desktop.return_value, expected).assert_called_once_with()
                getattr(desktop.return_value, "replay_classic" if not flag else "replay").assert_not_called()

    def test_unsafe_observation_never_passes_or_prints_raw_output(self):
        arguments = ["tool", "--serial", "emulator-5554", "--apk", "app.apk",
                     "--fixture-apk", "fixture.apk"]
        for error in (fixture.FixtureBoundaryError("private fixture evidence"),
                      subprocess.CalledProcessError(1, "private fixture evidence")):
            stderr, stdout = StringIO(), StringIO()
            with patch.object(sys, "argv", arguments), \
                    patch.object(fixture, "preflight", side_effect=error), \
                    contextlib.redirect_stderr(stderr), contextlib.redirect_stdout(stdout):
                self.assertEqual(fixture.main(), 2)
            self.assertEqual(stderr.getvalue(), "BLOCKED candidate desktop fixture at isolate-and-verify\n")
            self.assertEqual(stdout.getvalue(), "")


if __name__ == "__main__":
    unittest.main()
