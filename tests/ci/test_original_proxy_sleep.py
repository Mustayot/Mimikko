"""Scoped checks for the optional, original M266 sleep animation owner."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]


class OriginalProxySleepTest(unittest.TestCase):
    def test_optional_legacy_idle_build_cannot_pick_up_stale_sleep_output(self):
        stage = (ROOT / "app/local-servant-proxy.gradle").read_text(encoding="utf-8")
        self.assertRegex(stage, r"sleepInputName\s*\?\s*'idle-sleep'\s*:\s*'idle-only'")
        self.assertIn("1ea2633a734e7e5273392d44b5c8521c3f24ebb11f08ca390eabafedd49a4254", stage)
        self.assertRegex(stage, r"readClip\(sleepInputName,\s*34822,")

    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_episode_and_sleep_boundaries(self):
        owner = ROOT / "app/src/main/java/com/android/launcher3/FloatingServantPlayback.java"
        probe = ROOT / "tests/analysis/FloatingServantPlaybackProbe.java.in"
        with tempfile.TemporaryDirectory() as scratch:
            harness = Path(scratch) / "FloatingServantPlaybackProbe.java"
            harness.write_bytes(probe.read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"
            ]
            compiled = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                "-d", scratch, owner, harness], capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(["java", "-cp", scratch,
                                     "com.android.launcher3.FloatingServantPlaybackProbe"],
                                    capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("M266 original idle/sleep ownership: 8 groups passed", result.stdout)


if __name__ == "__main__":
    unittest.main()
