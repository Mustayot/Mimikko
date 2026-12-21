"""Pinned M207 multiline viewport and exact ordinary Feedback touch callbacks."""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"
ANDROID = "{http://schemas.android.com/apk/res/android}"


class FeedbackTextScrollTest(unittest.TestCase):
    def test_original_bounds_and_native_gesture_owner(self):
        donor = ET.parse(ROOT / "archived/decoded/res/layout/aj.xml")
        edit = donor.find(f".//EditText[@{ANDROID}id='@id/ig']")
        self.assertEqual((edit.get(ANDROID + "layout_height"), edit.get(ANDROID + "inputType")),
                         ("140.0dip", "textMultiLine"))
        source = (JAVA / "FeedbackDraftActivity.java").read_text(encoding="utf-8")
        start = source.index("        text = new EditText(this);")
        field = source[start:source.index("        counter = label(", start)]
        field = field.replace("android.text.InputType.TYPE_CLASS_TEXT", "1")
        field = field.replace("android.text.InputType.TYPE_TEXT_FLAG_MULTI_LINE", "2")
        routes = re.findall(
            r"^    ((?:@Override )?(?:private|public|protected) (?:void|boolean) "
            r"(?:alive|onPause|onWindowFocusChanged|ownEditorTouch|releaseEditorGesture)\(.*?\n    })",
            source, re.M | re.S)
        probe = (ROOT / "tests/analysis/FeedbackTextScrollProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "FeedbackTextScrollProbe.java"
            path.write_text(probe.replace("$FIELD", field).replace("$ROUTES", "\n".join(routes)),
                            encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, path],
                           check=True, timeout=30)
            for mode in ("viewport", "gesture"):
                with self.subTest(mode=mode):
                    subprocess.run(["java", "-cp", tmp, "com.android.launcher3.FeedbackTextScrollProbe", mode], check=True, timeout=30)
