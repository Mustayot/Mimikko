"""M143.1 actual first-run binding, scoped staged content and adjacent guide path."""
from pathlib import Path
import os
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher"
RES = ROOT / "app/src/main/res"
DONOR = ROOT / "archived/decoded"
A = "{http://schemas.android.com/apk/res/android}"


class AgreementTest(unittest.TestCase):
    def test_original_reader_stays_local_and_reuses_the_page(self):
        route = (JAVA / "FirstRun.java").read_text()
        reader = route[route.index("    private boolean showAgreement("):route.index("    private Button navigation(")]
        self.assertIn("if (agreementPage == null)", reader)
        self.assertIn("R.layout.guide_agreement_page", reader)
        self.assertIn("R.drawable.guide_disagree", reader)
        self.assertIn("R.drawable.guide_agree", reader)
        load = reader.index('reader.loadUrl("file:///android_asset/agreement.html")')
        for setting in ("setAllowFileAccess(false)", "setAllowContentAccess(false)", "setBlockNetworkLoads(true)"):
            self.assertIn(setting, reader[:load])
        self.assertNotIn("setJavaScriptEnabled(true)", reader)
        self.assertNotIn("addJavascriptInterface", reader)
        self.assertIn("reader.destroy()", reader)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_binding_on_plain_and_private_first_run(self):
        html = (DONOR / "assets/agreement.html").read_text(encoding="utf-8")
        body = ET.fromstring("<body>" + html.split("<body>")[1].split("</body>")[0] + "</body>")
        self.assertEqual({p.tag for p in body}, {"p"})
        self.assertEqual(len(body), 81)
        rows = [p for p in body if "".join(p.itertext()).strip()]
        indices = [i for i, p in enumerate(rows) if p.find("strong") is not None]
        self.assertEqual((len(rows), indices), (74, [2, 5, 15, 18, 27, 58, 63]))
        route = (JAVA / "FirstRun.java").read_text()
        self.assertIn("case AGREEMENT:\n                agreement(body);", route)
        binding = route[route.index("    private void agreement("):route.index("    private void form(")]
        document = (JAVA / "GuideAgreement.java").read_text()
        code = (ROOT / "tests/analysis/GuideAgreementProbe.java.in").read_text().replace("$NATIVE", binding)
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp) / "GuideAgreementProbe.java"
            probe.write_text(code + "\n" + document[document.index("final class GuideAgreement"):])
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, probe,
                            JAVA / "GuidePresenter.java", JAVA / "Preparation.java"], check=True)
            subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.GuideAgreementProbe",
                            str(len(rows)), *map(str, indices)], check=True)

    @unittest.skipUnless(shutil.which("groovy") or os.environ.get("MIMIKKO_TEST_GROOVY_JAR"),
                         "optional local Gradle Groovy runtime required for private generation")
    def test_private_generation_preserves_every_paragraph_and_strong_boundary(self):
        source = (ROOT / "app/guide-scene.gradle").read_text()
        stage = source[source.index("def agreement ="):source.index("android.sourceSets.debug.res")]
        # Execute the production conversion, providing only the same hash-verified private input.
        harness = """
class GradleException extends RuntimeException { GradleException(String message) { super(message) } }
def values = new File(args[0])
def read = { String path, String hash ->
    assert path == 'assets/agreement.html'
    def bytes = new File(args[1]).bytes
    assert java.security.MessageDigest.getInstance('SHA-256').digest(bytes).encodeHex().toString() == hash
    bytes
}
"""
        donor = DONOR / "assets/agreement.html"
        html = donor.read_text(encoding="utf-8").split("<body>")[1].split("</body>")[0]
        body = ET.fromstring("<body>" + html + "</body>")
        rows = [p for p in body if "".join(p.itertext()).strip()]
        jar = os.environ.get("MIMIKKO_TEST_GROOVY_JAR")
        runtime = ["java", "-cp", jar, "groovy.ui.GroovyMain"] if jar else ["groovy"]
        with tempfile.TemporaryDirectory() as tmp:
            script = Path(tmp) / "stage.groovy"
            script.write_text(harness + stage)
            subprocess.run([*runtime, script, tmp, donor], check=True)
            resources = ET.parse(Path(tmp) / "shell_scene.xml").getroot()
            text = resources.find("string-array[@name='shell_original_terms']")
            sections = resources.find("integer-array[@name='shell_terms_sections']")
            self.assertEqual([item.text for item in text], [
                '"' + re.sub(r"[ \t\n\r\f]+", " ", "".join(p.itertext())).strip() + '"' for p in rows])
            self.assertEqual([int(item.text) for item in sections],
                             [i for i, p in enumerate(rows) if p.find("strong") is not None])

    def test_reader_scrollbar_and_ordinary_resource_boundary(self):
        donor = ET.parse(DONOR / "res/layout/er.xml").find(".//WebView")
        reader = ET.parse(RES / "layout/guide_terms_reader.xml").getroot()
        self.assertEqual(reader.tag, "ScrollView")
        for attr in ["scrollbars", "overScrollMode"]:
            self.assertEqual(reader.get(A + attr), donor.get(A + attr))
        self.assertEqual(reader.get(A + "scrollbarSize"), "8dp")
        for key, source in [("Thumb", "p5"), ("Track", "p6")]:
            self.assertEqual(donor.get(A + "scrollbar" + key + "Vertical"), "@drawable/" + source)
            target = reader.get(A + "scrollbar" + key + "Vertical").split("/")[1]
            reference = ET.parse(DONOR / ("res/drawable/" + source + ".xml"))
            actual = ET.parse(RES / ("drawable/" + target + ".xml"))
            self.assertEqual(actual.find("solid").attrib, reference.find("solid").attrib)
            self.assertEqual(actual.find("corners").get(A + "radius"), "1dp")
        ordinary = ET.parse(RES / "values/shell_scene.xml").getroot()
        self.assertEqual(len(ordinary.find("string-array[@name='shell_original_terms']")), 0)
        self.assertEqual(len(ordinary.find("integer-array[@name='shell_terms_sections']")), 0)
        self.assertEqual(ordinary.find("bool[@name='shell_original_scene']").text, "false")
