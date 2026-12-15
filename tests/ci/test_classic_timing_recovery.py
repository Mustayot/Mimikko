"""Compare L3 character time-code and idle selection with deterministic clocks."""

import importlib.util
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
SPEC = importlib.util.spec_from_file_location("java_recovery", ROOT / "tools/analysis/java-recovery.py")
recovery = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(recovery)


class ClassicTimingRecovery(unittest.TestCase):
    def test_idle_journey_and_time_samples(self):
        java = shutil.which("java")
        if not java and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Classic timing probe NOT_RUN: install a JDK 17+")
        root = ROOT / "reference/source/com/mimikko"
        finder = recovery.indexed_text(root, "mimikkoui/servant_library/utils/d.java")
        sleep = recovery.pinned_method(
            finder, r"^    public static boolean asF\(\) \{.*?^    \}$",
            "eff762bd6f0427fc4d86d56df66061f8490c699e08094ccaa5aa46ea57ae7e96")
        code = recovery.pinned_method(
            finder, r"^    public static String fE\(Context context\) \{.*?^    \}$",
            "8e7de32a4896c99c730732ea53907feddf9e52ef74d95480e6ca7136b3bf2ac5")
        idle = recovery.pinned_method(
            recovery.indexed_text(root, "servant/service/ServantControllerService.java"),
            r"^    public synchronized void ayw\(\) \{.*?^    \}$",
            "fce942156e1fea09fadadd7fc85c8aca432d1b59f9bf036722220dc49aa788b1")
        template = (ROOT / "tests/analysis/ClassicTimingProbe.java.in").read_text(encoding="utf-8")
        inputs = {
            "ClassicActionTiming.java": (ROOT / "app/src/main/java/org/mimikko/launcher/companion/ClassicActionTiming.java").read_text(
                encoding="utf-8"),
            "ClassicTimingProbe.java": template.replace("/*SLEEP*/", sleep).replace(
                "/*CODE*/", code).replace("/*IDLE*/", idle),
        }
        with tempfile.TemporaryDirectory(prefix="timing-probe-") as tmp:
            directory = Path(tmp) / "classes"
            self.assertEqual(recovery.compile_probe(java, directory, inputs).returncode, 0)
            result = subprocess.run([java, "-cp", ".", "org.mimikko.launcher.companion.ClassicTimingProbe"],
                                    cwd=directory, capture_output=True, timeout=20)
        self.assertEqual(result.returncode, 0, "Classic timing replay diverged")
        self.assertEqual(result.stdout.strip(), b"7200 time samples; 12 idle transitions")
