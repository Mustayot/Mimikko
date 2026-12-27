"""M234 logical deck position is display state, never a slot mutation."""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
DONOR = ROOT / "reference/source/com/mimikko/wallpaper/activity/WallpaperSettingActivity.java"


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + 6]


class WallpaperDeckPositionTest(unittest.TestCase):
    def test_picker_and_slot_receipts_keep_the_current_m234_deck_position(self):
        donor = DONOR.read_text(encoding="utf-8")
        self.assertIn("this.dxx.setLayoutManager(new LinearLayoutManager(this, 0, false));", donor)
        self.assertIn("this.dxy.setLayoutManager(new LinearLayoutManager(this, 0, false));", donor)
        self.assertIn("this.dxq.setData(i, positionWallpaper);", donor)
        self.assertIn("this.dxr.setData(i, positionWallpaper);", donor)

        layout = ET.parse(ROOT / "archived/decoded/res/layout/c6.xml")
        android = "{http://schemas.android.com/apk/res/android}"
        decks = [view for view in layout.iter() if view.tag.endswith(".RecyclerView")]
        self.assertEqual([view.get(android + "id") for view in decks], ["@id/afb", "@id/a0u"])
        self.assertTrue(all(view.get(android + "saveEnabled", "true") != "false" for view in decks))

        current = (APP / "WallpaperSlotsActivity.java").read_text(encoding="utf-8")
        render = method(current, "private void render()")
        self.assertTrue("retainDeckPosition();" in render,
                        "M234 discards the visible deck position when picker or slot receipts rebind the UI")
        self.assertLess(render.index("retainDeckPosition();"), render.index("list.removeAllViews();"))
        deck = method(current, "private void deck(")
        self.assertIn("WallpaperDeckViewport scroll = mountDeckViewport(mode);", deck)
        self.assertIn("list.addView(scroll);", deck)
        for receipt in ("if (result != RESULT_OK) { render(); return; }",
                        "changed -> updated(changed, R.string.local_wallpaper_saved)",
                        "changed -> updated(changed, R.string.local_wallpaper_cleared)"):
            self.assertIn(receipt, current)
        save = method(current, "@Override protected void onSaveInstanceState(")
        self.assertNotIn("deckPositions", save)

        methods = "\n".join(method(current, name) for name in (
            "private void retainDeckPosition()", "private WallpaperDeckViewport mountDeckViewport(",
            "@Override protected void onSaveInstanceState(",
        ))
        methods += "\n" + "\n".join(method(current, name) for name in (
            "private void rememberVisibleDeck()", "private int deckPitch()",
            "private void saveDeckPositions(Bundle ", "private void restoreDeckPositions(Bundle ",
            "private static int scaleDeckOffset(",
        ) if name in current)
        create = method(current, "@Override protected void onCreate(")
        # Project the actual early restore, before settings views or async reload are constructed.
        initial = create[create.index("        settings = "):create.index("        Bundle previousSearch =")]
        constants = "\n".join(re.findall(
            r"^    private static final (?:String|int) (?:SETTINGS|INTERRUPTED|SEARCH_STATE|DECK_STATE"
            r"|SLOT_WIDTH_DP|SLOT_MARGIN_DP) = [^;]+;$", current, re.M))
        viewport = (APP / "WallpaperDeckViewport.java").read_text(encoding="utf-8")
        clazz = viewport[viewport.index("final class WallpaperDeckViewport"):]
        fixture = (ROOT / "tests/analysis/WallpaperDeckPositionProbe.java.in").read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "WallpaperDeckPositionProbe.java"
            path.write_text(fixture.replace("$OWNER", methods).replace("$VIEWPORT", "static " + clazz)
                            .replace("$INITIAL", initial).replace("$CONSTANTS", constants), encoding="utf-8")
            test = subprocess.run(["java", str(path)], text=True, capture_output=True, timeout=30)
            self.assertEqual(test.returncode, 0, test.stderr)
            self.assertIn("M234 viewport controls passed", test.stdout)
