"""Replay M150's real Home prompt callbacks with a disposable role and persistent preference double."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"
RES = ROOT / "app/src/main/res"
ANDROID = "{http://schemas.android.com/apk/res/android}"


class DefaultHomeNoticeTest(unittest.TestCase):
    def test_m150_mount_and_header_are_separate_from_child_rows(self):
        tools = (JAVA / "DesktopTools.java").read_text(encoding="utf-8")
        root = tools.split("if (!localTools && !snapshotPanel) {")[1].split("return;")[0]
        self.assertIn("new DefaultHomeNotice(this,", root)
        self.assertIn("openSetting(LauncherSettingsMenu.Action.DEFAULT_HOME)", root)
        resume = tools.split("void onResume() {")[1].split("\n    }")[0]
        self.assertIn("if (homeNotice != null) homeNotice.refresh();", resume)
        shell = ET.parse(RES / "layout/launcher_settings_shell.xml").getroot()
        self.assertEqual([x.tag for x in shell], ["FrameLayout", "ViewStub", "FrameLayout"])
        self.assertEqual([child.tag for child in shell[2]], ["ScrollView"])
        self.assertEqual(shell[2][0].get(ANDROID + "id"), "@id/launcher_settings_scroll_area")
        self.assertEqual(shell[1].get(ANDROID + "layout"), "@layout/launcher_home_notice")
        header = ET.parse(RES / "layout/launcher_home_notice.xml").getroot()
        self.assertEqual([x.get(ANDROID + "id") for x in header],
                         ["@+id/launcher_home_notice_open", "@+id/launcher_home_notice_close"])
        archive = ROOT / "archived/decoded/res"
        original = ET.parse(archive / "layout/g5.xml").getroot()
        self.assertEqual(header.get(ANDROID + "background").lower(),
                         "#" + original.get(ANDROID + "background")[-6:].lower())
        zh = ET.parse(RES / "values-zh-rCN/launcher_settings.xml")
        strings = ET.parse(archive / "values/strings.xml")
        for key, old in (("title", "pj"), ("summary", "pi")):
            self.assertEqual(zh.findtext(f"string[@name='launcher_home_notice_{key}']"),
                             strings.findtext(f"string[@name='{old}']"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_role_return_close_and_reentry(self):
        code = (JAVA / "DefaultHomeNotice.java").read_text(encoding="utf-8")
        controller = code[code.index("final class DefaultHomeNotice"):]
        probe = (ROOT / "tests/analysis/DefaultHomeNoticeProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as temp:
            source = Path(temp) / "DefaultHomeNoticeProbe.java"
            source.write_text(probe.replace("$CONTROLLER", controller), encoding="utf-8")
            subprocess.run(["java", str(source)], check=True, timeout=30)
