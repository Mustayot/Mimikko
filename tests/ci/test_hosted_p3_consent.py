"""Host controls only. A visible Settings owner and radio are mandatory, not simulated evidence."""

from contextlib import redirect_stderr, redirect_stdout
from io import StringIO
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import Mock, patch
from xml.etree.ElementTree import Element, SubElement

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools" / "verification"))
import hosted_p3_consent as p3


def tree(header, row_title, *, radio=False):
    root = Element("hierarchy", rotation="0")
    view = SubElement(root, "node", {"package": p3.SETTINGS})
    SubElement(view, "node", {"package": p3.SETTINGS, "class": "android.widget.TextView",
                              "text": header, "resource-id": "com.android.settings:id/action_bar_title"})
    row = SubElement(view, "node", {"package": p3.SETTINGS, "class": "android.widget.LinearLayout",
                                    "bounds": "[50,120][1020,320]", "enabled": "true",
                                    "clickable": "true"})
    SubElement(row, "node", {"package": p3.SETTINGS, "class": "android.widget.TextView",
                             "resource-id": "android:id/title", "text": row_title,
                             "bounds": "[150,150][700,230]"})
    if radio:
        SubElement(row, "node", {"package": p3.SETTINGS, "class": "android.widget.RadioButton",
                                 "resource-id": "android:id/checkbox", "checked": "false",
                                 "enabled": "true", "checkable": "true"})
    return root, row


class HostedConsentTest(unittest.TestCase):
    def test_exact_settings_node_and_radio_resolve_to_the_visible_title(self):
        a, _ = tree("Default apps", "Home app")
        self.assertEqual(p3.settings_row(a, "Default apps", "Home app"), (425, 190))
        b, _ = tree("Home app", p3.CANDIDATE_LABEL, radio=True)
        self.assertEqual(p3.settings_row(b, "Home app", p3.CANDIDATE_LABEL, consent=True), (425, 190))
        self.assertIsNone(p3.settings_row(b, "Default apps", "Home app"))

    def test_foreign_stale_already_checked_or_ambiguous_radio_is_not_actionable(self):
        for target, key, value in (
            (0, "bounds", "[1,1][20,20]"), (1, "checked", "true"),
            (1, "package", "other.app"), (1, "class", "android.widget.CheckBox"),
        ):
            root, row = tree("Home app", p3.CANDIDATE_LABEL, radio=True)
            row[target].set(key, value)
            with self.assertRaises(ValueError):
                p3.settings_row(root, "Home app", p3.CANDIDATE_LABEL, consent=True)
        root, row = tree("Home app", p3.CANDIDATE_LABEL, radio=True)
        SubElement(row, "node", dict(row[0].attrib))
        with self.assertRaises(ValueError):
            p3.settings_row(root, "Home app", p3.CANDIDATE_LABEL, consent=True)

    def test_wrong_settings_owner_prevents_any_dump(self):
        device = Mock()
        with patch.object(p3, "foreground", return_value=p3.HOME):
            with self.assertRaises(p3.FixtureBoundaryError):
                p3.settings_tree(device, {p3.DASHBOARD})
        device.dump.assert_not_called()
        device.run.assert_not_called()

    def test_two_visible_taps_then_platform_resolver_and_ordinary_home_key(self):
        device = Mock()
        dashboard = tree("Default apps", "Home app")[0]
        picker = tree("Home app", p3.CANDIDATE_LABEL, radio=True)[0]
        chooser = p3.SETTINGS + "/" + p3.SETTINGS + ".SubSettings"
        with patch.object(p3, "DesktopJourney") as desktop, \
                patch.object(p3, "settings_tree", side_effect=[(dashboard, p3.DASHBOARD), (picker, chooser)]), \
                patch.object(p3, "exact_settings_activity", side_effect=[p3.DASHBOARD, chooser]), \
                patch.object(p3, "foreground", return_value=chooser), \
                patch.object(p3, "command_component", side_effect=[p3.STOCK, p3.STOCK, p3.HOME]), \
                patch.object(p3, "check_home") as check:
            p3.HostedConsent(device, p3.STOCK).native_home()
        desktop.return_value.require_foreground.assert_called_once_with(p3.HOME)
        desktop.return_value.poll_foreground.assert_called_once_with(p3.HOME)
        check.assert_called_once_with(device)
        self.assertEqual([c.args for c in device.shell.call_args_list], [
            ("am", "start", "-W", "--user", "0", "-a", p3.SETTINGS_ACTION),
            ("input", "tap", "425", "190"), ("input", "tap", "425", "190"),
            ("input", "keyevent", "KEYCODE_HOME")])

    def test_existing_default_or_new_owner_stops_before_acting(self):
        for preferred, activity in ((p3.HOME, p3.DASHBOARD), (p3.STOCK, p3.HOME)):
            device = Mock()
            dashboard, _ = tree("Default apps", "Home app")
            with patch.object(p3, "settings_tree", return_value=(dashboard, p3.DASHBOARD)), \
                    patch.object(p3, "command_component", return_value=preferred), \
                    patch.object(p3, "exact_settings_activity", return_value=activity):
                with self.assertRaises(ValueError):
                    p3.HostedConsent(device, p3.STOCK).choose_row({p3.DASHBOARD}, "Default apps", "Home app")
            device.shell.assert_not_called()

    def test_absent_post_tap_resolution_does_not_send_home_key_or_retry_consent(self):
        device = Mock()
        flow = p3.HostedConsent(device, p3.STOCK)
        with patch.object(flow, "choose_row") as choose, patch.object(p3, "DesktopJourney"), \
                patch.object(p3, "foreground", return_value=p3.DASHBOARD), \
                patch.object(p3, "command_component", return_value=p3.STOCK):
            with self.assertRaises(p3.FixtureBoundaryError):
                flow.native_home()
        self.assertEqual(choose.call_count, 2)
        self.assertEqual([c.args for c in device.shell.call_args_list],
                         [("am", "start", "-W", "--user", "0", "-a", p3.SETTINGS_ACTION)])

    def test_wrong_or_extra_adb_devices_stop_before_candidate_or_system_reads(self):
        only = Mock(stdout=b"List of devices attached\nemulator-5554\tdevice\nphysical\tdevice\n")
        with patch.object(p3, "local_preflight"), patch.object(p3.subprocess, "run", return_value=only), \
                patch.object(p3, "verified_device") as verify:
            with self.assertRaises(ValueError):
                p3.checked_guest("emulator-5554", Path("app.apk"), Path("fixture.apk"))
        verify.assert_not_called()

    def test_qualified_device_name_checked_before_any_shell_actions(self):
        only = Mock(stdout=b"List of devices attached\nemulator-5554\tdevice\n")
        device = Mock()
        device.run.return_value = b"some-personal-image\nOK\n"
        with patch.object(p3, "local_preflight"), patch.object(p3.subprocess, "run", return_value=only), \
                patch.object(p3, "verified_device", return_value=device):
            with self.assertRaises(ValueError):
                p3.checked_guest("emulator-5554", Path("app.apk"), Path("fixture.apk"))
        device.run.assert_called_once_with("emu", "avd", "name")
        device.shell.assert_not_called()

    def test_home_catalog_is_exactly_candidate_and_stock(self):
        device = Mock()
        device.shell.return_value = "org.mimikko.launcher/com.android.launcher3.Launcher\ncom.android.launcher3/.Launcher"
        clean = device.shell.return_value
        p3.home_catalog(device)
        fallback = "\ncom.android.settings/.FallbackHome"
        crypt = "\ncom.android.settings/.CryptKeeper"
        for system_entries in (fallback, crypt, fallback+crypt):
            device.shell.return_value = clean + system_entries
            p3.home_catalog(device)
        for extra in ("other/.Lookalike", "com.android.settings/.Lookalike",
                      "com.android.launcher3/.Launcher", "com.android.settings/.FallbackHome"):
            device.shell.return_value = clean + fallback + "\n" + extra
            with self.assertRaises(ValueError):
                p3.home_catalog(device)


