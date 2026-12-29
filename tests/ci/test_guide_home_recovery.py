"""Run the M143 request/return callbacks with recording dialog and platform doubles."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
JAVA = APP / "java/org/mimikko/launcher"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class FirstRunHomeRecoveryTest(unittest.TestCase):
    def test_request_retry_skip_and_real_role_sample(self):
        text = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        parts = []
        for name in ("onActivityResult", "closeHomeRecovery", "recoverHomeChoice",
                     "ownsHomeRecovery", "ownsGuideControl", "commitBirthdayInput",
                     "advance", "navigation"):
            start = re.search(rf"^    (?:public|private) (?:void|boolean|Button) {name}\(", text, re.M).start()
            end = text.index("\n    }", start) + len("\n    }")
            parts.append(text[start:end])
        self.assertIn("guide.draft(homeRecovery == null)", text)
        self.assertLess(text.index("closeHomeRecovery();", text.index("public void dispose()")),
                        text.index("dialog.dismiss();", text.index("public void dispose()")))
        resource_names = sorted(set(re.findall(r"R\.string\.(\w+)", "\n".join(parts))))
        for locale in ("values", "values-zh-rCN"):
            xml = ET.parse(APP / "res" / locale / "guide_home_recovery.xml")
            self.assertEqual({n.get("name") for n in xml.getroot()},
                             {n for n in resource_names if n.startswith("guide_home_recovery_")})
        stub = (ROOT / "tests/analysis/GuideHomeRecoveryProbe.java.in").read_text(encoding="utf-8")
        choice = (JAVA / "HomeChoice.java").read_text(encoding="utf-8")
        stub = stub.replace("$CHOICE", choice[choice.index("public final class HomeChoice"):].replace(
            "public final class HomeChoice", "static final class HomeChoice", 1))
        resources = "\n".join(f"static final int {name} = {i};" for i, name in enumerate(resource_names, 1))
        stub = stub.replace("$METHODS", "\n\n".join(parts)).replace("$STRINGS", resources)
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "GuideHomeRecoveryProbe.java"
            probe.write_text(stub, encoding="utf-8")
            android_r = Path(temp) / "R.java"
            android_r.write_text("package android; public class R { public static class attr {"
                                 "public static final int state_enabled = 1; }}", encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options", "-d", temp,
                            str(probe), str(android_r), str(JAVA / "GuidePresenter.java"),
                            str(JAVA / "Preparation.java"), str(JAVA / "GuideClickGate.java")],
                           check=True, timeout=30)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.GuideHomeRecoveryProbe"],
                           check=True, timeout=30)
