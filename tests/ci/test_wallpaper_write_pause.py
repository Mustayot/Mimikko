"""Exercise the exact Activity queue with a controlled executor and no Android effects."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"


class WallpaperWritePause(unittest.TestCase):
    def test_active_owner_revokes_a_queued_write(self):
        source = (APP / "WallpaperSlotsActivity.java").read_text(encoding="utf-8")

        def extract(signature):
            start = source.index(signature)
            return source[start:source.index("\n    }", start) + len("\n    }")]

        exact = "\n".join(extract(s) for s in ("    private static final class Ticket",
                           "    @Override protected void onPause", "    private boolean locked(",
                           "    private <T> void perform(", "    private <T> void performWrite(",
                           "    private void closeConfirmation(", "    private <T> void runWork(",
                           "    private void finishWork("))
        exact += "\n    private interface Action<T> { T run(Ticket ticket) throws IOException; }"
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp, "WallpaperQueuedPauseProbe.java")
            template = (ROOT / "tests/analysis/WallpaperQueuedPauseProbe.java.in").read_text(encoding="utf-8")
            probe.write_text(template.replace("$PRODUCTION", exact), encoding="utf-8")
            compiler = ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            build = subprocess.run(compiler + ["-d", tmp, probe, APP / "WallpaperSlots.java",
                                   APP / "WallpaperImageFormat.java", APP / "WallpaperSlotStore.java"], capture_output=True, text=True, timeout=30)
            self.assertEqual(build.returncode, 0, build.stderr)
            run = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperQueuedPauseProbe"],
                                 capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("Wallpaper write owner: 18 controls passed", run.stdout)
