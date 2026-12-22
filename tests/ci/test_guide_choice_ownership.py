"""Run the production Career/Default radio listeners through the ordinary guide journey."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class GuideChoiceOwnership(unittest.TestCase):
    def test_stale_radio_delivery_cannot_change_confirmed_profile(self):
        source = (JAVA / "FirstRun.java").read_text()
        start = source.index("        group.check(group.getChildAt(selected).getId());")
        end = source.index("        form(body, label, detail, group, outside);", start)
        fixture = (ROOT / "tests/analysis/GuideChoiceProbe.java.in").read_text()
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp, "GuideChoiceProbe.java")
            path.write_text(fixture.replace("$BIND", source[start:end]))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temp,
                            str(path), *(str(JAVA / f) for f in
                            ("GuidePresenter.java", "GuideViewport.java", "Preparation.java"))],
                           check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.GuideChoiceProbe"],
                           check=True)
