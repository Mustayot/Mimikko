"""M234 exact display batching; JVM doubles for Android's two-pass decoder."""
from pathlib import Path
import subprocess
import tempfile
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
