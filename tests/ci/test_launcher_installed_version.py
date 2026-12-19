"""M150: own-package version information is passive and separate from App info and About."""
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"
RES = ROOT / "app/src/main/res"
ANDROID = "{http://schemas.android.com/apk/res/android}"


class LauncherInstalledVersionTest(unittest.TestCase):
    def test_app_section_places_version_after_its_existing_actions(self):
        source = (JAVA / "LauncherSettingsMenu.java").read_text(encoding="utf-8")
        self.assertIn("if (section == Section.APP) addInstalledVersion(context, inflater, body);", source)
        self.assertLess(source.index("APP_INFO(Section.APP"), source.index("ABOUT(Section.APP"))
        self.assertLess(source.index("add(body, row, section == Section.FOOTER);"),
                        source.index("if (section == Section.APP) addInstalledVersion"))
        self.assertNotIn("CURRENT_VERSION(Section.APP", source)
        owner = (JAVA / "DesktopTools.java").read_text(encoding="utf-8")
        self.assertIn("LauncherSettingsMenu.bind(this, body, this::openSetting)", owner)
        self.assertIn("Settings.ACTION_APPLICATION_DETAILS_SETTINGS", owner)
        self.assertIn("case ABOUT:\n                openPanel(ABOUT);", owner)

    def test_version_row_is_readable_but_not_an_action(self):
        row = ET.parse(RES / "layout/launcher_setting_version.xml").getroot()
        self.assertEqual(row.attrib[ANDROID + "clickable"], "false")
        self.assertEqual(row.attrib[ANDROID + "focusable"], "false")
        self.assertEqual(row.attrib[ANDROID + "importantForAccessibility"], "yes")
        self.assertEqual([view.tag for view in row], ["TextView", "TextView"])
        for folder, label, summary in (("values", "Current version", "Version %1$s"),
                                       ("values-zh-rCN", "当前版本号", "版本 %1$s")):
            root = ET.parse(RES / folder / "launcher_settings.xml")
            self.assertEqual(root.findtext("string[@name='launcher_settings_current_version']"), label)
            self.assertEqual(root.findtext("string[@name='launcher_settings_version_value']"), summary)
            self.assertTrue(root.findtext("string[@name='launcher_settings_version_unavailable']"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_binding_reads_only_own_package_and_handles_unavailability(self):
        s = (JAVA / "LauncherSettingsMenu.java").read_text(encoding="utf-8")

        def extract(signature):
            start = s.index(signature)
            return s[start:s.index("\n    }", start) + len("\n    }")]

        code = "\n".join(extract(name) for name in (
            "    private static void addInstalledVersion(",
            "    private static String installedVersionName(",
        ))
        template = (ROOT / "tests/analysis/LauncherInstalledVersionProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "LauncherInstalledVersionProbe.java"
            path.write_text(template.replace("$ROWS", code), encoding="utf-8")
            run = subprocess.run(["java", str(path)], text=True, capture_output=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("6 installed-version controls passed", run.stdout)
