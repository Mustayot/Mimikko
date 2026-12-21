"""Run the actual one-shot UI latch proof against controllable consumed TextureView contents."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

from test_classic_foreground_input import COM, ROOT, method


PEERS = {
    "Bitmap": """package android.graphics;
import java.util.Arrays;
public class Bitmap {
    public enum Config { ARGB_8888 }
    public final int[] pixels;
    public boolean recycled;
    Bitmap(int area) { pixels = new int[area]; }
    public static Bitmap createBitmap(int width, int height, Config ignored) {
        return new Bitmap(width * height);
    }
    public void eraseColor(int color) { Arrays.fill(pixels, color); }
    public void getPixels(int[] dst, int offset, int stride, int x, int y, int cols, int rows) {
        System.arraycopy(pixels, 0, dst, offset, pixels.length);
    }
    public void recycle() { recycled = true; }
}""",
    "SurfaceTexture": """package android.graphics;
public class SurfaceTexture {
    public long timestamp;
    public boolean unsupported;
    public long getTimestamp() {
        if (unsupported) throw new UnsupportedOperationException();
        return timestamp;
    }
}""",
    "TextureView": """package android.view;
import android.graphics.Bitmap;
import android.graphics.SurfaceTexture;
import java.util.Arrays;
public class TextureView {
    public SurfaceTexture texture = new SurfaceTexture();
    public boolean attached = true, available = true;
    public int reads;
    public Bitmap last;
    public int kind; // 0 = transparent, 1 = visible with transparency, 2 = unwritten, 3 = opaque filler
    public Runnable during = () -> {};
    public SurfaceTexture getSurfaceTexture() { return texture; }
    public boolean isAttachedToWindow() { return attached; }
    public boolean isAvailable() { return available; }
    public Bitmap getBitmap(Bitmap bitmap) {
        reads++; last = bitmap;
        if (kind != 2) Arrays.fill(bitmap.pixels, kind == 3 ? 0xFF364261 : 0);
        if (kind == 1) bitmap.pixels[119] = 0x50906030;
        during.run();
        return bitmap;
    }
}""",
}


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicDisplayedFrameTest(unittest.TestCase):
    def test_actual_surface_adapter_and_consumed_frame_proof(self):
        actual = (COM / "ClassicSurface.java").read_text(encoding="utf-8")
        probe = (ROOT / "tests/analysis/ClassicDisplayedFrameProbe.java.in").read_text(encoding="utf-8")
        code = method(actual, "private ClassicDisplayedFrame.Result displayedOutfit(")
        # Bind the invocation to production registration, not a renderer-playback flag from this test.
        accepted = method(actual, "public void acceptPresentation(")
        self.assertLess(accepted.index("new ClassicDisplayedFrame"), accepted.index("Graphics.LOOP.accept"))
        self.assertIn("candidate.firstHeld", accepted)
        self.assertIn("!openedScene && holdPresentation", method(actual, "private void open("))
        with tempfile.TemporaryDirectory() as out:
            root = Path(out)
            files = []
            for name, text in dict(PEERS, ClassicDisplayedFrameProbe=probe.replace("// SURFACE_ADAPTER", code)).items():
                path = root / (name + ".java")
                path.write_text(text, encoding="utf-8")
                files.append(path)
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", out,
                            *map(str, files), str(COM / "ClassicDisplayedFrame.java")], check=True, timeout=30)
            subprocess.run(["java", "-cp", out, "org.mimikko.launcher.companion.ClassicDisplayedFrameProbe"],
                           check=True, timeout=30)
