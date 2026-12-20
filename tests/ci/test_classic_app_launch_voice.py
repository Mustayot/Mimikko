"""Exercise the verified, original Home launch path and independent M123 policy."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from test_classic_foreground_input import method

ROOT = Path(__file__).resolve().parents[2]
COMP = ROOT / "app/src/main/java/org/mimikko/launcher/companion"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicAppLaunchVoiceTest(unittest.TestCase):
    def test_accepted_dispatch_for_current_launcher_profile_and_live_home(self):
        texts = {name: (COMP / f"{name}.java").read_text(encoding="utf-8") for name in
                 ("HomeCompanion", "ClassicHomePlayback", "ClassicPerformer", "ClassicVoice",
                  "CompanionVoiceControls")}
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")
        added = "\n".join(line[1:] for line in patch.splitlines() if line.startswith("+"))
        launch = method(added, "if (!org.mimikko.launcher.AppLaunch.start(")
        notify = method(added, "if (v != null && mHomeCompanion != null")
        probe = (ROOT / "tests/analysis/ClassicAppLaunchVoiceProbe.java.in").read_text(encoding="utf-8")
        extracts = {
            "LAUNCH": launch.replace("org.mimikko.launcher.", "").replace("R.string.activity_not_found", "0"),
            "NOTIFY": notify.replace("android.os.Process.", "Process."),
            "HOME": method(texts["HomeCompanion"], "public void onLauncherAppStarted("),
            "PLAYBACK": method(texts["ClassicHomePlayback"], "void appLaunched("),
            "CUE": method(texts["ClassicPerformer"], "boolean appLaunch("),
            "VOICE": method(texts["ClassicVoice"], "static boolean allows("),
            "PREFS": "\n".join(method(texts["CompanionVoiceControls"], name) for name in
                               ("static boolean muted(", "static boolean appVoiceEnabled(")),
        }
        for key, value in extracts.items():
            probe = probe.replace(f"// {key}", value)
        with tempfile.TemporaryDirectory() as temp:
            file = Path(temp) / "ClassicAppLaunchVoiceProbe.java"
            file.write_text(probe, encoding="utf-8")
            run = subprocess.run(["java", file], capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