SHELL = r'''
set -eu
name="$LANE"; ANDROID_SERIAL=emulator-5554
source "$CASES"
guest_offline() { echo offline; return "$OFFLINE"; }
adb() {
    test "$*" = "install tests/device/build/outputs/apk/debug/deviceFixture-debug.apk"
    echo install >&2
    return "$INSTALL"
}
python3() {
    case "$2" in
        tools/verification/hosted_p3_consent.py) echo consent; return "$CONSENT" ;;
        tools/verification/desktop_fixture.py) [[ "${*: -1}" == --verify-only ]]
            echo verify; return "$VERIFY" ;;
        tools/verification/folder_boundary.py) echo p3; return "$P3" ;;
        *) return 92 ;;
    esac
}
run_candidate_fixture desktop-folder-boundary candidate.apk
'''


class HostedDispatchTest(unittest.TestCase):
    def run_lane(self, **settings):
        with TemporaryDirectory() as td:
            apk = Path(td) / "tests/device/build/outputs/apk/debug/deviceFixture-debug.apk"
            apk.parent.mkdir(parents=True)
            if settings.pop("ARTIFACT", True):
                apk.touch()
            env = dict(os.environ, CASES=str(ROOT / "tests/parity/candidate_fixture_cases.sh"),
                       LANE="companion-fixture", OFFLINE="0", INSTALL="0", CONSENT="0", VERIFY="0", P3="0")
            env.update({k: str(v) for k, v in settings.items()})
            r = subprocess.run(["bash", "-c", SHELL], cwd=td, env=env,
                               capture_output=True, text=True, timeout=5)
        return r.returncode, r.stdout.splitlines(), r.stderr.splitlines()

    def test_explicit_p3_orders_native_consent_preflight_and_replay(self):
        self.assertEqual(self.run_lane(), (0, ["offline", "consent", "verify", "p3"], ["install"]))

    def test_isolation_foreground_and_verify_failures_stop_downstream(self):
        self.assertEqual(self.run_lane(OFFLINE=1)[0:2], (2, ["offline"]))
        self.assertEqual(self.run_lane(LANE="official")[0:2], (2, []))
        self.assertEqual(self.run_lane(ARTIFACT=False)[0:2], (2, ["offline"]))
        self.assertEqual(self.run_lane(INSTALL=1), (2, ["offline"], ["install"]))
        self.assertEqual(self.run_lane(CONSENT=2), (2, ["offline", "consent"], ["install"]))
        self.assertEqual(self.run_lane(VERIFY=2), (2, ["offline", "consent", "verify"], ["install"]))
        self.assertEqual(self.run_lane(P3=1), (1, ["offline", "consent", "verify", "p3"], ["install"]))


