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
        with self.assertRaises(fixture.FixtureBoundaryError):
            fixture.leaf_order(root)
        self.assertIsNone(fixture.leaf_order(Element("hierarchy")))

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

    def test_preflight_rejects_physical_or_multiple_devices_without_app_probe(self):
        for serial, rows in (("physical", b"physical\tdevice\n"),
                             ("emulator-5554", b"emulator-5554\tdevice\nphone\tdevice\n")):
            output = b"List of devices attached\n" + rows
            with patch.object(fixture.subprocess, "run", return_value=Mock(stdout=output)), \
                    patch.object(fixture, "verified_device") as verified:
                with self.assertRaises(ValueError):
                    fixture.preflight(serial, Path("candidate.apk"), Path("fixture.apk"))
                verified.assert_not_called()

    def test_preflight_does_not_proceed_after_fixture_digest_mismatch(self):
        device = Mock()
        device.shell.side_effect = ["0", "package:/data/app/fixture/base.apk"]
        device.run.return_value = b"installed"
        with patch.object(fixture.subprocess, "run", return_value=Mock(
                stdout=b"List of devices attached\nemulator-5554\tdevice")), \
                patch.object(fixture, "verified_device", return_value=device), \
                patch.object(Path, "read_bytes", return_value=b"different"):
            with self.assertRaises(ValueError):
                fixture.preflight("emulator-5554", Path("candidate.apk"), Path("fixture.apk"))
        self.assertEqual(device.shell.call_count, 2)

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
