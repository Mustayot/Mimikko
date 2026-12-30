"""The exact L3-owned order completes once, without lending navigation to a retired window."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
COM = ROOT / "app/src/main/java/org/mimikko/launcher/companion"


@unittest.skipUnless(shutil.which("java"), "Java development runtime required")
class ClassicDressupReturnTest(unittest.TestCase):
    def test_donor_save_finishes_after_optional_cue(self):
        source = (ROOT / "reference/source/com/mimikko/servant/function/appearance/b.java").read_text(
            encoding="utf-8")
        start = source.index("    public void axu()")
        save = source[start:source.index("\n    }", start)]
        self.assertIn("f.ayX().azi()", save)
        self.assertIn("beo.cMY", save)
        self.assertTrue(save.rstrip().endswith("((a.b) this.cWJ).onFinish();"))
        self.assertEqual(save.count("onFinish()"), 2)

    def test_current_order_completes_only_at_its_natural_deadline(self):
        classes = ("ClassicSession", "ClassicPerformer", "ClassicActions", "ClassicActionTiming",
                   "ClassicFrame", "ClassicGesture", "ClassicHitAreas", "ClassicAppearance",
                   "ClassicPower", "ClassicConnectivity", "ClassicPlaybackProof",
                   "ClassicVerifiedFiles", "ClassicVoiceProfile", "ClassicGaze")
        with tempfile.TemporaryDirectory(prefix="mimikko-dressup-") as scratch:
            target = Path(scratch)
            probe = target / "ClassicDressupReturnProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/ClassicDressupReturnProbe.java.in").read_bytes())
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"
            ]
            compiled = subprocess.run(compiler + ["-d", str(target), str(probe)] +
                                      [str(COM / (name + ".java")) for name in classes],
                                      capture_output=True, text=True, timeout=30)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(["java", "-cp", str(target),
                                     "org.mimikko.launcher.companion.ClassicDressupReturnProbe"],
                                    capture_output=True, text=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertIn("10 exact foreground dress-up natural-end controls passed", result.stdout)
            self.assertIn("26 exact automatic-successor navigation controls passed", result.stdout)
            self.assertEqual(result.stdout.count("M128_AUTOMATIC_OUTFIT "), 26)
            for mode in ("battery", "network", "muted", "silent", "repeated", "delayed", "expired", "rejected", "missing", "undrawn-repeated"):
                self.assertIn(f"M128_AUTOMATIC_OUTFIT {mode} returns=1", result.stdout)
            for mode in ("no-dressup", "fallback", "failed-queue", "stale-receipt", "undrawn", "explicit", "tap", "shake", "app",
                         "lost", "replacement", "pause", "release", "inactive", "cancel-completion", "inactive-expired"):
                self.assertIn(f"M128_AUTOMATIC_OUTFIT {mode} returns=0", result.stdout)
            self.assertIn("9 exact queued-main-deadline controls passed", result.stdout)
            self.assertEqual(result.stdout.count("M128_ELAPSED_OUTFIT "), 9)
            for mode in ("dressup-before", "automatic-before", "no-successor", "missing-successor", "undrawn-provisional"):
                self.assertIn(f"M128_ELAPSED_OUTFIT {mode} returns=1", result.stdout)
            for mode in ("dressup-cutoff", "dressup-overdue", "automatic-cutoff", "automatic-overdue"):
                self.assertIn(f"M128_ELAPSED_OUTFIT {mode} returns=0", result.stdout)
            print(result.stdout.strip())
