"""Compare a scoped model-space hit snapshot to pinned L3 reference methods."""

import importlib.util
from pathlib import Path
import os
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
SPEC = importlib.util.spec_from_file_location("java_recovery", ROOT / "tools/analysis/java-recovery.py")
recovery = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(recovery)


class ClassicHitRecovery(unittest.TestCase):
    def test_bounds_and_dispatch_checkout(self):
        java = shutil.which("java")
        if not java and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Classic hit probe NOT_RUN: install a JDK 17+")
        ref = ROOT / "reference/source/com/mimikko/live2d"
        bounds = recovery.pinned_method(
            recovery.indexed_text(ref, "framework/c.java"),
            r"^    public boolean a\(String str, float f, float f2\) \{.*?^    \}$",
            "a5bd9acd703554aec70d29791b5c9e61a565ca30c3439551ff7be66eccc4ead7")
        dispatch = recovery.pinned_method(
            recovery.indexed_text(ref, "view/a.java"),
            r"^    private synchronized void a\(Context context, int i, float f, float f2\) \{.*?^    \}$",
            "9c3731f59c3bf67fae8f7edf9ea9d5f70b11ffed3174c3f75da8ec514864aafb")
        # The intermediate model is a double. Pin the Smali backing its ordered scan.
        recovery.pinned_method(
            recovery.indexed_text(ROOT / "archived/decoded/smali_classes3/def", "aud.smali"),
            r"^\.method public y\(FF\)Lcom/mimikko/live2d/framework/a;.*?^\.end method$",
            "887ce7ba2d7a7f19684cec20273b721f86688e50a6b20fc77fd8afd56ce7c8fc")
        template = (ROOT / "tests/analysis/ClassicHitProbe.java.in").read_text(encoding="utf-8")
        app = ROOT / "app/src/main/java/org/mimikko/launcher/companion/ClassicHitAreas.java"
        inputs = {
            "ClassicHitAreas.java": app.read_text(encoding="utf-8"),
            "ClassicHitProbe.java": template.replace("/*BOUNDS*/", bounds).replace(
                "/*DISPATCH*/", dispatch.replace("com.mimikko.live2d.framework.a y =", "Hit y =")),
        }
        with tempfile.TemporaryDirectory(prefix="hit-probe-") as tmp:
            directory = Path(tmp) / "classes"
            self.assertEqual(recovery.compile_probe(java, directory, inputs).returncode, 0)
            result = subprocess.run([java, "-cp", ".", "org.mimikko.launcher.companion.ClassicHitProbe"],
                                    cwd=directory, capture_output=True, timeout=20)
        self.assertEqual(result.returncode, 0, "Classic hit replay diverged")
        self.assertEqual(result.stdout.strip(), b"2160 model-space hits")
