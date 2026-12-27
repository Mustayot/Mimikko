"""Exercise the production cold M56/M144 callbacks and typed local receipt."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ColdGuideReceiptTest(unittest.TestCase):
    def test_cold_receipt_still_requires_new_original_readiness(self):
        source = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        self.assertIn("} else beginColdPreparation();", source)
        methods = []
        self.assertIn("coldPreparationFocusChanged(this, focused);", source)
        self.assertIn("onViewDetachedFromWindow(View view) { pagerDetached(view); }", source)
        for signature in (
            "void beginColdPreparation", "void prepare", "void preparationAction", "void showPreparation",
            "void pause", "boolean ownsColdPreparationWindow", "void coldPreparationFocusChanged",
            "boolean finishColdPreparation", "void retireColdPreparation", "void pagerDetached", "void retireGuideSaveRetry",
        ):
            start = source.index(f"    private {signature}(")
            end = source.index("\n    }", start) + len("\n    }")
            methods.append(source[start:end])
        harness = (ROOT / "tests/analysis/ColdGuideReceiptProbe.java.in").read_text(encoding="utf-8")
        raw, fixture = harness.split("// HOST AND PRODUCTION")
        with tempfile.TemporaryDirectory() as work:
            root = Path(work)
            prefs = root / "SharedPreferences.java"
            prefs.write_text(raw, encoding="utf-8")
            probe = root / "ColdGuideReceiptProbe.java"
            probe.write_text(fixture.replace("$ACTUAL", "\n".join(methods)), encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            compiled = subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                                      "-d", work, prefs, probe] + [JAVA / name for name in (
                "GuideProfile.java", "Preparation.java", "GuidePresenter.java", "GuideClickGate.java")],
                capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(["java", "-cp", work, "org.mimikko.launcher.ColdGuideReceiptProbe"],
                                    capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("Cold Guide receipt:", result.stdout)
