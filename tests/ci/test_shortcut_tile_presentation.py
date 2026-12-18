"""Check donor joins and New Quick Menu tile rendering policy on the host."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
LAUNCHER = ROOT / "app/src/main/java/com/android/launcher3"
APP = "{http://schemas.android.com/apk/res-auto}"


class ShortcutTilePresentationTest(unittest.TestCase):
    def test_supported_catalog_exactly_matches_donor_palette_and_labels(self):
        donor = ET.parse(ROOT / "archived/decoded/res/xml/y.xml").getroot()
        ids = set(re.findall(r'(?:app|local)\(catalog, "([^"]+)"',
                             (LAUNCHER / "ShortcutPresets.java").read_text()))
        expected = [(row.get(APP + "ta"), row.get(APP + "tc"), row.get(APP + "t8")[1:],
                     row.get(APP + "tb", "false")) for row in donor if row.get(APP + "ta") in ids
                    and row.get(APP + "tf") == "1"]
        source = (LAUNCHER / "ShortcutTileSpec.java").read_text()
        actual = re.findall(r'put\(tiles, "([^"]+)", "([^"]+)", 0x([0-9a-f]+), (true|false)\);', source)
        self.assertEqual(set(row[0] for row in actual), ids)
        self.assertEqual(actual, expected)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_exact_tile_geometry_label_and_ordinary_art_preference(self):
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp) / "TileProbe.java"
            p.write_text("""package com.android.launcher3;
                class TileProbe {
                    static void check(boolean pass) { if (!pass) throw new AssertionError(); }
                    public static void main(String[] args) {
                        ShortcutTileSpec.Style style = ShortcutTileSpec.get("qq");
                        check(style.color == 0xfffafafa && style.labelColor == 0xff333333);
                        check(ShortcutTileSpec.get("wallpaper").labelColor == 0xffffffff);
                        check(ShortcutTileSpec.get("today_bangumi") == null);
                        check(ShortcutTileSpec.label(style, true, true, "installed").equals("QQ"));
                        check(ShortcutTileSpec.label(style, true, false, "installed").equals("installed"));
                        check(ShortcutTileSpec.label(style, false, true, "installed") == null);
                        ShortcutTileSpec.Geometry large = ShortcutTileSpec.geometry(400, 2f);
                        check(large.tile == 144 && large.plate == 134 && large.gap == 10 && large.height == 144);
                        ShortcutTileSpec.Geometry compact = ShortcutTileSpec.geometry(76, 2f);
                        check(compact.tile == 76 && compact.plate == 66 && compact.height == 96);
                        check(ShortcutTileSpec.artInset(false, true, 2f) == 22);
                        check(ShortcutTileSpec.artInset(true, true, 2f) == 0);
                        check(ShortcutTileSpec.artInset(false, false, 2f) == 0);
                    }
                }""", encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            p, LAUNCHER / "ShortcutTileSpec.java"], check=True, timeout=25)
            subprocess.run(["java", "-cp", tmp, "com.android.launcher3.TileProbe"], check=True, timeout=20)
        tile = (LAUNCHER / "ShortcutTileView.java").read_text()
        self.assertIn("BuildConfig.DEBUG", tile)
        self.assertIn("R.bool.shortcut_tile_original_art", tile)

    def test_read_only_preview_shares_live_presentation_without_actions(self):
        dialog = (LAUNCHER / "HomeMenuDialog.java").read_text()
        preview = (LAUNCHER / "HomeMenuPreview.java").read_text()
        self.assertIn("ShortcutTileView.obtain(recycled", dialog)
        self.assertIn("shortcuts.description(item)", dialog)
        self.assertIn("shortcuts.launch(view, pinned.get(index))", dialog)
        self.assertIn("return new Entries(shortcuts, labels", dialog)
        self.assertIn("return false;", preview)
        self.assertIn("row.setClickable(false);", preview)

    def test_edit_and_catalog_keep_launch_and_mutation_ownership_separate(self):
        editor = (LAUNCHER / "HomeShortcutEditor.java").read_text()
        drag = (LAUNCHER / "ShortcutDragGrid.java").read_text()
        picker = (LAUNCHER / "ShortcutChoiceGrid.java").read_text()
        tile = (LAUNCHER / "ShortcutTileView.java").read_text()
        self.assertIn("holder.view.setEditorRemoval", drag)
        self.assertIn("HomeShortcutPool.sameSlot(expected, rows.get(index))", drag)
        self.assertIn("!touchesRemove(event)", drag)
        self.assertIn("item -> { if (active()) edited(pool.remove(item)); }", editor)
        self.assertIn("R.string.shortcut_pool_remove,", editor)
        self.assertIn("remove.cancelPendingInputEvents()", tile)
        self.assertIn("ShortcutTileView.obtain(recycled", picker)
        self.assertIn("view.getTag() != item || !draft.exchange(index, item)", picker)
        self.assertNotIn("pool.launch(", picker)
