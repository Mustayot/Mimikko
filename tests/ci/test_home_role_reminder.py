"""Drive the actual prepared-Home gate and the donor's daily reminder controls."""
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher"
FIXTURE = ROOT / "tests/analysis/HomeRoleReminderProbe.java.in"


def method(source, declaration):
    start = source.index("    " + declaration + "(")
    return source[start:source.index("\n    }", start) + len("\n    }")]


class HomeRoleReminderTest(unittest.TestCase):
    def test_prepared_home_window_and_explicit_set(self):
        code = (SOURCE / "HomeRoleReminder.java").read_text()
        guide = (SOURCE / "FirstRun.java").read_text()
        fixture = FIXTURE.read_text().replace("$REMINDER", "static " + code[code.index("final class "):])
        fixture = fixture.replace("$GUIDE", "\n".join(method(guide, name)
                                  for name in ("public void offerHomeRoleReminder", "public void retireHomeRoleReminder",
                                               "private boolean preparedHomeForRoleReminder")))
        with TemporaryDirectory(prefix="mimikko-home-role-") as directory:
            file = Path(directory, "HomeRoleReminderProbe.java")
            file.write_text(fixture)
            subprocess.run(["java", str(file)], check=True, timeout=30)
            for action in ("Set", "Never", "Help", "Back"):
                with self.subTest(action=action):
                    subprocess.run(["java", str(file), action], check=True, timeout=30)


    def test_single_layout_has_original_actions_and_separate_topics(self):
        res = ROOT / "app/src/main/res"
        tree = ET.parse(res / "layout/home_role_reminder.xml")
        android = "{http://schemas.android.com/apk/res/android}"
        actions = [button.attrib[android + "id"] for button in tree.iter("Button")]
        self.assertEqual(["@+id/home_role_set", "@+id/home_role_never", "@+id/home_role_help"], actions)
        for language in ("values", "values-zh-rCN"):
            resources = ET.parse(res / language / "launcher_settings.xml")
            strings = {node.attrib["name"]: node.text for node in resources.iter("string")}
            for action in ("home_role_set", "home_role_never", "home_role_help"):
                self.assertTrue(strings.get(action))
        help_source = (ROOT / "app/src/main/java/com/android/launcher3/LauncherHelpActivity.java").read_text()
        self.assertIn("return open(owner, DEFAULT);", help_source)
        self.assertIn("showTopic(saved == null ? getIntent().getIntExtra(TOPIC, INDEX)", help_source)


if __name__ == "__main__":
    unittest.main()
