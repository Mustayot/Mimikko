"""Exercise exact Home-update policy and real companion scheduling with a manual frame queue."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from test_classic_foreground_input import method

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java"
COMPANION = SOURCE / "org/mimikko/launcher/companion"
PROBE = ROOT / "tests/analysis/ClassicHomeReturnOrderProbe.java.in"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicHomeReturnOrderTest(unittest.TestCase):
    def test_initial_home_cue_precedes_equal_priority_idle(self):
        playback = (COMPANION / "ClassicHomePlayback.java").read_text(encoding="utf-8")
        surface = (COMPANION / "ClassicSurface.java").read_text(encoding="utf-8")
        update = method(surface, "public void onSurfaceTextureUpdated(")
        self.assertIn("BooleanSupplier inputWindow = Graphics.LOOP.inputWindow(target);", update)
        self.assertIn("playback.activityFrame(target.lease(), inputWindow != null);", update)
        # The isolated device harness compiles the actual ClassicSurface against this peer.
        smoke = ROOT / "experiments/classic-runtime/device-smoke/ClassicHomePlayback.java"
        self.assertIn("void activityFrame(BooleanSupplier window, boolean unmasked)",
                      smoke.read_text(encoding="utf-8"))
        field = "\n".join(next(line for line in playback.splitlines() if marker in line)
                          for marker in ("boolean idleFrameReady", "BooleanSupplier pageIdleWindow",
                                         "Runnable pageOutfitCue;"))
        ctor = method(playback, "private ClassicHomePlayback(")
        input_init = ctor[ctor.index("shake ="):ctor.rindex("}")]
        self.assertIn("create(null, context, surface, timing, l3Activities,", playback)
        self.assertIn("surface.pack().actionTiming(schedule, l3Activities), l3Activities,", playback)
        foreground = (COMPANION / "ClassicForeground.java").read_text(encoding="utf-8")
        self.assertIn("pack.actionTiming(binding.schedule(), binding.l3Activities())", foreground)
        pack = (COMPANION / "ClassicPack.java").read_text(encoding="utf-8")
        night = next(line for line in pack.splitlines() if ".NightHistory night" in line)
        timing = night + "\n" + method(pack, "ClassicActionTiming actionTiming(")
        probe = (PROBE.read_text(encoding="utf-8").replace("// PLAYBACK_FIELD", field)
                 .replace("// PLAYBACK_INPUT_INIT", input_init)
                 .replace("// CLASSIC_PACK_TIMING", timing)
                 .replace("// PLAYBACK_METHODS", "\n".join(method(playback, name) for name in
                          ("boolean usesL3Activities(", "boolean isForegroundPage(", "void activityFrame(",
                           "private boolean recordFirstPageFrame(", "private void presentPageOutfitCue(",
                           "private boolean observesSystemNotices(", "void stopActivities("))))
        with tempfile.TemporaryDirectory() as temp:
            source = Path(temp) / "ClassicHomeReturnOrderProbe.java"
            source.write_text(probe, encoding="utf-8")
            compile_run = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8",
                 "-target", "8", "-Xlint:-options", "-sourcepath", SOURCE, "-d", temp, source],
                capture_output=True, text=True, timeout=30)
            self.assertEqual(compile_run.returncode, 0, compile_run.stderr)
            probe_run = subprocess.run(
                ["java", "-cp", temp, "org.mimikko.launcher.companion.ClassicHomeReturnOrderProbe"],
                capture_output=True, text=True, timeout=30)
            self.assertEqual(probe_run.returncode, 0, probe_run.stderr)
            self.assertIn("M128 night actions:", probe_run.stdout)
            print(probe_run.stdout.strip())
