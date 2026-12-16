"""Configuration and host journey checks for the private Photo activity."""

from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
ANDROID = "{http://schemas.android.com/apk/res/android}"
PHOTO = "com.android.launcher3.PhotoActivity"
ORIGINAL = (
    "com.mimikko.mimikkoui.photo_process.album.ui.CameraActivity",
    "com.mimikko.mimikkoui.photo_process.durban.DurbanActivity",
)


def activity(manifest, name):
    matches = [node for node in ET.parse(ROOT / manifest).findall("application/activity")
               if node.get(ANDROID + "name") == name]
    if len(matches) != 1:
        raise ValueError("Missing or duplicate photo activity")
    return matches[0]


class PhotoSessionTest(unittest.TestCase):
    def test_local_session_handles_only_the_original_declared_changes(self):
        for name in ORIGINAL + (PHOTO,):
            with self.subTest(activity=name):
                manifest = ("app/src/main/AndroidManifest.xml" if name == PHOTO
                            else "archived/decoded/AndroidManifest.xml")
                row = activity(manifest, name)
                self.assertEqual(row.get(ANDROID + "screenOrientation"), "portrait")
                self.assertEqual(set(row.get(ANDROID + "configChanges", "").split("|")),
                                 {"keyboardHidden", "orientation", "screenSize"})
                if name == PHOTO:
                    self.assertEqual(row.get(ANDROID + "exported"), "false")
                    self.assertEqual(len(row.findall("intent-filter")), 0)


    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_exact_chooser_confirmation_and_copy_routes(self):
        java = ROOT / "app/src/main/java/com/android/launcher3"
        source = (java / "PhotoActivity.java").read_text(encoding="utf-8")
        tools = (java / "DesktopTools.java").read_text(encoding="utf-8")
        def method(text, name):
            start = re.search(rf"^    (?:@Override )?(?:private |protected )?(?:static )?\w+ {name}\(",
                              text, re.M)
            self.assertIsNotNone(start, name)
            end = text.index("\n    }", start.end()) + len("\n    }")
            return text[start.start():end]
        methods = "\n\n".join(method(source, n) for n in
                    ("start", "onActivityResult", "selectedUri", "review", "display"))
        external = method(tools, "external")
        names = sorted(set(re.findall(r"(?<!android\.)R\.string\.(\w+)", methods)))
        values = " ".join(f"static final int {n}={i};" for i, n in enumerate(names, 1))
        code = (ROOT / "tests/analysis/PhotoJourneyProbe.java.in").read_text(encoding="utf-8")
        code = code.replace("$STUDIO", methods).replace("$EXTERNAL", external)
        code = code.replace("$RESOURCES", "static class R { static class string { " + values + " } }")
        with tempfile.TemporaryDirectory() as d:
            probe = Path(d) / "PhotoJourneyProbe.java"
            probe.write_text(code, encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            compiled = subprocess.run(compiler + ["-d", d, probe, java / "PhotoSession.java"],
                                      capture_output=True, text=True)
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            result = subprocess.run(["java", "-cp", d, "com.android.launcher3.PhotoJourneyProbe"],
                                    capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("Photo selection:", result.stdout)


if __name__ == "__main__":
    unittest.main()
