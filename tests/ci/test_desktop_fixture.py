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

    def test_system_back_requires_a_visible_workspace_without_the_drawer(self):
        root = Element("hierarchy")
        self.assertIsNone(fixture.DesktopJourney.drawer_returned_home(root))
        workspace = SubElement(root, "node", attrib={
            "package": fixture.PACKAGE, "resource-id": fixture.PACKAGE + ":id/workspace",
            "enabled": "true", "bounds": "[1,20][100,200]"})
        self.assertIs(fixture.DesktopJourney.drawer_returned_home(root), workspace)
        header = SubElement(root, "node", attrib={
            "package": fixture.PACKAGE, "resource-id": fixture.PACKAGE + ":id/search_container_all_apps"})
        self.assertIsNone(fixture.DesktopJourney.drawer_returned_home(root))
        root.remove(header)
        workspace.set("enabled", "false")
        self.assertIsNone(fixture.DesktopJourney.drawer_returned_home(root))

    def test_back_handoff_must_find_the_exact_enabled_checked_fixture_leaf(self):
        root = Element("hierarchy")
        app = SubElement(root, "node", attrib={
            "package": fixture.PACKAGE, "text": fixture.ALPHA, "clickable": "true",
            "enabled": "true", "checkable": "true", "checked": "false",
            "bounds": "[1,20][100,200]"})
        leaf = fixture.DesktopJourney.selection_leaf
        self.assertIsNone(leaf(root, fixture.ALPHA, "true"))
        app.set("checked", "true")
        self.assertIs(leaf(root, fixture.ALPHA, "true"), app)
        self.assertIsNone(leaf(root, fixture.BETA, "true"))
        app.set("package", fixture.DEVICE_FIXTURE)
        self.assertIsNone(leaf(root, fixture.ALPHA, "true"))
        app.set("package", fixture.PACKAGE)
        app.set("enabled", "false")
        self.assertIsNone(leaf(root, fixture.ALPHA, "true"))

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
