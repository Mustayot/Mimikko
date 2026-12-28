"""Check aggregate candidate dispatch without an emulator, adb, or APK."""

from contextlib import redirect_stderr
from io import StringIO
import os
from pathlib import Path
import subprocess
import sys
import unittest
from unittest.mock import patch


ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools" / "verification"))
import companion_fixture as companion
import first_run_fixture as first_run
import companion_missing_renderer as missing
SCRIPT = r"""
set -euo pipefail
export ANDROID_SERIAL=emulator-5554
python3() {
    case "$2:${*: -1}" in
        tools/verification/companion_fixture.py:--verify-only)
            echo trace:verify
            return "$VERIFY"
            ;;
        tools/verification/companion_fixture.py:fixture.apk)
            echo trace:companion
            return "$COMPANION"
            ;;
        tools/verification/first_run_fixture.py:fixture.apk)
            echo trace:first-run
            return "$FIRST"
            ;;
        tools/verification/companion_fixture.py:companion-missing-renderer)
            test "$*" = "-B tools/verification/companion_fixture.py --serial emulator-5554 --apk fixture.apk --case companion-missing-renderer"
            echo trace:missing-renderer
            return "$MISSING"
            ;;
        *) return 97 ;;
    esac
}
guest_offline() {
    echo trace:offline
    return "$OFFLINE"
}
report_offline_failure() {
    test "$1" = fixture-reset
    echo trace:offline-failed
}
adb() {
    test "$*" = "shell pm clear org.mimikko.launcher"
    echo trace:reset >&2
    printf '%s\r\n' "$RESET_TEXT"
    return "$RESET_STATUS"
}
source tests/parity/candidate_fixture_cases.sh
run_candidate_fixture "$JOURNEY" fixture.apk
"""


