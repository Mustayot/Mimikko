/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bdz
 * 原始类名 : ImageHeaderParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bdz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.media.ExifInterface;
import android.support.v4.view.MotionEventCompat;
import android.text.TextUtils;
import android.util.Log;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.Charset;

/* compiled from: ImageHeaderParser.java */
/* loaded from: classes3.dex */
public class ImageHeaderParser {
    private static final String TAG = "ImageHeaderParser";
    private static final int aEA = 18761;
    private static final int aED = 218;
    private static final int aEE = 217;
    private static final int aEF = 255;
    private static final int aEG = 225;
    private static final int aEH = 274;
    private static final int aEy = 65496;
    private static final int aEz = 19789;
    public static final int axB = -1;
    private final b cJl;
    private static final String aEB = "Exif\u0000\u0000";
    private static final byte[] aEC = aEB.getBytes(Charset.forName("UTF-8"));
    private static final int[] aEI = {0, 1, 1, 2, 4, 8, 1, 1, 2, 4, 8, 4, 8};

    /* compiled from: ImageHeaderParser.java */
    private interface ArchTaskExecutor {
        int f(byte[] bArr, int i) throws IOException;

        long skip(long j) throws IOException;

        int zf() throws IOException;

        short zg() throws IOException;
    }

    private static int aq(int i, int i2) {
        return i + 2 + (i2 * 12);
    }

    private static boolean cF(int i) {
        return (i & aEy) == aEy || i == aEz || i == aEA;
    }

    public bdz(InputStream inputStream) {
        this.cJl = new DefaultTaskExecutor(inputStream);
    }

