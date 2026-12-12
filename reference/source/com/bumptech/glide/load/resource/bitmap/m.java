package com.bumptech.glide.load.resource.bitmap;

import android.support.annotation.NonNull;
import android.support.v4.internal.view.SupportMenu;
import android.support.v4.view.MotionEventCompat;
import android.util.Log;
import com.bumptech.glide.load.ImageHeaderParser;
import def.mi;
import def.rx;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.Charset;

/* compiled from: DefaultImageHeaderParser.java */
/* loaded from: classes.dex */
public final class m implements ImageHeaderParser {
    private static final String TAG = "DfltImageHeaderParser";
    private static final int aEA = 18761;
    private static final int aED = 218;
    private static final int aEE = 217;
    static final int aEF = 255;
    static final int aEG = 225;
    private static final int aEH = 274;
    private static final int aEJ = 1380533830;
    private static final int aEK = 1464156752;
    private static final int aEL = 1448097792;
    private static final int aEM = -256;
    private static final int aEN = 255;
    private static final int aEO = 88;
    private static final int aEP = 76;
    private static final int aEQ = 16;
    private static final int aER = 8;
    private static final int aEw = 4671814;
    private static final int aEx = -1991225785;
    static final int aEy = 65496;
    private static final int aEz = 19789;
    private static final String aEB = "Exif\u0000\u0000";
    static final byte[] aEC = aEB.getBytes(Charset.forName("UTF-8"));
    private static final int[] aEI = {0, 1, 1, 2, 4, 8, 1, 1, 2, 4, 8, 4, 8};

    /* compiled from: DefaultImageHeaderParser.java */
    private interface c {
        int f(byte[] bArr, int i) throws IOException;

        long skip(long j) throws IOException;

        int zf() throws IOException;

        short zg() throws IOException;

        int zh() throws IOException;
    }

    private static int aq(int i, int i2) {
        return i + 2 + (i2 * 12);
    }

    private static boolean cF(int i) {
        return (i & aEy) == aEy || i == aEz || i == aEA;
    }

    @Override // com.bumptech.glide.load.ImageHeaderParser
    @NonNull
    public ImageHeaderParser.ImageType h(@NonNull InputStream inputStream) throws IOException {
        return a(new d((InputStream) rx.checkNotNull(inputStream)));
    }

    @Override // com.bumptech.glide.load.ImageHeaderParser
    @NonNull
    public ImageHeaderParser.ImageType f(@NonNull ByteBuffer byteBuffer) throws IOException {
        return a(new a((ByteBuffer) rx.checkNotNull(byteBuffer)));
    }

    @Override // com.bumptech.glide.load.ImageHeaderParser
    public int a(@NonNull InputStream inputStream, @NonNull mi miVar) throws IOException {
        return a(new d((InputStream) rx.checkNotNull(inputStream)), (mi) rx.checkNotNull(miVar));
    }

    @Override // com.bumptech.glide.load.ImageHeaderParser
    public int a(@NonNull ByteBuffer byteBuffer, @NonNull mi miVar) throws IOException {
        return a(new a((ByteBuffer) rx.checkNotNull(byteBuffer)), (mi) rx.checkNotNull(miVar));
    }

