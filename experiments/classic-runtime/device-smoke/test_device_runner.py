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
        case "$FAKE_ADB_BEHAVIOR" in
            bad-result) printf 'INSTRUMENTATION_CODE: -1\n' ;;
            contradictory) printf 'CLASSIC_TEXTURE_EGL_MEDIA=PASS\nCLASSIC_TEXTURE_EGL_MEDIA=FAIL\nINSTRUMENTATION_CODE: -1\n' ;;
            missing-production) printf 'CLASSIC_TEXTURE_EGL_MEDIA=PASS\nINSTRUMENTATION_CODE: -1\n' ;;
            contradictory-production) printf 'CLASSIC_TEXTURE_EGL_MEDIA=PASS\nCLASSIC_PRODUCTION_VOICE=PASS\nCLASSIC_PRODUCTION_VOICE=FAIL\nINSTRUMENTATION_CODE: -1\n' ;;
            *) printf 'INSTRUMENTATION_RESULT: stream=\nCLASSIC_TEXTURE_EGL_MEDIA=PASS\nCLASSIC_PRODUCTION_VOICE=PASS\nINSTRUMENTATION_CODE: -1\n' ;;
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
        for behavior, should_pass in [("ok", True), ("bad-result", False), ("contradictory", False),
                                      ("missing-production", False), ("contradictory-production", False)]:
            with self.subTest(behavior=behavior):
                status, calls = self.invoke(behavior)
                self.assertEqual(should_pass, status == 0)
                self.assertEqual([("cmd", "package", "list"), ("cmd", "package", "install"),
                                  ("am", "instrument", "--user")], calls)


if __name__ == "__main__":
    unittest.main()
