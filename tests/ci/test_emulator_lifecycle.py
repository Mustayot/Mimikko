"""Exercise the replay lifecycle on Linux without Android or network access."""

import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PARITY = ROOT / "tests/parity"


@unittest.skipUnless(sys.platform.startswith("linux") and shutil.which("bash")
                     and shutil.which("timeout"), "requires Linux Bash and GNU timeout")
class EmulatorLifecycleTests(unittest.TestCase):
    def run_lifecycle(self, mode, budget=10, dead=False):
        with tempfile.TemporaryDirectory() as directory:
            work = Path(directory)
            adb = work / "adb"
            adb.write_text(
                "#!/bin/bash\n"
                'printf "%s\\n" "$*" >> "$WORK/calls"\n'
                'case "$*" in\n'
                '  start-server) [[ "$MODE" != start-fail ]];;\n'
                '  kill-server) [[ "$MODE" != stop-fail ]];;\n'
                '  "shell getprop sys.boot_completed")\n'
                '    case "$MODE" in\n'
                '      hang) exec sleep 60;;\n'
                '      not-ready) echo 0;;\n'
                '      recover) if [[ ! -e "$WORK/probed" ]]; then '
                'touch "$WORK/probed"; exit 124; fi; printf "1\\r\\n";;\n'
                '      *) printf "1\\r\\n";;\n'
                '    esac;;\n'
                '  *) exit 99;;\n'
                'esac\n', encoding="utf-8")
            adb.chmod(0o755)
            env = dict(os.environ, PATH=str(work) + os.pathsep + os.environ["PATH"],
                       WORK=str(work), MODE=mode)
            result = subprocess.run(
                ["bash", "-eu", "-o", "pipefail", "-c",
                 'source "$1"; work=$WORK; name=fixture; pid=""; '
                 'trap cleanup_replay EXIT; start_adb; '
                 'if [[ "$3" == 1 ]]; then true & pid=$!; wait "$pid"; '
                 'else sleep 60 & pid=$!; fi; '
                 'echo "$pid" > "$work/emulator.pid"; '
                 'wait_for_boot "$2"; echo CAPTURE_ALLOWED',
                 "fixture", str(PARITY / "emulator_lifecycle.sh"), str(budget),
                 str(int(dead))],
                env=env, capture_output=True, text=True, timeout=20)
            calls = (work / "calls").read_text(encoding="utf-8").splitlines()
            self.assertEqual(calls[0], "start-server")
            self.assertEqual(calls[-1], "kill-server")
            pidfile = work / "emulator.pid"
            if pidfile.exists():
                with self.assertRaises(ProcessLookupError):
                    os.kill(int(pidfile.read_text()), 0)
            return result, calls

    def test_shell_syntax(self):
        for file in ("offline.sh", "emulator_lifecycle.sh"):
            subprocess.run(["bash", "-n", str(PARITY / file)], check=True)

    def test_ready_boot_and_cleanup(self):
        result, calls = self.run_lifecycle("ready")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("CAPTURE_ALLOWED", result.stdout)
        self.assertEqual(calls.count("shell getprop sys.boot_completed"), 1)

    def test_real_blocked_adb_probe_cannot_pass(self):
        result, calls = self.run_lifecycle("hang", budget=1)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("timed-out ADB probes: 1", result.stdout)
        self.assertNotIn("CAPTURE_ALLOWED", result.stdout)
        self.assertEqual(calls.count("shell getprop sys.boot_completed"), 1)

    def test_recovery_after_probe_timeout(self):
        result, calls = self.run_lifecycle("recover")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("boot probe timed out", result.stdout)
        self.assertIn("CAPTURE_ALLOWED", result.stdout)
        self.assertEqual(calls.count("shell getprop sys.boot_completed"), 2)

    def test_exited_emulator_blocks_capture(self):
        result, calls = self.run_lifecycle("ready", dead=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("emulator exited before boot", result.stdout)
        self.assertNotIn("CAPTURE_ALLOWED", result.stdout)
        self.assertNotIn("shell getprop sys.boot_completed", calls)

    def test_server_start_failure_blocks_capture(self):
        result, calls = self.run_lifecycle("start-fail")
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("ADB server startup failed", result.stdout)
        self.assertNotIn("CAPTURE_ALLOWED", result.stdout)
        self.assertEqual(calls, ["start-server", "kill-server"])

    def test_server_cleanup_failure_blocks_success(self):
        result, _ = self.run_lifecycle("stop-fail")
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("ADB server shutdown failed", result.stdout)


if __name__ == "__main__":
    unittest.main()
