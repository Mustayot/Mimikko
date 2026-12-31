"""M234 exact display batching; JVM doubles for Android's two-pass decoder."""
from pathlib import Path
import subprocess
import tempfile
import xml.etree.ElementTree as ET
import unittest

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"


class WallpaperDeckTest(unittest.TestCase):
    def test_slot_delivery_and_retirement(self):
        with tempfile.TemporaryDirectory() as tmp:
            target = Path(tmp)
            graphics = target / "android/graphics"
            graphics.mkdir(parents=True)
            (graphics / "Bitmap.java").write_text("package android.graphics; public class Bitmap {}")
            (graphics / "BitmapFactory.java").write_text("""
package android.graphics;
public class BitmapFactory {
    public static int width, height, sample;
    public static class Options { public int outWidth, outHeight, inSampleSize; public boolean inJustDecodeBounds; }
    public static Bitmap decodeByteArray(byte[] data, int off, int len, Options o) {
        if (o.inJustDecodeBounds) { o.outWidth = width; o.outHeight = height; return null; }
        sample = o.inSampleSize; return new Bitmap();
    }
}
""")
            probe = target / "WallpaperThumbnailProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/WallpaperThumbnailProbe.java.in").read_bytes())
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, probe,
                            *graphics.glob("*.java"), APP / "WallpaperSlots.java",
                            APP / "WallpaperSlotThumbnail.java", APP / "WallpaperDeckThumbnails.java"],
                           check=True, timeout=30)
            subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperThumbnailProbe"],
                           check=True, timeout=30)


    def test_portrait_tile_geometry_and_separate_owned_controls(self):
        ns = "{http://schemas.android.com/apk/res/android}"
        layout = ET.parse(ROOT / "app/src/main/res/layout/wallpaper_slot_tile.xml").getroot()
        self.assertEqual((layout.get(ns + "layout_width"), layout.get(ns + "layout_height")),
                         ("140dp", "249dp"))
        picture, caption, clear = list(layout)
        self.assertEqual((picture.get(ns + "layout_width"), picture.get(ns + "layout_height")),
                         ("match_parent", "match_parent"))
        self.assertEqual((caption.get(ns + "layout_height"), caption.get(ns + "layout_gravity")),
                         ("47dp", "bottom"))
        self.assertEqual((clear.tag, clear.get(ns + "layout_gravity")), ("ImageButton", "top|end"))
        self.assertEqual((clear.get(ns + "layout_width"), clear.get(ns + "layout_height")),
                         ("48dp", "48dp"))

        source = (APP / "WallpaperSlotsActivity.java").read_text(encoding="utf-8")
        self.assertIn("day.setVisibility(weekly ? View.VISIBLE : View.GONE);", source)
        self.assertIn("clear.setVisibility(filled ? View.VISIBLE : View.GONE);", source)
        self.assertRegex(source, r"bindSlotControl\(image,[\s\S]+?\(\) -> chooseSource\(snapshot, mode, slot\)")
        self.assertRegex(source, r"bindSlotControl\(clear,[\s\S]+?\(\) -> confirmClear\(snapshot, mode, slot, label\)")
        start = source.index("    private void bindSlotControl(")
        end = source.index("\n    }", start) + len("\n    }")
        template = (ROOT / "tests/analysis/WallpaperSlotControlsProbe.java.in").read_text()
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp) / "WallpaperSlotControlsProbe.java"
            probe.write_text(template.replace("$ACTIVITY", source[start:end]))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, probe,
                            APP / "WallpaperSlots.java"], check=True, timeout=30)
            subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperSlotControlsProbe"],
                           check=True, timeout=30)
