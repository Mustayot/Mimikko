"""Check actual terminal Guide/profile callbacks with a memory-before-disk preferences double."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class GuideDurableCompletionTest(unittest.TestCase):
    def verify(self, *modes):
        source = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        methods = []
        for signature in ("private void finish()", "private void handoffGuide()", "public void resume()",
                          "private void retryGuideSave()", "private void retireGuideSaveRetry()",
                          "private void pagerDetached(View owner)", "public void dispose()",
                          "private void retireColdPreparation()", "public void retireHomeRoleReminder()"):
            if signature not in source:
                continue
            start = source.index("    " + signature)
            end = source.index("\n    }", start) + len("\n    }")
            methods.append(source[start:end])
        start = source.index("            @Override public void onWindowFocusChanged(boolean focused)")
        end = source.index("\n            }", start) + len("\n            }")
        window_focus = source[start:end]
        pref, host = (ROOT / "tests/analysis/GuideDurableCompletionProbe.java.in").read_text().split("// HOST")
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            prefs = work / "SharedPreferences.java"
            prefs.write_text(pref)
            probe = work / "GuideDurableCompletionProbe.java"
            probe.write_text(host.replace("$ACTUAL", "\n".join(methods)).replace("$FOCUS", window_focus))
            sources = (JAVA / f"{name}.java" for name in ("GuideProfile", "GuidePresenter", "LauncherInfo", "Preparation"))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work, prefs, probe,
                            *sources], check=True, timeout=30)
            subprocess.run(["java", "-cp", work, "org.mimikko.launcher.GuideDurableCompletionProbe", *modes],
                           check=True, timeout=30)

    def test_failed_guide_commit_cannot_enter_preparation(self):
        self.verify("failure")

    def test_failure_preserves_cold_and_foreground_boundary(self):
        self.verify("paused", "rollback-error")

    def test_failure_waits_for_this_resumed_showing_focused_guide(self):
        self.verify("covered", "resume-before-focus", "focus-before-resume", "hidden")

    def test_replaced_or_retired_surface_never_presents_prior_failure(self):
        self.verify("dismissed", "detached", "replaced-dialog", "replaced-pager", "disposed",
                    "late-focus", "replaced-during-write")

    def test_success_still_commits_once_then_foreground_handoff(self):
        self.verify("normal")
