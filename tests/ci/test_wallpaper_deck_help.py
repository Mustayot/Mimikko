"""Native Wallpaper Settings help must remain independent of deck changes."""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
JAVA = APP / "java/com/android/launcher3"


class WallpaperDeckHelpTest(unittest.TestCase):
    def test_real_deck_header_and_read_only_modal(self):
        source = (JAVA / "WallpaperSlotsActivity.java").read_text(encoding="utf-8")
        self.assertTrue("private void bindDeckHeader(" in source,
                        "M234 has no independent weekly or rotating help controls")

        def method(marker):
            start = source.index(marker)
            return source[start:source.index("\n    }", start) + len("\n    }")]

        deck = method("    private void deck(")
        self.assertLess(deck.index("bindDeckHeader("), deck.index("if (snapshot.mode != mode) return;"))
        methods = "\n".join(method(marker).replace("@Override ", "") for marker in (
            "    private void bindDeckHeader(", "    private void showDeckHelp(",
            "    private void bindOwnedSwitch(", "    private void confirm(AlertDialog choice, Consumer<AlertDialog> action,",
            "    @Override protected void onSaveInstanceState(",
        ))
        methods += "\n" + re.search(r"(?m)^    private boolean ready\(\).*$", source)[0]
        methods += "\n" + next(line for line in source.splitlines() if
                               "void confirm(AlertDialog choice, Consumer<AlertDialog> action) {" in line)
        methods += "\n" + "\n".join(re.findall(
            r"(?m)^    private static final String (?:SETTINGS|INTERRUPTED|SEARCH_STATE) = [^;]+;",
            source))
        fixture = (ROOT / "tests/analysis/WallpaperDeckHelpProbe.java.in").read_text(encoding="utf-8")
        names = sorted(set(re.findall(r"(?<!android\.)R\.string\.(\w+)", methods + fixture)))
        resource = "static class R { static class string { " + " ".join(
            f"static final int {name} = {i};" for i, name in enumerate(names, 1)) + " } }"
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp, "WallpaperDeckHelpProbe.java")
            probe.write_text(fixture.replace("$ACTIVITY", methods).replace("$R", resource), encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-d", tmp, JAVA / "WallpaperSlots.java", JAVA / "WallpaperImageFormat.java", JAVA / "WallpaperSlotStore.java", probe],
                           check=True, timeout=30)
            result = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperDeckHelpProbe", tmp],
                                    capture_output=True, text=True, timeout=30)
            self.assertEqual(0, result.returncode, result.stderr)
            print(result.stdout.rstrip())

    def test_donor_and_maintained_localized_explanations(self):
        donor = ROOT / "reference/source/com/mimikko/wallpaper/activity/WallpaperSettingActivity.java"
        original = donor.read_text(encoding="utf-8")
        for action in ("wallpaper_weekly_tip", "wallpaper_random_tip"):
            self.assertIn(f"lM(getString(bmh.p.{action}))", original)
        c6 = ET.parse(ROOT / "archived/decoded/res/layout/c6.xml")
        ns = "{http://schemas.android.com/apk/res/android}"
        for row in c6.findall(".//RelativeLayout"):
            icon = row.find("ImageView")
            self.assertIsNotNone(icon)
            self.assertEqual(icon.get(ns + "layout_width"), "14.0dip")
            toggle = row.find("com.mimikko.mimikkoui.toolkit.widget.SwitchButton")
            self.assertEqual(toggle.get(ns + "layout_alignParentEnd"), "true")
        for locale, legacy_week, current_week, legacy_cycle, current_cycle in (
            ("values", "midnight", "return to Mimikko Home", "swipe", "opt in"),
            ("values-zh-rCN", "零点", "回到兽耳桌面", "划屏", "单独开启"),
        ):
            with self.subTest(locale=locale):
                entries = {s.attrib["name"]: s.text for s in
                           ET.parse(APP / "res" / locale / "wallpaper_slots.xml").getroot().findall("string")}
                for name in ("weekly_help", "rotating_help", "help_title", "help_done"):
                    self.assertTrue(entries.get("local_wallpaper_" + name))
                self.assertNotEqual(entries["local_wallpaper_weekly_help"], entries["local_wallpaper_rotating_help"])
                week = entries["local_wallpaper_weekly_help_body"]
                cycle = entries["local_wallpaper_rotating_help_body"]
                self.assertIn(legacy_week, week)
                self.assertIn(current_week, week)
                self.assertIn(legacy_cycle, cycle)
                self.assertIn(current_cycle, cycle)