class CandidateFixtureCasesTest(unittest.TestCase):
    def run_cases(self, expected, sequence, **args):
        env = dict(os.environ, JOURNEY="both", OFFLINE="0", COMPANION="0",
                   FIRST="0", MISSING="0", VERIFY="0", RESET_TEXT="Success", RESET_STATUS="0")
        env.update({k: str(v) for k, v in args.items()})
        result = subprocess.run(["bash", "-c", SCRIPT], cwd=ROOT, env=env,
                                capture_output=True, text=True, timeout=8)
        self.assertEqual(result.returncode, expected, result.stdout + result.stderr)
        markers = result.stdout.splitlines()
        self.assertEqual([v[6:] for v in markers if v.startswith("trace:")], sequence)
        self.assertEqual(result.stderr.splitlines().count("trace:reset"),
                         sequence.count("verify") if args.get("VERIFY", 0) == 0 else 0)
        return [m for m in markers if m.startswith("Candidate ")]

    def test_both_pass_after_one_clean_reset(self):
        self.assertEqual(self.run_cases(0, ["companion", "offline", "verify", "first-run"]),
                         ["Candidate companion result: PASS", "Candidate first-run result: PASS"])

    def test_first_run_once_after_functional_failure_and_aggregate_nonzero(self):
        results = self.run_cases(1, ["companion", "offline", "verify", "first-run"], COMPANION=1)
        self.assertEqual(results, ["Candidate companion result: FAIL (exit 1)",
                                   "Candidate first-run result: PASS"])
        self.run_cases(1, ["companion", "offline", "verify", "first-run"], FIRST=1)
        self.run_cases(1, ["companion", "offline", "verify", "first-run"], COMPANION=1, FIRST=1)

    def test_boundary_and_reset_failures_never_enter_first_run(self):
        for kwargs, status, sequence in (
            ({"COMPANION": 2}, 2, ["companion"]),
            ({"COMPANION": 124}, 124, ["companion"]),
            ({"COMPANION": 1, "OFFLINE": 1}, 1, ["companion", "offline", "offline-failed"]),
            ({"COMPANION": 1, "VERIFY": 2}, 1, ["companion", "offline", "verify"]),
            ({"COMPANION": 1, "RESET_STATUS": 1}, 1, ["companion", "offline", "verify"]),
            ({"RESET_TEXT": "not-reset"}, 2, ["companion", "offline", "verify"]),
        ):
            with self.subTest(kwargs=kwargs):
                self.assertIn("Candidate first-run result: BLOCKED", self.run_cases(
                    status, sequence, **kwargs)[-1])

    def test_driver_preserves_functional_boundary_and_preflight_outcomes(self):
        for error, status in ((companion.FixtureAssertion("functional"), 1),
                              (ValueError("unknown value error"), 2),
                              (TypeError("unexpected fixture state"), 2),
                              (companion.FixtureBoundaryError("foreign"), 2),
                              (OSError("transport"), 2)):
            with self.subTest(error=type(error).__name__), patch.object(companion, "verified_device"), \
                    patch.object(companion.Journey, "replay", side_effect=error), \
                    patch.object(sys, "argv", ["driver", "--serial", "emulator-5554",
                                               "--apk", "fixture.apk"]), redirect_stderr(StringIO()):
                self.assertEqual(companion.main(), status)

        args = ["driver", "--serial", "emulator-5554", "--apk", "fixture.apk", "--verify-only"]
        with patch.object(sys, "argv", args), patch.object(companion, "verified_device"), \
                patch.object(companion.Journey, "replay") as replay:
            self.assertEqual(companion.main(), 0)
            replay.assert_not_called()

    def test_real_launch_status_and_snapshot_classification(self):
        foreign = b'<hierarchy rotation="0"><node package="foreign"/></hierarchy>'
        own = b'<hierarchy rotation="0"><node package="org.mimikko.launcher"/></hierarchy>'
        for module in (companion, first_run):
            for launch, xml, expected, samples in (
                (b"", b"", 2, 0),
                (b"\xff", b"", 2, 0),
                (b"Status: ok", b"not XML", 2, 1),
                (b"Status: ok", foreign, 2, 1),
                (b"Status: ok", own, 1, 5),
            ):
                with self.subTest(driver=module.__name__, launch=launch, xml=xml):
                    device = companion.FixtureAVD("emulator-5554")
                    calls = []

                    def executed(args, **kwargs):
                        self.assertEqual(args[:3], ["adb", "-s", "emulator-5554"])
                        tail = args[3:]
                        calls.append(tail)
                        if tail[:4] == ["shell", "am", "start", "-W"]:
                            output = launch
                        elif tail[:2] == ["exec-out", "cat"]:
                            output = xml
                        elif tail[:3] in (["shell", "uiautomator", "dump"], ["shell", "rm", "-f"]):
                            output = b""
                        else:
                            self.fail("Unexpected fixture command")
                        return subprocess.CompletedProcess(args, 0, output, b"")

                    argv = ["driver", "--serial", "emulator-5554", "--apk", "fixture.apk"]
                    with patch.object(sys, "argv", argv), patch.object(
                        module, "verified_device", return_value=device
                    ), patch.object(subprocess, "run", side_effect=executed), patch.object(
                        device, "pause"
                    ), redirect_stderr(StringIO()):
                        self.assertEqual(module.main(), expected)
                    self.assertEqual(calls[0][:4], ["shell", "am", "start", "-W"])
                    self.assertEqual(sum(c[:2] == ["exec-out", "cat"] for c in calls), samples)

    def test_first_run_locates_acquisition_failure_without_replaying_launch_or_input(self):
        own_welcome = (
            f'<hierarchy rotation="0"><node package="{companion.PACKAGE}">'
            f'<node package="{companion.PACKAGE}" class="android.widget.TextView" text="Mimikko Home"/>'
            f'<node package="{companion.PACKAGE}" class="android.widget.Button" text="NEXT" '
            'enabled="true" clickable="true" bounds="[20,20][80,80]"/></node></hierarchy>'
        ).encode()
        null_root = b"ERROR: null root node returned by UiTestAutomationBridge."
        idle = b"ERROR: could not get idle state."
        for prefix, signal, nonzero, stage, diagnostic, pulls, taps in (
            (0, null_root, False, "initial-icon-welcome", "ui-dump-null-root", 1, 0),
            (0, idle, False, "initial-icon-welcome", "ui-dump-idle-timeout", 1, 0),
            (0, null_root, True, "initial-icon-welcome", "ui-dump-null-root", 0, 0),
            (0, b"private " + null_root, True, "initial-icon-welcome", "uiautomator-dump", 0, 0),
            (2, null_root, False, "initial-icon-agreement", "ui-dump-null-root", 3, 1),
        ):
            with self.subTest(prefix=prefix, diagnostic=diagnostic, nonzero=nonzero):
                device = companion.FixtureAVD("emulator-5554")
                calls = []
                dumps = 0

                def executed(args, **kwargs):
                    nonlocal dumps
                    self.assertEqual(args[:3], ["adb", "-s", "emulator-5554"])
                    tail = args[3:]
                    calls.append(tail)
                    stdout = stderr = b""
                    if tail[:4] == ["shell", "am", "start", "-W"]:
                        stdout = b"Status: ok"
                    elif tail[:3] == ["shell", "uiautomator", "dump"]:
                        dumps += 1
                        if dumps > prefix:
                            if nonzero:
                                raise subprocess.CalledProcessError(1, args, stderr=signal)
                            stderr = signal + b"\n"
                    elif tail[:2] == ["exec-out", "cat"]:
                        if dumps > prefix:
                            raise subprocess.CalledProcessError(1, args, stderr=b"private shell details")
                        stdout = own_welcome
                    elif tail[:3] not in (["shell", "rm", "-f"], ["shell", "input", "tap"]):
                        self.fail("Unexpected replay or diagnostic ADB call")
                    return subprocess.CompletedProcess(args, 0, stdout, stderr)

                argv = ["driver", "--serial", "emulator-5554", "--apk", "fixture.apk"]
                with patch.object(sys, "argv", argv), patch.object(
                    first_run, "verified_device", return_value=device
                ), patch.object(subprocess, "run", side_effect=executed), patch.object(
                    device, "pause"
                ), redirect_stderr(StringIO()) as log:
                    self.assertEqual(first_run.main(), 2)
                self.assertEqual(log.getvalue(), f"BLOCKED candidate-only first-run at {stage} "
                                 f"(execution or evidence blocked: {diagnostic})\n")
                self.assertEqual(sum(c[:4] == ["shell", "am", "start", "-W"] for c in calls), 1)
                self.assertEqual(dumps, prefix + 1)
                self.assertEqual(sum(c[:2] == ["exec-out", "cat"] for c in calls), pulls)
                self.assertEqual(sum(c[:3] == ["shell", "rm", "-f"] for c in calls), dumps)
                self.assertEqual(sum(c[:3] == ["shell", "input", "tap"] for c in calls), taps)
                paths = [c[-1] for c in calls if c[:3] == ["shell", "uiautomator", "dump"]]
                self.assertEqual(len(set(paths)), dumps)
                self.assertEqual(paths, [c[-1] for c in calls if c[:3] == ["shell", "rm", "-f"]])

    def test_candidate_snapshot_and_scroll_diagnostics_keep_boundary_and_redact(self):
        good_empty = b'<hierarchy rotation="0"><node package="org.mimikko.launcher"/></hierarchy>'
        other = b'<hierarchy rotation="0"><node package="private.foreground"/></hierarchy>'
        teal = b'<node package="org.mimikko.launcher" resource-id="org.mimikko.launcher:id/bird_teal"/>'
        duplicate = good_empty.replace(b"/></hierarchy>", b">" + teal + teal + b"</node></hierarchy>")
        modes = (
            ("dump-error", "ui-dump", 2, 1, 0, 0),
            ("idle", "ui-dump-idle-timeout", 2, 1, 1, 0),
            ("idle-with-readable-xml", "", 1, 5, 5, 4),
            ("idle-like-unknown-stderr", "ui-pull", 2, 1, 1, 0),
            ("null-root", "ui-dump-null-root", 2, 1, 1, 0),
            ("pull-error", "ui-pull", 2, 1, 1, 0),
            ("parse-error", "ui-xml", 2, 1, 1, 0),
            ("cleanup-error", "ui-cleanup", 2, 1, 1, 0),
            ("foreground", "ui-foreground", 2, 1, 1, 0),
            ("duplicate", "selector-ambiguous", 2, 1, 1, 0),
            ("swipe-error", "scroll-input", 2, 1, 1, 1),
            ("control-absent", "", 1, 5, 5, 4),
        )
        for mode, diagnostic, status, dumps, pulls, swipes in modes:
            with self.subTest(mode=mode):
                commands = []
                device = companion.FixtureAVD("emulator-5554")

                def executed(args, **kwargs):
                    self.assertEqual(args[:3], ["adb", "-s", "emulator-5554"])
                    if args[3:] == ["shell", "dumpsys", "-t", "1", "window", "windows"]:
                        self.assertEqual(kwargs, dict(capture_output=True, stdin=subprocess.DEVNULL,
                                                     timeout=2, check=True))
                        return subprocess.CompletedProcess(args, 0, b"", b"")
                    self.assertEqual(kwargs, dict(capture_output=True, stdin=subprocess.DEVNULL,
                                                  timeout=60, check=True))
                    tail = args[3:]
                    commands.append(tail[:3])
                    output = err = b""
                    fail = False
                    if tail[:3] == ["shell", "uiautomator", "dump"]:
                        fail = mode == "dump-error"
                        err = {"idle": b"ERROR: could not get idle state.\r\n",
                               "idle-with-readable-xml": b"ERROR: could not get idle state.\n",
                               "idle-like-unknown-stderr": b"private prefix: ERROR: could not get idle state.\n",
                               "null-root": b"ERROR: null root node returned by UiTestAutomationBridge.\n"
                               }.get(mode, b"private diagnostic")
                    elif tail[:2] == ["exec-out", "cat"]:
                        fail = mode in ("pull-error", "idle", "idle-like-unknown-stderr", "null-root")
                        output = {"parse-error": b"private XML", "foreground": other,
                                  "duplicate": duplicate}.get(mode, good_empty)
                    elif tail[:3] == ["shell", "rm", "-f"]:
                        fail = mode == "cleanup-error"
                    elif tail[:3] == ["shell", "input", "swipe"]:
                        fail = mode == "swipe-error" and tail[3] == "540"
                    else:
                        self.fail("Unexpected fixture operation")
                    if fail:
                        raise subprocess.CalledProcessError(1, args, output=output, stderr=b"private diagnostic")
                    return subprocess.CompletedProcess(args, 0, output, err)

                argv = ["driver", "--serial", "emulator-5554", "--apk", "fixture.apk"]
                with patch.object(sys, "argv", argv), patch.object(companion, "verified_device",
                        return_value=device), patch.object(companion.Journey, "enter"), patch.object(
                        companion.Journey, "verify_color"), patch.object(companion.Journey, "tap"), patch.object(
                        companion.Journey, "wait_for"), patch.object(device, "pause"), patch.object(
                        subprocess, "run", side_effect=executed), redirect_stderr(StringIO()) as log:
                    with patch("sys.stdout", StringIO()):
                        self.assertEqual(companion.main(), status)
                self.assertIn("select-teal-locate", log.getvalue())
                if diagnostic:
                    self.assertIn(f"(evidence={diagnostic})", log.getvalue())
                else:
                    self.assertNotIn("evidence=", log.getvalue())
                self.assertEqual(log.getvalue().count("\n"), 1)
                self.assertNotIn("private", log.getvalue())
                self.assertNotIn("ERROR:", log.getvalue())
                self.assertEqual(commands.count(["shell", "uiautomator", "dump"]), dumps)
                self.assertEqual(sum(c[:2] == ["exec-out", "cat"] for c in commands), pulls)
                self.assertEqual(commands.count(["shell", "rm", "-f"]), dumps)
                self.assertEqual(commands.count(["shell", "input", "swipe"]), 1 + swipes)

    def test_first_run_preflight_failure_is_not_functional(self):
        argv = ["driver", "--serial", "emulator-5554", "--apk", "fixture.apk"]
        with patch.object(sys, "argv", argv), patch.object(first_run, "verified_device",
                side_effect=ValueError("invalid APK")), redirect_stderr(StringIO()):
            self.assertEqual(first_run.main(), 2)

    def test_all_runs_each_case_on_independent_reset_and_keeps_first_failure(self):
        sequence = ["companion", "offline", "verify", "first-run", "offline", "verify", "missing-renderer"]
        for companion_status, first_status, missing_status, expected in (
            (0, 0, 0, 0), (1, 0, 0, 1), (0, 1, 2, 1), (0, 0, 2, 2),
        ):
            with self.subTest(companion=companion_status, first=first_status, missing=missing_status):
                messages = self.run_cases(expected, sequence, JOURNEY="all",
                                          COMPANION=companion_status, FIRST=first_status,
                                          MISSING=missing_status)
                self.assertEqual([m.split()[1] for m in messages],
                                 ["companion", "first-run", "companion-missing-renderer"])

    def test_all_does_not_start_missing_renderer_after_boundary_failure(self):
        messages = self.run_cases(2, ["companion", "offline", "verify", "first-run"],
                                  JOURNEY="all", FIRST=2)
        self.assertEqual(messages[-1], "Candidate companion-missing-renderer result: BLOCKED "
                                       "(first-run environment or foreground)")
        messages = self.run_cases(2, ["companion", "offline", "verify"], JOURNEY="all",
                                  RESET_TEXT="not-reset")
        self.assertTrue(all("BLOCKED" in m for m in messages[1:]))

    def test_missing_renderer_uses_the_verified_cli_device_and_sanitizes_failure(self):
        args = ["driver", "--serial", "emulator-5554", "--apk", "fixture.apk",
                "--case", "companion-missing-renderer"]
        with patch.object(sys, "argv", args), patch.object(companion, "verified_device") as lease, \
                patch.object(missing, "run") as scene:
            self.assertEqual(companion.main(), 0)
            scene.assert_called_once_with(lease.return_value)
        with patch.object(sys, "argv", args), patch.object(companion, "verified_device",
                side_effect=ValueError("wrong APK")), patch.object(missing, "run") as scene, \
                redirect_stderr(StringIO()):
            self.assertEqual(companion.main(), 2)
            scene.assert_not_called()
        with patch.object(sys, "argv", args), patch.object(companion, "verified_device"), \
                patch.object(missing, "run", side_effect=ValueError("raw private error")), \
                redirect_stderr(StringIO()) as report:
            self.assertEqual(companion.main(), 2)
        self.assertIn("execution-or-evidence", report.getvalue())
        self.assertNotIn("raw private error", report.getvalue())

    def test_manual_modes_do_not_run_or_reset_the_other_case(self):
        self.run_cases(1, ["companion"], JOURNEY="companion", COMPANION=1)
        self.run_cases(1, ["first-run"], JOURNEY="first-run", FIRST=1)
        self.run_cases(0, ["missing-renderer"], JOURNEY="companion-missing-renderer")


if __name__ == "__main__":
    unittest.main()
