"""Original M235 to local M233/M231 search without providers or wallpaper effects."""
import re
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java"
DONOR = ROOT / "reference/source/com/mimikko/wallpaper/activity"


class WallpaperSearchRoute(unittest.TestCase):
    def test_search_is_reachable_from_original_wallpaper_entry(self):
        original = (DONOR / "WallpaperMainActivity.java").read_text()
        self.assertIn('eA("/wallpaper/search").cn(this)', original)
        self.assertIn('eA("/wallpaper/setting").cn(this)', original)
        search = (DONOR / "WallpaperSearchActivity.java").read_text()
        self.assertIn('eA("/wallpaper/searchresult").Q("keyword", str)', search)
        self.assertIn("this.ciP.setText", search)
        current = (APP / "com/android/launcher3/WallpaperSlotsActivity.java").read_text()
        self.assertIn("R.string.discover_search_wallpapers, this::openSearch", current,
                      "P6/P9's maintained Wallpaper entry is missing the original Search action")
        self.assertIn("R.string.local_wallpaper_settings", current)

    def test_services_task_is_private_and_not_shared_with_home_or_settings(self):
        android = "{http://schemas.android.com/apk/res/android}"
        nodes = ET.parse(ROOT / "app/src/main/AndroidManifest.xml").findall("./application/*")
        target = [n for n in nodes if n.get(android + "name") ==
                  "com.android.launcher3.ServiceWallpaperActivity"]
        self.assertEqual(len(target), 1)
        self.assertEqual(target[0].get(android + "exported"), "false")
        self.assertEqual(list(target[0]), [])
        self.assertEqual([n for n in nodes if n.get(android + "taskAffinity") ==
                          "${applicationId}.service_wallpaper"], target)
        entry = (APP / "com/android/launcher3/ServiceWallpaperActivity.java").read_text()
        self.assertIn("extends WallpaperSlotsActivity", entry)

    def test_visible_native_path_and_real_private_history(self):
        activity = (APP / "com/android/launcher3/WallpaperSlotsActivity.java").read_text()
        pane = APP / "org/mimikko/launcher/discover/WallpaperSearchPane.java"
        history = pane.with_name("WallpaperSearchHistory.java")
        template = (ROOT / "tests/analysis/WallpaperSearchFlowProbe.java.in").read_text()

        def method(signature):
            start = activity.index(signature)
            return activity[start:activity.index("\n    }", start) + len("\n    }")]

        methods = "\n".join(method(item).replace("@Override ", "") for item in (
            "    @Override protected void onCreate", "    @Override protected void onSaveInstanceState",
            "    @Override public void onBackPressed", "    private void openSearch",
            "    private void closeSearch", "    private TextView text(", "    private void action(",
            "    private void render(",
        ))
        methods += "\n" + "\n".join(re.findall(
            r'^    private static final String (?:SETTINGS|INTERRUPTED|SEARCH_STATE) = [^;]+;',
            activity, re.M))
        source = pane.read_text()
        resources = sorted(set(re.findall(r"R\.string\.(\w+)", source + methods + template)))
        constants = " ".join(f"static final int {name} = {i + 1};" for i, name in enumerate(resources))
        resources = "static final class R { static final class string { " + constants + " } }"
        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            probe = folder / "WallpaperSearchFlowProbe.java"
            probe.write_text(template.replace("$ACTIVITY", methods).replace("$R", resources))
            exact = folder / pane.name
            exact.write_text(re.sub(r"(?m)^import (android\..*|com\.android\.launcher3\.R);$",
                                    "", source).replace(
                    "package org.mimikko.launcher.discover;",
                    "package org.mimikko.launcher.discover;\n"
                    "import org.mimikko.launcher.discover.WallpaperSearchFlowProbe.*;"))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-d", tmp, exact, history, probe], check=True, timeout=30)
            store = folder / "store"
            store.mkdir()
            run = subprocess.run(["java", "-cp", tmp,
                                  "org.mimikko.launcher.discover.WallpaperSearchFlowProbe", store],
                                 text=True, capture_output=True, timeout=30)
            self.assertEqual(0, run.returncode, run.stderr)
            self.assertIn("host assertions passed", run.stdout)
            print(run.stdout.rstrip())