class NativeRadioRefusalEvidenceTest(unittest.TestCase):
    def fixture_refusal(self, expected, reply, *, preferred=None):
        device = Mock()
        dashboard = (tree("Default apps", "Home app")[0], p3.DASHBOARD)
        picker = p3.SETTINGS + "/" + p3.SETTINGS + ".SubSettings"
        observations = [dashboard] + ([reply] if isinstance(reply, Exception) else
                                     [(reply, picker)] * 5)
        error = StringIO()
        output = StringIO()
        with patch.object(p3, "checked_guest", return_value=(device, p3.STOCK)), \
                patch.object(p3.HostedConsent, "qualify_offline_home"), \
                patch.object(p3, "DesktopJourney"), \
                patch.object(p3, "settings_tree", side_effect=observations), \
                patch.object(p3, "exact_settings_activity", side_effect=[p3.DASHBOARD, picker]), \
                patch.object(p3, "command_component", side_effect=[p3.STOCK, preferred or p3.STOCK]), \
                patch.object(sys, "argv", ["hosted_p3_consent", "--serial", "emulator-5554",
                     "--apk", "candidate.apk", "--fixture-apk", "fixture.apk"]), \
                redirect_stderr(error), redirect_stdout(output):
            self.assertEqual(p3.main(), 2)
        self.assertEqual(output.getvalue(), "")
        self.assertEqual(error.getvalue(),
                         "BLOCKED hosted P3 setup at native-home-radio (" + expected + ")\n")
        self.assertEqual([c.args for c in device.shell.call_args_list], [
            ("am", "start", "-W", "--user", "0", "-a", p3.SETTINGS_ACTION),
            ("input", "tap", "425", "190")])

    def test_owned_missing_header_and_missing_exact_candidate_are_distinct_no_taps(self):
        self.fixture_refusal("picker-title-missing", tree("Other", p3.CANDIDATE_LABEL, radio=True)[0])
        self.fixture_refusal("candidate-label-missing", tree("Home app", "Private-like label", radio=True)[0])
        root, row = tree("Home app", p3.CANDIDATE_LABEL, radio=True)
        row[0].set("resource-id", "android:id/summary")
        self.fixture_refusal("candidate-label-shape", root)

    def test_visible_candidate_without_unique_unchecked_radio_is_refused(self):
        self.fixture_refusal("radio-node-missing", tree("Home app", p3.CANDIDATE_LABEL)[0])
        root, row = tree("Home app", p3.CANDIDATE_LABEL, radio=True)
        row[1].set("checked", "true")
        self.fixture_refusal("radio-not-unchecked", root)
        row[1].set("checked", "false")
        row[1].set("enabled", "false")
        self.fixture_refusal("radio-not-actionable", root)

    def test_changed_native_holder_is_not_reported_as_bad_selector(self):
        root, _ = tree("Home app", p3.CANDIDATE_LABEL, radio=True)
        self.fixture_refusal("home-resolution-changed", root, preferred=p3.HOME)

    def test_owner_and_transport_are_redacted_and_do_not_reach_input(self):
        self.fixture_refusal("picker-foreground", p3.FixtureBoundaryError("Unexpected Settings activity"))
        self.fixture_refusal("adb-operation", subprocess.CalledProcessError(
            1, ["secret-device-id"], output=b"raw hierarchy and name"))
        self.fixture_refusal("unclassified", ValueError("private path, identifier, and screen text"))
        self.fixture_refusal("picker-no-root", p3.FixtureEvidenceError(p3.Evidence.NULL_ROOT, "raw screen"))
        self.fixture_refusal("picker-not-idle", p3.FixtureEvidenceError(p3.Evidence.IDLE_TIMEOUT))



if __name__ == "__main__":
    unittest.main()
