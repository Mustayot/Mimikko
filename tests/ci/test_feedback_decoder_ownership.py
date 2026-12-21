"""Run the shared bounded decoder's bitmap ownership using exact production methods."""
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3/PhotoActivity.java"
FILTER = SOURCE.parent / "PhotoFilter.java"

PROBE = """package com.android.launcher3;
import java.io.*;

class PhotoDecodeOwnershipProbe {
    static class Bitmap {
        final int width;
        int releases;
        Bitmap(int width) { this.width=width; }
        int getWidth() { return width; }
        int getHeight() { return 480; }
        void recycle() { releases++; }
        static Bitmap createBitmap(Bitmap src,int x,int y,int w,int h,Matrix matrix,boolean filter) {
            if (rejectTransform) throw new IllegalStateException("synthetic transform failure");
            return aliasTransform ? src : new Bitmap(w);
        }
    }
    static class BitmapFactory {
        static class Options { boolean inJustDecodeBounds; int inSampleSize,outWidth,outHeight; }
        static Bitmap decodeByteArray(byte[] bytes,int offset,int size,Options opts) {
            if (opts.inJustDecodeBounds) {
                opts.outWidth=640;
                opts.outHeight=480;
                return null;
            }
            return supplied;
        }
    }
    static class Matrix { void preRotate(float angle) {} void postScale(float x,float y) {} }
    static class ExifInterface {
        static final String TAG_ORIENTATION="orientation";
        ExifInterface(InputStream stream) throws IOException {}
        int getAttributeInt(String label,int normal) { return 6; }
    }
    enum PhotoOrientation {
        NORMAL(0,false), TURN(90,false);
        final int degrees;
        final boolean mirrorX;
        PhotoOrientation(int degrees,boolean mirror) { this.degrees=degrees; mirrorX=mirror; }
        static PhotoOrientation fromExif(int value) { return value==6 ? TURN : NORMAL; }
    }
    static Bitmap supplied;
    static boolean rejectTransform, aliasTransform;
    static InputStream jpeg() { return new ByteArrayInputStream(new byte[]{(byte)255,(byte)216}); }
    static void check(boolean pass,String cause) { if(!pass) throw new AssertionError(cause); }

    $DECODE

    public static void main(String[] args) throws IOException {
        if (args.length>0) {
            supplied = new Bitmap(2048);
            try { decode(jpeg()); throw new AssertionError("oversized image accepted"); }
            catch (IOException expected) {}
            check(supplied.releases==1,"post-decode limits leaked the raw rejected bitmap");
            return;
        }
        supplied=new Bitmap(640);
        Bitmap rotated=decode(jpeg());
        check(rotated!=supplied && supplied.releases==1 && rotated.releases==0,
                "distinct orientation leaked the source or released the returned image");
        supplied=new Bitmap(640);
        aliasTransform=true;
        check(decode(jpeg())==supplied && supplied.releases==0,"returned orientation alias was released");
        aliasTransform=false;
        supplied=new Bitmap(640);
        check(decode(new ByteArrayInputStream(new byte[]{42}))==supplied && supplied.releases==0,
                "ordinary returned bitmap was released");
        supplied=new Bitmap(640);
        rejectTransform=true;
        try { decode(jpeg()); throw new AssertionError("transform rejection lost"); }
        catch (IllegalStateException expected) {}
        check(supplied.releases==1,"failed orientation leaked the raw bitmap");
    }
}
"""


class FeedbackDecoderOwnershipTest(unittest.TestCase):
    def test_shared_decoder_disposes_only_its_rejected_or_replaced_bitmap(self):
        source = SOURCE.read_text(encoding="utf-8")
        start = source.index("    static Bitmap decode(")
        end = source.index("    private void filter(", start)
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp) / "PhotoDecodeOwnershipProbe.java"
            probe.write_text(PROBE.replace("$DECODE", source[start:end]), encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            probe, FILTER], check=True)
            for args in (("reject",), ()):
                with self.subTest(args=args):
                    subprocess.run(["java", "-cp", tmp,
                                    "com.android.launcher3.PhotoDecodeOwnershipProbe", *args], check=True)
