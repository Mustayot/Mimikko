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
        base = ROOT / "reference/source/com/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity.java"
        reference = base.read_text()
        self.assertIn("this.cvU.setNavigationOnClickListener(onClickListener);", reference)
        self.assertIn("this.cvU.setMenuOnClickListener(onClickListener);", reference)
        self.assertIn("finish();", search[search.index("void aL("):search.index("void acf(")])
        current = (APP / "com/android/launcher3/WallpaperSlotsActivity.java").read_text()
        self.assertTrue("private void bindWallpaperToolbar(" in current,
                        "M235 still stacks Back, catalog title, Search and Settings in its scroll body")
        self.assertIn("this::openSearch", current)
        self.assertIn("this::openSettings", current)

    def test_layout_preserves_donor_roles_without_visual_overflow(self):
        ns = "{http://schemas.android.com/apk/res/android}"
        xml = ROOT / "archived/decoded/res/layout"
        da, d9 = (ET.parse(xml / f"{name}.xml").getroot() for name in ("da", "d9"))
        dims = {d.get("name"):d.text for d in
                ET.parse(ROOT / "archived/decoded/res/values/dimens.xml").getroot()}
        self.assertEqual(dims["g"], "56.0dip")
        self.assertEqual(dims["d_"], "16.0sp")
        self.assertEqual(da.find("./RelativeLayout/TextView").get(ns + "layout_centerInParent"), "true")
        self.assertEqual(d9.find("./LinearLayout/EditText").get(ns + "layout_height"), "32.0dip")
        self.assertEqual(d9.find("./LinearLayout/TextView").get(ns + "text"), "@string/g4")

        layout = ROOT / "app/src/main/res/layout"
        bar = ET.parse(layout / "wallpaper_toolbar.xml").getroot()
        self.assertEqual(bar.get(ns + "minHeight"), "56dp")
        leading, title, trailing = list(bar)
        for action in (leading, trailing):
            self.assertEqual((action.tag, action.get(ns + "layout_width"), action.get(ns + "layout_height")),
                             ("ImageButton", "56dp", "56dp"))
            self.assertEqual(action.get(ns + "padding"), "18dp")
        self.assertEqual(title.get(ns + "layout_width"), "0dp")
        self.assertEqual(title.get(ns + "layout_weight"), "1")
        self.assertEqual(title.get(ns + "maxLines"), "2")
        self.assertEqual(title.get(ns + "ellipsize"), "end")
        self.assertEqual(title.get(ns + "textSize"), "16sp")

        search_bar = ET.parse(layout / "wallpaper_search_toolbar.xml").getroot()
        field, cancel = list(search_bar)
        self.assertEqual(field.get(ns + "minHeight"), "48dp")
        self.assertEqual(field.get(ns + "layout_weight"), "1")
        self.assertEqual(cancel.get(ns + "maxWidth"), "112dp")
        self.assertEqual(cancel.get(ns + "minHeight"), "48dp")
        for locale in ("values", "values-zh-rCN"):
            entries = {s.get("name"):s.text for s in
                       ET.parse(ROOT / "app/src/main/res" / locale / "wallpaper_slots.xml").getroot()}
            self.assertTrue(entries.get("local_wallpaper_catalog_title"))
            self.assertTrue(entries.get("local_wallpaper_search_cancel"))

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
            "    private void closeSearch", "    private void cancelSearch", "    private void openSettings",
            "    private TextView text(", "    private void action(", "    private void bindWallpaperToolbar(",
            "    private void bindToolbarAction(", "    private void render(",
        ))
        methods += "\n" + "\n".join(re.findall(
            r'^    private static final (?:String|int) (?:SETTINGS|INTERRUPTED|SEARCH_STATE|SLOT_WIDTH_DP|SLOT_MARGIN_DP) = [^;]+;',
            activity, re.M))
        source = pane.read_text()
        categories = []
        for family in ("string", "layout", "id", "drawable"):
            names = sorted(set(re.findall(rf"R\.{family}\.(\w+)", source + methods + template)))
            constants = " ".join(f"static final int {name} = {i + 1};" for i, name in enumerate(names))
            categories.append(f"static final class {family} {{ {constants} }}")
        resources = "static final class R { " + " ".join(categories) + " }"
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
