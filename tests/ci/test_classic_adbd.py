"""Exercise the actual offline replay shell flow using synthetic executables only."""

import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
OFFLINE = ROOT / "tests/parity/offline.sh"

FAKE_ADB = r"""#!/usr/bin/env bash
set -euo pipefail
uid=2000 root=0 unroot=0 offline=0 installed=0
if [[ -f "$ADBD_STATE" ]]; then
    read -r uid root unroot offline installed < "$ADBD_STATE"
elif [[ "$ADBD_MODE" == already_root ]]; then
    uid=0
fi
serial=$ANDROID_SERIAL
if [[ "$1" == -s ]]; then
    serial=$2
    shift 2
fi
[[ "$serial" == emulator-5554 ]]
finish() {
    local out=${1-} status=${2-0}
    printf '%s %s %s %s %s\n' "$uid" "$root" "$unroot" "$offline" "$installed" > "$ADBD_STATE"
    if [[ -n "$out" ]]; then
        if (( status )); then printf '%s\n' "$out" >&2; else printf '%s\n' "$out"; fi
    fi
    exit "$status"
}
case "$*" in
    get-state)
        if (( offline > 0 )); then
            offline=$((offline - 1))
            finish 'error: device offline' 1
        fi
        finish device ;;
    get-serialno)
        if [[ "$ADBD_MODE" == wrong_serial ]]; then finish emulator-5556; fi
        finish "$serial" ;;
    "shell id -u") finish "$uid" ;;
    root)
        root=$((root + 1))
        if [[ "$ADBD_MODE" == hard_failure ]]; then finish 'adb: private operator marker' 1; fi
        if [[ "$ADBD_MODE" == always_closed ||
              ( "$ADBD_MODE" == closed_root && "$root" == 1 ) ||
              ( "$ADBD_MODE" == closed_twice_after_change && "$root" == 1 ) ]]; then
            offline=1
            finish 'adb: unable to connect for root: closed' 1
        fi
        uid=0
        if [[ "$ADBD_MODE" == wrong_root_uid ]]; then uid=1001; fi
        if [[ "$ADBD_MODE" == closed_twice_after_change ]]; then
            offline=1
            finish 'adb: unable to connect for root: closed' 1
        fi
        finish ;;
    unroot)
        unroot=$((unroot + 1))
        if [[ "$ADBD_MODE" == offline_unroot && "$unroot" == 1 ]]; then
            offline=1
            finish 'adb: device offline' 1
        fi
        if [[ "$ADBD_MODE" != wrong_shell_uid ]]; then uid=2000; fi
        if [[ "$ADBD_MODE" == closed_unroot_after_change ]]; then
            offline=1
            finish 'adb: unable to connect for unroot: closed' 1
        fi
        finish ;;
    "shell getprop sys.boot_completed") finish 1 ;;
    "shell ip -4 route show table all"|"shell ip -4 route show table all exact 0.0.0.0/0"|\
    "shell ip -6 route show table all"|"shell ip -6 route show table all exact ::/0")
        if [[ "$ADBD_MODE:$3" == route_before4:-4 ]]; then
            finish 'synthetic route detail' 1
        fi
        sentinel='unreachable default dev lo proto kernel metric 4294967295 error -101'
        case "$ADBD_MODE:$3" in
            route_sentinel6:-6) finish "$sentinel" ;;
            route_sentinel_multiple6:-6) printf '%s\n' "$sentinel" "$sentinel"; finish "$sentinel" ;;
            route_sentinel_crlf6:-6) printf '%s\r\n%s\r\n' "$sentinel" "$sentinel"; finish ;;
            route_sentinel_mixed_middle6:-6) printf '%s\n' "$sentinel" 'default dev eth0'; finish "$sentinel" ;;
            route_sentinel_partial6:-6) printf '%s\n%s' "$sentinel" "$sentinel"; finish ;;
            route_sentinel_nul_second6:-6) printf '%s\n%s\000\n' "$sentinel" "$sentinel"; finish ;;
            route_sentinel_table6:-6) finish 'unreachable default dev lo table unspec proto kernel metric 4294967295 error -101 pref medium' ;;
            route_sentinel_mixed6:-6) printf '%s\n' "$sentinel"; finish 'default dev eth0' ;;
            route_sentinel_warning6:-6) printf '%s\n' 'route warning' >&2; finish "$sentinel" ;;
            route_sentinel_wrong6:-6) finish 'unreachable default dev lo proto static metric 4294967295 error -101' ;;
            route_sentinel4:-4) finish "$sentinel" ;;
            route_sentinel_extra6:-6) printf '%s\n\n' "$sentinel"; finish ;;
            route_sentinel_no_newline6:-6) printf '%s' "$sentinel"; finish ;;
            route_sentinel_nul6:-6) printf '%s\000\n' "$sentinel"; finish ;;
        esac
        if (( unroot )); then
            case "$ADBD_MODE:$3" in
                route4:-4|route6:-6) finish "default dev eth0" ;;
                route_nonforwarding6:-6) finish "unreachable default dev lo table unspec" ;;
                route_error4:-4|route_error6:-6) finish "route query failed" 1 ;;
                route_output4:-4|route_output6:-6) finish "route format unknown" ;;
                route_warning6:-6) printf '%s\n' 'route warning' >&2 ;;
                route_blank4:-4) printf '\n' ;;
            esac
        fi
        finish ;;
    "shell settings get global airplane_mode_on")
        if [[ "$ADBD_MODE" == airplane_read ]]; then finish 'synthetic setting detail' 1; fi
        if (( unroot )) && [[ "$ADBD_MODE" == airplane_after ||
                             "$ADBD_MODE" == airplane_bad_and_wifi_read ]]; then finish 0; fi
        finish 1 ;;
    "shell settings get global mobile_data"|"shell settings get global wifi_on")
        if (( unroot )); then
            case "$ADBD_MODE:$5" in
                mobile_read:mobile_data|wifi_read:wifi_on|airplane_bad_and_wifi_read:wifi_on)
                    finish 'synthetic setting detail' 1 ;;
            esac
        fi
        if (( unroot )) && [[ "$ADBD_MODE" == "$5" ]]; then finish 1; fi
        if (( ! unroot )) && [[ "$ADBD_MODE" == mobile_before && "$5" == mobile_data ]]; then finish 1; fi
        finish 0 ;;
    "shell am get-config") finish en-rUS ;;
    install\ *) installed=$((installed + 1)); finish ;;
    start-server|kill-server|wait-for-device|"emu gsm data off"|\
    shell\ settings\ *|shell\ wm\ *|shell\ svc\ *|shell\ am\ *|shell\ input\ *|shell\ for\ nic\ *)
        finish ;;
    *) finish 'unmodeled synthetic adb command' 2 ;;
esac
"""


