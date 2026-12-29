"""Exercise fresh-install and result guards with a fake, local-only adb executable."""
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


RUNNER = Path(__file__).with_name("run-on-disposable-device.sh")


class DeviceRunnerTest(unittest.TestCase):
    def invoke(self, behavior, confirm="1", serial="emulator-test"):
        with tempfile.TemporaryDirectory() as directory:
            temp = Path(directory)
            shutil.copyfile(RUNNER, temp / "run.sh")
            (temp / "build.sh").write_text(
                'set -eu\n[ "$FAKE_ADB_BEHAVIOR" != build-failure ] || exit 96\n'
                'printf fixture > "$MOCK_APK"\nprintf "%s\\n" "$MOCK_APK"\n'
            )
            tools = temp / "platform-tools"
            tools.mkdir()
            adb = tools / "adb"
            adb.write_text(
                r'''#!/bin/sh
set -eu
[ "$1" = -s ] && [ "$2" = emulator-test ] && [ "$3" = shell ] && [ "$4" = -T ]
shift 4
printf '%s\n' "$*" >> "$MOCK_LOG"
case "$1:$2:$3" in
    cmd:package:list)
        [ "$*" = 'cmd package list packages --user 0 -u org.mimikko.classic.smoke' ]
        case "$FAKE_ADB_BEHAVIOR" in
            existing) printf 'package:org.mimikko.classic.smoke\n' ;;
            ambiguous) printf 'unrecognized lookup output\n' ;;
            lookup-failure) exit 17 ;;
        esac ;;
    cmd:package:install)
        [ "$*" = 'cmd package install -R --user 0 --pkg org.mimikko.classic.smoke -S 7 -' ]
        cat >/dev/null
        case "$FAKE_ADB_BEHAVIOR" in
            install-failure) printf 'Failure [INSTALL_FAILED_ALREADY_EXISTS]\n'; exit 1 ;;
            unsupported) printf 'Error: Unknown option -R\n'; exit 1 ;;
            install-ambiguous) printf 'Failure [unexpected zero exit]\n' ;;
            *) printf 'Success\n' ;;
        esac ;;
    am:instrument:--user)
        [ "$*" = 'am instrument --user 0 -w -r org.mimikko.classic.smoke/org.mimikko.launcher.companion.SmokeRunner' ]
        texture='CLASSIC_TEXTURE_EGL_MEDIA=PASS'
        production='CLASSIC_PRODUCTION_VOICE=PASS'
        header='INSTRUMENTATION_RESULT: stream='
        terminal='INSTRUMENTATION_CODE: -1'
        payload() { printf '%s\n' "$header" "$texture" "$production" ''; }
        complete() { payload; printf '%s\n' "$terminal"; }
        case "$FAKE_ADB_BEHAVIOR" in
            ok) complete ;;
            crlf) printf '%s\r\n' "$header" "$texture" "$production" '' "$terminal" ;;
            bad-result) printf '%s\n' "$terminal" ;;
            contradictory) complete; printf 'CLASSIC_TEXTURE_EGL_MEDIA=FAIL\n' ;;
            missing-production) printf '%s\n' "$header" "$texture" '' "$terminal" ;;
            contradictory-production) complete; printf 'CLASSIC_PRODUCTION_VOICE=FAIL\n' ;;
            conflicting-terminal) complete; printf 'INSTRUMENTATION_CODE: 0\n' ;;
            duplicate-terminal) complete; printf '%s\n' "$terminal" ;;
            duplicate-production) printf '%s\n' "$header" "$texture" "$production" "$production" '' "$terminal" ;;
            duplicate-texture) printf '%s\n' "$header" "$texture" "$texture" "$production" '' "$terminal" ;;
            duplicate-stream) printf '%s\n' "$header"; complete ;;
            naked-markers) printf '%s\n' "$texture" "$production" '' "$terminal" ;;
            repeated-complete) complete; complete ;;
            incomplete-then-complete) payload; complete ;;
            missing-stream-break) printf '%s\n' "$header" "$texture" "$production" "$terminal" ;;
            missing-final-newline) payload; printf '%s' "$terminal" ;;
            mixed-line-endings) payload; printf '%s\r\n' "$terminal" ;;
            reordered-payload) printf '%s\n' "$header" "$production" "$texture" '' "$terminal" ;;
            embedded-nul) printf '%s\nCLASSIC_PRODUCTION_VOICE=PA\000SS\n\n%s\n' "$header" "$texture" "$terminal" ;;
            failing-transport) complete; exit 1 ;;
            *) exit 96 ;;
        esac ;;
    *) exit 98 ;;
esac
'''
            )
            adb.chmod(0o700)
            log = temp / "commands"
            env = dict(
                os.environ, ANDROID_HOME=str(temp), FAKE_ADB_BEHAVIOR=behavior,
                SMOKE_CONFIRM_DISPOSABLE_ANDROID=confirm, SMOKE_DEVICE_SERIAL=serial,
                MOCK_LOG=str(log), MOCK_APK=str(temp / "probe.apk"),
            )
            result = subprocess.run(["sh", str(temp / "run.sh")], env=env, capture_output=True)
            commands = log.read_text().splitlines() if log.is_file() else []
            return result.returncode, [tuple(command.split()[:3]) for command in commands]

    def test_confirmation_valid_serial_and_fresh_local_build_required_before_adb(self):
        for args in [("ok", "0"), ("ok", "1", "-e"), ("build-failure",)]:
            with self.subTest(args=args):
                status, calls = self.invoke(*args)
                self.assertNotEqual(0, status)
                self.assertEqual([], calls)

    def test_package_presence_and_lookup_ambiguity_prevent_install(self):
        for behavior in ["existing", "ambiguous", "lookup-failure"]:
            with self.subTest(behavior=behavior):
                status, calls = self.invoke(behavior)
                self.assertNotEqual(0, status)
                self.assertEqual([("cmd", "package", "list")], calls)

    def test_failed_or_unconfirmed_install_never_instruments_or_cleans_up(self):
        for behavior in ["install-failure", "unsupported", "install-ambiguous"]:
            with self.subTest(behavior=behavior):
                status, calls = self.invoke(behavior)
                self.assertNotEqual(0, status)
                self.assertEqual([("cmd", "package", "list"), ("cmd", "package", "install")], calls)

    def test_instrumentation_needs_consistent_positive_evidence(self):
        cases = {
            "ok": True, "crlf": True, "bad-result": False, "contradictory": False,
            "missing-production": False, "contradictory-production": False,
            "conflicting-terminal": False, "duplicate-terminal": False,
            "duplicate-production": False, "duplicate-texture": False,
            "duplicate-stream": False, "naked-markers": False,
            "repeated-complete": False, "incomplete-then-complete": False,
            "missing-stream-break": False, "missing-final-newline": False,
            "mixed-line-endings": False, "reordered-payload": False,
            "embedded-nul": False, "failing-transport": False,
        }
        for behavior, should_pass in cases.items():
            with self.subTest(behavior=behavior):
                status, calls = self.invoke(behavior)
                self.assertEqual(should_pass, status == 0)
                self.assertEqual([("cmd", "package", "list"), ("cmd", "package", "install"),
                                  ("am", "instrument", "--user")], calls)


if __name__ == "__main__":
    unittest.main()
