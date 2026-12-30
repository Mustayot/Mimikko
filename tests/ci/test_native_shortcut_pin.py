"""M115: exact private system confirmation routes and native shortcut ownership."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app"
MANIFEST = APP / "src/main/AndroidManifest.xml"
ANDROID = "{http://schemas.android.com/apk/res/android}"
CONFIRM_SHORTCUT = "android.content.pm.action.CONFIRM_PIN_SHORTCUT"
CONFIRM_WIDGET = "android.content.pm.action.CONFIRM_PIN_APPWIDGET"
OWNER = "com.android.launcher3.dragndrop.ClassicShortcutPinActivity"
WIDGET_OWNER = "com.android.launcher3.dragndrop.ClassicWidgetPinActivity"


class NativeShortcutPinTest(unittest.TestCase):
    def test_manifest_routes_exact_native_confirmation_owners(self):
        activities = ET.parse(MANIFEST).getroot().findall("application/activity")
        hits = [(act.attrib[ANDROID + "name"], action.attrib[ANDROID + "name"])
                for act in activities for action in act.findall("intent-filter/action")
                if action.attrib[ANDROID + "name"] in (CONFIRM_SHORTCUT, CONFIRM_WIDGET)]
        self.assertEqual(hits, [(OWNER, CONFIRM_SHORTCUT), (WIDGET_OWNER, CONFIRM_WIDGET)])
        owner = next(act for act in activities if act.attrib[ANDROID + "name"] == OWNER)
        self.assertEqual(owner.get(ANDROID + "exported"), "false")
        self.assertEqual(owner.get(ANDROID + "taskAffinity"), "${applicationId}.shortcut_confirmation")
        self.assertIsNone(owner.get(ANDROID + "permission"))
        self.assertEqual(owner.get(ANDROID + "excludeFromRecents"), "true")
        self.assertNotEqual(owner.get(ANDROID + "directBootAware"), "true")
        widget = next(act for act in activities if act.attrib[ANDROID + "name"] == WIDGET_OWNER)
        self.assertEqual(widget.get(ANDROID + "exported"), "false")
        self.assertEqual(widget.get(ANDROID + "taskAffinity"), "${applicationId}.widget_confirmation")
        self.assertIsNone(widget.get(ANDROID + "permission"))
        self.assertEqual(widget.get(ANDROID + "excludeFromRecents"), "true")
        self.assertNotEqual(widget.get(ANDROID + "directBootAware"), "true")
        self.assertEqual(len(widget.findall("intent-filter")), 1)
        self.assertEqual(len(widget.find("intent-filter")), 1)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_native_confirmation_and_accepted_placement(self):
        path = APP / "src/main/java" / Path(*OWNER.split(".")).with_suffix(".java")
        if not path.is_file():
            self.fail("system shortcut confirmation owner is not implemented")
        code = path.read_text(encoding="utf-8")
        probe = (ROOT / "tests/analysis/NativeShortcutPinProbe.java.in").read_text(encoding="utf-8")
        # The host peer must accept the same owner type as the real platform gate.
        home = (APP / "src/main/java/org/mimikko/launcher/HomeChoice.java").read_text(encoding="utf-8")
        owner, = re.findall(r"\bpublic static boolean held\((\w+) \w+\)", home)
        probe = probe.replace("$HOME_ROLE_OWNER", owner)
        probe = probe.replace("$OWNER", "static " + code[code.index("public final class "):])
        fields = sorted(set(re.findall(r"(?<!android\.)R\.(\w+)\.(\w+)", probe)))
        declarations = []
        for kind in sorted({k for k, _ in fields}):
            declarations.append("static class " + kind + " { " + " ".join(
                f"static final int {name}={i};" for i, (key, name) in enumerate(fields, 1)
                if key == kind) + " }")
        with tempfile.TemporaryDirectory() as tmp:
            java = Path(tmp) / "NativeShortcutPinProbe.java"
            java.write_text(probe.replace("$R_FIELDS", "\n".join(declarations)), encoding="utf-8")
            subprocess.run(["java", str(java)], check=True, timeout=45)