@unittest.skipUnless(sys.platform.startswith("linux"), "Classic replay is a Linux runner script")
class ClassicAdbdTests(unittest.TestCase):
    def exercise(self, mode):
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            bin_dir = work / "bin"
            bin_dir.mkdir()
            tools = work / "emulator"
            tools.mkdir()

            def executable(path, content):
                path.write_text(content, encoding="utf-8")
                path.chmod(0o755)

            executable(bin_dir / "adb", FAKE_ADB)
            executable(bin_dir / "ip", "#!/bin/sh\nprintf '1: lo\\n'\n")
            executable(bin_dir / "sleep", "#!/bin/sh\nif [ \"$1\" = 1 ]; then /bin/sleep 0.02; fi\n")
            executable(bin_dir / "wc", "#!/bin/sh\n"
                       'case "$ADBD_MODE:$1" in\n'
                       '  count_error:-c) exit 2 ;;\n'
                       '  count_ambiguous:-c) printf "unknown\\n"; exit 0 ;;\n'
                       'esac\nexec /usr/bin/wc "$@"\n')
            executable(bin_dir / "python3", "#!/bin/sh\n"
                       'test "$3" = capture && test "$4" = candidate\n')
            executable(tools / "emulator", "#!/bin/sh\nexec /bin/sleep 30\n")
            state = work / "state.json"
            env = {
                **os.environ,
                "PATH": f"{bin_dir}{os.pathsep}{os.environ['PATH']}",
                "ANDROID_HOME": str(work),
                "ADBD_STATE": str(state),
                "ADBD_MODE": mode,
            }
            seen = subprocess.run(
                ["bash", str(OFFLINE), str(work), "candidate", str(work / "synthetic.apk")],
                env=env,
                cwd=ROOT,
                text=True,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                timeout=30,
            )
            return seen, dict(zip(("uid", "root", "unroot", "offline", "installed"),
                                  map(int, state.read_text().split())))

    def assert_capture(self, mode, roots=1, unroots=1):
        run, state = self.exercise(mode)
        self.assertEqual(run.returncode, 0, run.stdout)
        self.assertEqual((state["root"], state["unroot"], state["installed"]), (roots, unroots, 1))
        self.assertEqual(state["uid"], 2000)

    def test_normal_transition(self):
        self.assert_capture("normal")

    def test_already_root_uses_the_verified_uid_without_reissuing(self):
        self.assert_capture("already_root", roots=0)

    def test_closed_root_reconnects_same_device_and_reissues_once(self):
        self.assert_capture("closed_root", roots=2)

    def test_second_closed_is_safe_only_if_requested_uid_is_reached(self):
        self.assert_capture("closed_twice_after_change", roots=2)

    def test_closed_after_unroot_does_not_reissue_when_uid_already_matches(self):
        self.assert_capture("closed_unroot_after_change")

    def test_offline_unroot_reconnects_and_reissues_once(self):
        self.assert_capture("offline_unroot", unroots=2)

    def test_permanent_or_nondiagnostic_transition_does_not_install(self):
        for mode, attempts in (("always_closed", 2), ("hard_failure", 1)):
            with self.subTest(mode=mode):
                run, state = self.exercise(mode)
                self.assertNotEqual(run.returncode, 0)
                self.assertEqual((state["root"], state["unroot"], state["installed"]), (attempts, 0, 0))
                self.assertNotIn("private operator marker", run.stdout)

    def test_wrong_uid_and_wrong_transport_do_not_install(self):
        for mode in ("wrong_root_uid", "wrong_shell_uid", "wrong_serial"):
            with self.subTest(mode=mode):
                run, state = self.exercise(mode)
                self.assertNotEqual(run.returncode, 0)
                self.assertEqual(state["installed"], 0)
                if mode == "wrong_serial":
                    self.assertEqual((state["root"], state["unroot"]), (0, 0))

    def test_radio_or_default_route_refuses_install_even_after_unroot(self):
        for mode in ("route4", "route6", "mobile_data", "wifi_on", "mobile_before", "airplane_after"):
            with self.subTest(mode=mode):
                run, state = self.exercise(mode)
                self.assertNotEqual(run.returncode, 0)
                self.assertEqual(state["installed"], 0)
                if mode == "mobile_before":
                    self.assertEqual(state["unroot"], 0)

    def test_route_checks_accept_only_known_no_match_for_each_family(self):
        for mode in ("route_error4", "route_error6", "route_output4", "route_output6",
                     "route_warning6", "route_blank4", "count_error", "count_ambiguous"):
            with self.subTest(mode=mode):
                run, state = self.exercise(mode)
                self.assertNotEqual(run.returncode, 0)
                self.assertEqual(state["installed"], 0)

    def test_offline_guard_reports_one_fixed_terminal_category(self):
        for mode, stage, category in (
            ("route_before4", "unroot", "ipv4-query-error"),
            ("route_error6", "install", "ipv6-query-error"),
            ("route4", "install", "ipv4-nonempty-output"),
            ("route_warning6", "install", "ipv6-nonempty-output"),
            ("count_error", "unroot", "ipv4-counter-error"),
            ("count_ambiguous", "unroot", "ipv4-counter-error"),
            ("airplane_read", "unroot", "airplane-read-error"),
            ("mobile_read", "install", "mobile-read-error"),
            ("wifi_read", "install", "wifi-read-error"),
            ("airplane_bad_and_wifi_read", "install", "wifi-read-error"),
            ("airplane_after", "install", "airplane-state-unconfirmed"),
            ("mobile_before", "unroot", "mobile-state-unconfirmed"),
            ("wifi_on", "install", "wifi-state-unconfirmed"),
        ):
            with self.subTest(mode=mode):
                run, state = self.exercise(mode)
                self.assertEqual(run.returncode, 1)
                self.assertEqual(state["installed"], 0)
                self.assertEqual(state["unroot"], int(stage == "install"))
                lines = [line for line in run.stdout.splitlines()
                         if "BLOCKED" in line or "offline-check=" in line]
                self.assertEqual(lines, [f"BLOCKED guest radios or routes before {stage} "
                                         f"(offline-check={category})"])
                for detail in ("synthetic route detail", "synthetic setting detail", "route warning"):
                    self.assertNotIn(detail, run.stdout)

    def test_route_diagnostic_does_not_relax_the_gate(self):
        for mode, category in (("route6", "default-prefix-present"),
                               ("route_nonforwarding6", "nonforwarding-default-present"),
                               ("route_warning6", "unclassified-output"),
                               ("route_blank4", "whitespace-only")):
            with self.subTest(mode=mode):
                run, state = self.exercise(mode)
                self.assertNotEqual(run.returncode, 0)
                self.assertEqual(state["installed"], 0)
                self.assertIn(f"Isolated route query detail: {category}", run.stdout)
                self.assertNotIn("dev lo", run.stdout)
                self.assertNotIn("dev eth0", run.stdout)
                self.assertNotIn("route warning", run.stdout)

    def test_ipv6_kernel_null_entry_is_not_a_forwarding_route(self):
        for mode in ("route_sentinel6", "route_sentinel_table6",
                     "route_sentinel_multiple6", "route_sentinel_crlf6"):
            with self.subTest(mode=mode):
                run, state = self.exercise(mode)
                self.assertEqual((run.returncode, state["installed"]), (0, 1), run.stdout)
                self.assertIn("Isolated IPv6 kernel reject sentinel verified", run.stdout)

    def test_only_complete_ipv6_kernel_null_entries_are_accepted(self):
        for mode in ("route_sentinel_mixed6", "route_sentinel_warning6", "route_sentinel_wrong6",
                     "route_sentinel4", "route_sentinel_extra6", "route_sentinel_no_newline6",
                     "route_sentinel_nul6", "route_sentinel_mixed_middle6",
                     "route_sentinel_partial6", "route_sentinel_nul_second6"):
            with self.subTest(mode=mode):
                run, state = self.exercise(mode)
                self.assertNotEqual(run.returncode, 0)
                self.assertEqual(state["installed"], 0)
                self.assertNotIn("Isolated IPv6 kernel reject sentinel verified", run.stdout)

    def test_pass_and_transient_transport_do_not_report_offline_categories(self):
        for mode in ("normal", "closed_root"):
            with self.subTest(mode=mode):
                run, state = self.exercise(mode)
                self.assertEqual((run.returncode, state["installed"]), (0, 1))
                self.assertNotIn("offline-check=", run.stdout)