    @NonNull
    private ImageHeaderParser.ImageType a(c cVar) throws IOException {
        int zf = cVar.zf();
        if (zf == aEy) {
            return ImageHeaderParser.ImageType.JPEG;
        }
        int zf2 = ((zf << 16) & SupportMenu.CATEGORY_MASK) | (cVar.zf() & SupportMenu.USER_MASK);
        if (zf2 == aEx) {
            cVar.skip(21L);
            return cVar.zh() >= 3 ? ImageHeaderParser.ImageType.PNG_A : ImageHeaderParser.ImageType.PNG;
        }
        if ((zf2 >> 8) == aEw) {
            return ImageHeaderParser.ImageType.GIF;
        }
        if (zf2 != aEJ) {
            return ImageHeaderParser.ImageType.UNKNOWN;
        }
        cVar.skip(4L);
        if ((((cVar.zf() << 16) & SupportMenu.CATEGORY_MASK) | (cVar.zf() & SupportMenu.USER_MASK)) != aEK) {
            return ImageHeaderParser.ImageType.UNKNOWN;
        }
        int zf3 = ((cVar.zf() << 16) & SupportMenu.CATEGORY_MASK) | (cVar.zf() & SupportMenu.USER_MASK);
        if ((zf3 & (-256)) != aEL) {
            return ImageHeaderParser.ImageType.UNKNOWN;
        }
        int i = zf3 & 255;
        if (i == 88) {
            cVar.skip(4L);
            return (cVar.zh() & 16) != 0 ? ImageHeaderParser.ImageType.WEBP_A : ImageHeaderParser.ImageType.WEBP;
        }
        if (i == 76) {
            cVar.skip(4L);
            return (cVar.zh() & 8) != 0 ? ImageHeaderParser.ImageType.WEBP_A : ImageHeaderParser.ImageType.WEBP;
        }
        return ImageHeaderParser.ImageType.WEBP;
    }

