"""Check the provisional P6 catalog against its committed L3 identity inputs."""

from pathlib import Path
import re
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
BASE = ROOT / "archived/decoded"
SUB = BASE / "smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut"
SOURCE = ROOT / "app/src/main/java/com/android/launcher3/ShortcutPresets.java"
ATTR = "{http://schemas.android.com/apk/res-auto}"


class ShortcutPresetCatalogTests(unittest.TestCase):
    def test_presets_preserve_unit_span_aliases_and_exact_fixed_broadcast(self):
        source = SOURCE.read_text(encoding="utf-8")
        rows = ET.parse(BASE / "res/xml/y.xml").getroot()
        expected = {}
        for row in rows:
            identity = row.get(ATTR + "ta")
            packages = row.get(ATTR + "te")
            span = row.get(ATTR + "tf")
            route = row.get(ATTR + "td")
            if packages and span == "1" and not route:
                expected[identity] = ",".join(package.strip() for package in packages.split(","))
        actual = re.findall(r'app\(catalog, "([A-Za-z0-9_]+)", "([A-Za-z0-9_.,]+)"\);', source)
        self.assertEqual(len(expected), 54)
        self.assertEqual(len(actual), len(expected))
        self.assertEqual(len(actual), len(set(actual)))
        self.assertEqual(dict(actual), expected)

        local = dict(re.findall(r'local\(catalog, "([A-Za-z0-9_]+)", Local\.([A-Z_]+)\);', source))
        self.assertEqual(local, {
            "today_bangumi": "TODAY_BANGUMI",
            "shouer_broadcast": "BROADCAST",
            "wallpaper": "WALLPAPER",
            "schedule": "TASKS",
            "bangumi": "BANGUMI",
            "eyeshield": "EYE_COMFORT",
            "shouer_settings": "DESKTOP_SETTINGS",
            "my_servant": "MY_ASSISTANT",
        })
        admitted = set(expected) | set(local)
        source_order = [row.get(ATTR + "ta") for row in rows if row.get(ATTR + "ta") in admitted]
        picker_order = re.findall(r'(?:local|app)\(catalog, "([A-Za-z0-9_]+)"', source)
        self.assertEqual(picker_order, source_order)
        original_local = {row.get(ATTR + "ta"): row.get(ATTR + "td") for row in rows}
        self.assertEqual(original_local["bangumi"], r"\@Router=/bangumi/main")
        wallpaper = next(row for row in rows if row.get(ATTR + "ta") == "wallpaper")
        self.assertEqual(original_local["wallpaper"], r"\@Router=/wallpaper/main")
        self.assertEqual(wallpaper.get(ATTR + "tf"), "1")
        self.assertIsNone(wallpaper.get(ATTR + "te"))
        self.assertTrue(original_local["schedule"].endswith("=/schedule/alltasks"))
        self.assertTrue(original_local["shouer_settings"].endswith("=/launcher_settings/main"))
        self.assertTrue(original_local["eyeshield"].endswith("=/eys_shield/settings"))
        assistant = next(row for row in rows if row.get(ATTR + "ta") == "my_servant")
        self.assertTrue(original_local["my_servant"].endswith("=/servant/my"))
        self.assertEqual(assistant.get(ATTR + "tf"), "1")
        self.assertIsNone(assistant.get(ATTR + "te"))
        today = next(row for row in rows if row.get(ATTR + "ta") == "today_bangumi")
        self.assertEqual(today.get(ATTR + "td"), original_local["bangumi"])
        self.assertEqual(today.get(ATTR + "tf"), "2")
        broadcast = next(row for row in rows if row.get(ATTR + "ta") == "shouer_broadcast")
        self.assertEqual(broadcast.get(ATTR + "tf"), "2")
        destination = (SOURCE.with_name("ShortcutBroadcast.java")).read_text()
        self.assertIn(f'PROFILE = "{broadcast.get(ATTR + "td")}";', destination)
        self.assertIn(f'CLIENT = "{broadcast.get(ATTR + "te")}";', destination)
        fixed = re.findall(r'https?://[^"]+', destination)
        self.assertEqual(fixed, [broadcast.get(ATTR + "td")])
        self.assertIn("CATEGORY_BROWSABLE", destination)
        values = ROOT / "app/src/main/res"
        for locale, label in (("values", "Mimikko Broadcast"), ("values-zh-rCN", "兽耳放送")):
            tree = ET.parse(values / locale / "shortcut_pool.xml")
            self.assertEqual(tree.find("./string[@name='shortcut_pool_broadcast']").text, label)

    def test_stock_sequence_matches_recovery_source_order(self):
        archive = (SUB / "e.smali").read_text(encoding="utf-8")
        source = SOURCE.read_text(encoding="utf-8")
        historical = re.search(r'const-string p1, "(today_bangumi,[A-Za-z0-9_,]+)"', archive)
        candidate = re.search(r'L3_DEFAULTS = \{(.*?)\};', source, re.S)
        self.assertIsNotNone(historical)
        self.assertIsNotNone(candidate)
        self.assertEqual(historical[1].split(","), re.findall(r'"([A-Za-z0-9_]+)"', candidate[1]))


if __name__ == "__main__":
    unittest.main()
