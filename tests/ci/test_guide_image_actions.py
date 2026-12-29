"""Exercise the native original-image routes and the public pager accessibility dispatch."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher"

class GuideImageActions(unittest.TestCase):
    def test_localized_distinct_actions(self):
        keys = ("guide_terms_agree_action", "guide_terms_disagree_action", "guide_next", "guide_back",
                "guide_finish_setup", "guide_review_choices", "guide_home_without_agreeing")
        for directory in ("values", "values-zh-rCN"):
            strings = ET.parse(ROOT / "app/src/main/res" / directory / "strings.xml")
            labels = [strings.find(f"string[@name='{key}']").text for key in keys]
            self.assertEqual(len(set(labels)), len(keys))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_native_click_reading_and_decline(self):
        source = (JAVA / "FirstRun.java").read_text()
        image = (JAVA / "GuideImageAction.java").read_text()
        template = (ROOT / "tests/analysis/GuideImageExitProbe.java.in").read_text()
        start = source.index("    private void bindImageControl(")
        end = source.index("    // AgreementFragment", start)
        pager = source[source.index("    private final class GuidePager"):source.index("    private void beginColdPreparation")]
        nav = source[source.index("    private Button navigation("):source.index("    private int hitPadding(")]
        probe = template.replace("$NATIVE", source[start:end]).replace("$PAGER", pager).replace(
            "$NAVIGATION", nav).replace("$IMAGE", "static " + image[image.index("final class GuideImageAction"):])
        for binding in ("bindImageControl(back, true, R.drawable.guide_disagree, binding)",
                        "bindImageControl(forward, false, R.drawable.guide_agree, binding)"):
            self.assertIn(binding, source)
        self.assertIn("enterViewport();\n        bindOfflineExit();", source)
        dispose = source[source.index("    public void dispose()"):source.index("    private void closeSky()")]
        self.assertIn("guide.dispose();", dispose)
        self.assertIn("callbacks.removeCallbacksAndMessages(null);", dispose)
        for side_effect in ("profile.", "source.prepare(", "HomeChoice.open(", "recordPackage("):
            self.assertNotIn(side_effect, dispose)
        with tempfile.TemporaryDirectory() as tmp:
            f = Path(tmp) / "GuideImageExitProbe.java"
            f.write_text(probe)
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, str(f),
                *(str(JAVA / (name + ".java")) for name in
                  ("GuidePresenter", "GuideClickGate", "GuideViewport", "Preparation"))], check=True)
            subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.GuideImageExitProbe"], check=True)