    private int a(c cVar, mi miVar) throws IOException {
        int zf = cVar.zf();
        if (!cF(zf)) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Parser doesn't handle magic number: " + zf);
            }
            return -1;
        }
        int b2 = b(cVar);
        if (b2 == -1) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Failed to parse exif segment length, or exif segment not found");
            }
            return -1;
        }
        byte[] bArr = (byte[]) miVar.b(b2, byte[].class);
        try {
            return a(cVar, bArr, b2);
        } finally {
            miVar.put(bArr);
        }
    }

    private int a(c cVar, byte[] bArr, int i) throws IOException {
        int f = cVar.f(bArr, i);
        if (f != i) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Unable to read exif segment data, length: " + i + ", actually read: " + f);
            }
            return -1;
        }
        if (e(bArr, i)) {
            return a(new b(bArr, i));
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

    private int b(c cVar) throws IOException {
        short zg;
        int zf;
        long j;
        long skip;
        do {
            short zg2 = cVar.zg();
            if (zg2 != 255) {
                if (Log.isLoggable(TAG, 3)) {
                    Log.d(TAG, "Unknown segmentId=" + ((int) zg2));
                }
                return -1;
            }
            zg = cVar.zg();
            if (zg == aED) {
                return -1;
            }
            if (zg == aEE) {
                if (Log.isLoggable(TAG, 3)) {
                    Log.d(TAG, "Found MARKER_EOI in exif segment");
                }
                return -1;
            }
            zf = cVar.zf() - 2;
            if (zg == aEG) {
                return zf;
            }
            j = zf;
            skip = cVar.skip(j);
        } while (skip == j);
        if (Log.isLoggable(TAG, 3)) {
            Log.d(TAG, "Unable to skip enough data, type: " + ((int) zg) + ", wanted to skip: " + zf + ", but actually skipped: " + skip);
        }
        return -1;
    }

    private static int a(b bVar) {
        ByteOrder byteOrder;
        int length = aEB.length();
        short cH = bVar.cH(length);
        if (cH == aEA) {
            byteOrder = ByteOrder.LITTLE_ENDIAN;
        } else if (cH == aEz) {
            byteOrder = ByteOrder.BIG_ENDIAN;
        } else {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Unknown endianness = " + ((int) cH));
            }
            byteOrder = ByteOrder.BIG_ENDIAN;
        }
        bVar.a(byteOrder);
        int cG = bVar.cG(length + 4) + length;
        short cH2 = bVar.cH(cG);
        for (int i = 0; i < cH2; i++) {
            int aq = aq(cG, i);
            short cH3 = bVar.cH(aq);
            if (cH3 == aEH) {
                short cH4 = bVar.cH(aq + 2);
                if (cH4 < 1 || cH4 > 12) {
                    if (Log.isLoggable(TAG, 3)) {
                        Log.d(TAG, "Got invalid format code = " + ((int) cH4));
                    }
                } else {
                    int cG2 = bVar.cG(aq + 4);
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
                            if (i3 < 0 || i3 > bVar.length()) {
                                if (Log.isLoggable(TAG, 3)) {
                                    Log.d(TAG, "Illegal tagValueOffset=" + i3 + " tagType=" + ((int) cH3));
                                }
                            } else if (i2 < 0 || i2 + i3 > bVar.length()) {
                                if (Log.isLoggable(TAG, 3)) {
                                    Log.d(TAG, "Illegal number of bytes for TI tag data tagType=" + ((int) cH3));
                                }
                            } else {
                                return bVar.cH(i3);
                            }
                        }
                    }
                }
            }
        }
        return -1;
    }

    /* compiled from: DefaultImageHeaderParser.java */
    private static final class b {
        private final ByteBuffer aET;

        b(byte[] bArr, int i) {
            this.aET = (ByteBuffer) ByteBuffer.wrap(bArr).order(ByteOrder.BIG_ENDIAN).limit(i);
        }

        void a(ByteOrder byteOrder) {
            this.aET.order(byteOrder);
        }

        int length() {
            return this.aET.remaining();
        }

        int cG(int i) {
            if (ar(i, 4)) {
                return this.aET.getInt(i);
            }
            return -1;
        }

        short cH(int i) {
            if (ar(i, 2)) {
                return this.aET.getShort(i);
            }
            return (short) -1;
        }

        private boolean ar(int i, int i2) {
            return this.aET.remaining() - i >= i2;
        }
    }

    /* compiled from: DefaultImageHeaderParser.java */
    private static final class a implements c {
        private final ByteBuffer aES;

        a(ByteBuffer byteBuffer) {
            this.aES = byteBuffer;
            byteBuffer.order(ByteOrder.BIG_ENDIAN);
        }

        @Override // com.bumptech.glide.load.resource.bitmap.m.c
        public int zf() {
            return ((zh() << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK) | (zh() & 255);
        }

        @Override // com.bumptech.glide.load.resource.bitmap.m.c
        public short zg() {
            return (short) (zh() & 255);
        }

        @Override // com.bumptech.glide.load.resource.bitmap.m.c
        public long skip(long j) {
            int min = (int) Math.min(this.aES.remaining(), j);
            this.aES.position(this.aES.position() + min);
            return min;
        }

        @Override // com.bumptech.glide.load.resource.bitmap.m.c
        public int f(byte[] bArr, int i) {
            int min = Math.min(i, this.aES.remaining());
            if (min == 0) {
                return -1;
            }
            this.aES.get(bArr, 0, min);
            return min;
        }

        @Override // com.bumptech.glide.load.resource.bitmap.m.c
        public int zh() {
            if (this.aES.remaining() < 1) {
                return -1;
            }
            return this.aES.get();
        }
    }

    /* compiled from: DefaultImageHeaderParser.java */
    private static final class d implements c {
        private final InputStream aEU;

        d(InputStream inputStream) {
            this.aEU = inputStream;
        }

        @Override // com.bumptech.glide.load.resource.bitmap.m.c
        public int zf() throws IOException {
            return ((this.aEU.read() << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK) | (this.aEU.read() & 255);
        }

        @Override // com.bumptech.glide.load.resource.bitmap.m.c
        public short zg() throws IOException {
            return (short) (this.aEU.read() & 255);
        }

        @Override // com.bumptech.glide.load.resource.bitmap.m.c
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

        @Override // com.bumptech.glide.load.resource.bitmap.m.c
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

        @Override // com.bumptech.glide.load.resource.bitmap.m.c
        public int zh() throws IOException {
            return this.aEU.read();
        }
    }
}
