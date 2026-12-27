"""Check exact New shortcut editor and native edit animation callbacks on host view doubles."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"
VIEW = "{http://schemas.android.com/apk/res/android}"


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + 6]


class ShortcutEditMotionTest(unittest.TestCase):
    def test_exact_source_rotation(self):
        donor = ET.parse(ROOT / "archived/decoded/res/anim/ai.xml").getroot()
        current = ET.parse(ROOT / "app/src/main/res/anim/shortcut_edit_shake.xml").getroot()
        self.assertEqual((donor.tag, donor.attrib), (current.tag, current.attrib))
        self.assertEqual(current.get(VIEW + "repeatCount"), "infinite")
        self.assertEqual(current.get(VIEW + "repeatMode"), "reverse")

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_edit_owner_and_motion(self):
        editor = (JAVA / "HomeShortcutEditor.java").read_text(encoding="utf-8")
        owner = JAVA / "ShortcutEditMotion.java"
        fixture = (ROOT / "tests/analysis/ShortcutEditMotionProbe.java.in").read_text(encoding="utf-8")
        methods = "\n".join(method(editor, signature) for signature in (
            "private boolean active()", "boolean beforeTouch(MotionEvent event)",
            "void afterTouch(MotionEvent event)"))
        init = re.search(r"(?m)^        editMotion = [^;]+;", editor)
        if owner.exists():
            self.assertIsNotNone(init)
            self.assertIn("editMotion.close();", method(editor, "void close()"))
            self.assertIn("editMotion.suspend();", method(editor, "private void openDraft("))
            self.assertIn("editMotion.suspend();", method(editor, "private void openSettings()"))
            actual = owner.read_text(encoding="utf-8")
            methods += "\n" + method(editor, "private boolean canAnimateEdit()")
            motion = actual[actual.index("final class ShortcutEditMotion"):].replace("final class", "static final class", 1)
        else:
            # Execute the unchanged editor before the motion owner existed. The
            # first assertion detects missing behavior, not a compilation error.
            motion = "static final class ShortcutEditMotion { void close() {} }"
        fixture = fixture.replace("$EDITOR_METHODS", methods).replace("$MOTION", motion)
        fixture = fixture.replace("$EDITOR_INIT", init.group() if init else "editMotion = null;")
        with tempfile.TemporaryDirectory(prefix="shortcut-edit-motion-") as temp:
            path = Path(temp) / "ShortcutEditMotionProbe.java"
            path.write_text(fixture, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-d", temp, str(path)], check=True, timeout=30)
            subprocess.run(["java", "-cp", temp, "ShortcutEditMotionProbe"], check=True, timeout=20)