    public int getOrientation() throws IOException {
        int zf = this.cJl.zf();
        if (!cF(zf)) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Parser doesn't handle magic number: " + zf);
            }
            return -1;
        }
        int arY = arY();
        if (arY == -1) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Failed to parse exif segment length, or exif segment not found");
            }
            return -1;
        }
        return k(new byte[arY], arY);
    }

    private int k(byte[] bArr, int i) throws IOException {
        int f = this.cJl.f(bArr, i);
        if (f != i) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Unable to read exif segment data, length: " + i + ", actually read: " + f);
            }
            return -1;
        }
        if (e(bArr, i)) {
            return a(new R(bArr, i));
        }
        if (Log.isLoggable(TAG, 3)) {
            Log.d(TAG, "Missing jpeg exif preamble");
        }
        return -1;
    }

    private boolean e(byte[] bArr, int i) {
        boolean z = bArr != null && i > aEC.length;
        if (!z) {
            return z;
        }
        for (int i2 = 0; i2 < aEC.length; i2++) {
            if (bArr[i2] != aEC[i2]) {
                return false;
            }
        }
        return z;
    }

    private int arY() throws IOException {
        short zg;
        int zf;
        long j;
        long skip;
        do {
            short zg2 = this.cJl.zg();
            if (zg2 != 255) {
                if (Log.isLoggable(TAG, 3)) {
                    Log.d(TAG, "Unknown segmentId=" + ((int) zg2));
                }
                return -1;
            }
            zg = this.cJl.zg();
            if (zg == aED) {
                return -1;
            }
            if (zg == aEE) {
                if (Log.isLoggable(TAG, 3)) {
                    Log.d(TAG, "Found MARKER_EOI in exif segment");
                }
                return -1;
            }
            zf = this.cJl.zf() - 2;
            if (zg == aEG) {
                return zf;
            }
            j = zf;
            skip = this.cJl.skip(j);
        } while (skip == j);
        if (Log.isLoggable(TAG, 3)) {
            Log.d(TAG, "Unable to skip enough data, type: " + ((int) zg) + ", wanted to skip: " + zf + ", but actually skipped: " + skip);
        }
        return -1;
    }

    private static int a(a aVar) {
        ByteOrder byteOrder;
        int length = aEB.length();
        short cH = aVar.cH(length);
        if (cH == aEz) {
            byteOrder = ByteOrder.BIG_ENDIAN;
        } else if (cH == aEA) {
            byteOrder = ByteOrder.LITTLE_ENDIAN;
        } else {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Unknown endianness = " + ((int) cH));
            }
            byteOrder = ByteOrder.BIG_ENDIAN;
        }
        aVar.a(byteOrder);
        int cG = aVar.cG(length + 4) + length;
        short cH2 = aVar.cH(cG);
        for (int i = 0; i < cH2; i++) {
            int aq = aq(cG, i);
            short cH3 = aVar.cH(aq);
            if (cH3 == aEH) {
                short cH4 = aVar.cH(aq + 2);
                if (cH4 < 1 || cH4 > 12) {
                    if (Log.isLoggable(TAG, 3)) {
                        Log.d(TAG, "Got invalid format code = " + ((int) cH4));
                    }
                } else {
                    int cG2 = aVar.cG(aq + 4);
                    if (cG2 < 0) {
                        if (Log.isLoggable(TAG, 3)) {
                            Log.d(TAG, "Negative tiff component count");
                        }
                    } else {
                        if (Log.isLoggable(TAG, 3)) {
                            Log.d(TAG, "Got tagIndex=" + i + " tagType=" + ((int) cH3) + " formatCode=" + ((int) cH4) + " componentCount=" + cG2);
                        }
                        int i2 = cG2 + aEI[cH4];
                        if (i2 > 4) {
                            if (Log.isLoggable(TAG, 3)) {
                                Log.d(TAG, "Got byte count > 4, not orientation, continuing, formatCode=" + ((int) cH4));
                            }
                        } else {
                            int i3 = aq + 8;
                            if (i3 < 0 || i3 > aVar.length()) {
                                if (Log.isLoggable(TAG, 3)) {
                                    Log.d(TAG, "Illegal tagValueOffset=" + i3 + " tagType=" + ((int) cH3));
                                }
                            } else if (i2 < 0 || i2 + i3 > aVar.length()) {
                                if (Log.isLoggable(TAG, 3)) {
                                    Log.d(TAG, "Illegal number of bytes for TI tag data tagType=" + ((int) cH3));
                                }
                            } else {
                                return aVar.cH(i3);
                            }
                        }
                    }
                }
            }
        }
        return -1;
    }

    /* compiled from: ImageHeaderParser.java */
    private static class R {
        private final ByteBuffer aET;

        public a(byte[] bArr, int i) {
            this.aET = (ByteBuffer) ByteBuffer.wrap(bArr).order(ByteOrder.BIG_ENDIAN).limit(i);
        }

        public void a(ByteOrder byteOrder) {
            this.aET.order(byteOrder);
        }

        public int length() {
            return this.aET.remaining();
        }

        public int cG(int i) {
            return this.aET.getInt(i);
        }

        public short cH(int i) {
            return this.aET.getShort(i);
        }
    }

    /* compiled from: ImageHeaderParser.java */
    private static class DefaultTaskExecutor implements ArchTaskExecutor {
        private final InputStream aEU;

        public c(InputStream inputStream) {
            this.aEU = inputStream;
        }

        @Override // def.bdz.b
        public int zf() throws IOException {
            return ((this.aEU.read() << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK) | (this.aEU.read() & 255);
        }

        @Override // def.bdz.b
        public short zg() throws IOException {
            return (short) (this.aEU.read() & 255);
        }

        @Override // def.bdz.b
        public long skip(long j) throws IOException {
            if (j < 0) {
                return 0L;
            }
            long j2 = j;
            while (j2 > 0) {
                long skip = this.aEU.skip(j2);
                if (skip > 0) {
                    j2 -= skip;
                } else {
                    if (this.aEU.read() == -1) {
                        break;
                    }
                    j2--;
                }
            }
            return j - j2;
        }

        @Override // def.bdz.b
        public int f(byte[] bArr, int i) throws IOException {
            int i2 = i;
            while (i2 > 0) {
                int read = this.aEU.read(bArr, i - i2, i2);
                if (read == -1) {
                    break;
                }
                i2 -= read;
            }
            return i - i2;
        }
    }

    public static void a(ExifInterface exifInterface, int i, int i2, String str) {
        String[] strArr = {"FNumber", "DateTime", "DateTimeDigitized", "ExposureTime", "Flash", "FocalLength", "GPSAltitude", "GPSAltitudeRef", "GPSDateStamp", "GPSLatitude", "GPSLatitudeRef", "GPSLongitude", "GPSLongitudeRef", "GPSProcessingMethod", "GPSTimeStamp", "ISOSpeedRatings", "Make", "Model", "SubSecTime", "SubSecTimeDigitized", "SubSecTimeOriginal", "WhiteBalance"};
        try {
            ExifInterface exifInterface2 = new ExifInterface(str);
            for (String str2 : strArr) {
                String attribute = exifInterface.getAttribute(str2);
                if (!TextUtils.isEmpty(attribute)) {
                    exifInterface2.setAttribute(str2, attribute);
                }
            }
            exifInterface2.setAttribute("ImageWidth", String.valueOf(i));
            exifInterface2.setAttribute("ImageLength", String.valueOf(i2));
            exifInterface2.setAttribute("Orientation", "0");
            exifInterface2.saveAttributes();
        } catch (IOException e) {
            Log.d(TAG, e.getMessage());
        }
    }
}
