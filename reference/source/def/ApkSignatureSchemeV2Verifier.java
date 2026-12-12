/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amf
 * 原始类名 : ApkSignatureSchemeV2Verifier
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.media.session.PlaybackStateCompat;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.spec.AlgorithmParameterSpec;
import java.security.spec.MGF1ParameterSpec;
import java.security.spec.PSSParameterSpec;

/* compiled from: ApkSignatureSchemeV2Verifier.java */
/* loaded from: classes3.dex */
public class ApkSignatureSchemeV2Verifier {
    public static final String bug = "X-Android-APK-Signed";
    public static final int buh = 2;
    private static final int bui = 1048576;
    private static final int buj = 257;
    private static final int buk = 258;
    private static final int bul = 259;
    private static final int bum = 260;
    private static final int bun = 513;
    private static final int buo = 514;
    private static final int bup = 769;
    private static final int buq = 1;
    private static final int bur = 2;
    public static final long bus = 3617552046287187010L;
    public static final long but = 2334950737559900225L;
    private static final int buu = 32;
    public static final int buv = 1896449818;

    private static boolean hC(int i) {
        if (i == 769) {
            return true;
        }
        switch (i) {
            case 257:
            case buk /* 258 */:
            case bul /* 259 */:
            case bum /* 260 */:
                return true;
            default:
                switch (i) {
                    case 513:
                    case buo /* 514 */:
                        return true;
                    default:
                        return false;
                }
        }
    }

    public static boolean dn(String str) throws IOException {
        RandomAccessFile randomAccessFile = null;
        try {
            RandomAccessFile randomAccessFile2 = new RandomAccessFile(str, "r");
            try {
                a(randomAccessFile2);
                randomAccessFile2.close();
                return true;
            } catch (b unused) {
                randomAccessFile = randomAccessFile2;
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
                return false;
            } catch (Throwable th) {
                th = th;
                randomAccessFile = randomAccessFile2;
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
                throw th;
            }
        } catch (b unused2) {
        } catch (Throwable th2) {
            th = th2;
        }
    }

    /* compiled from: ApkSignatureSchemeV2Verifier.java */
    private static class R {
        private final ByteBuffer buA;
        private final ByteBuffer buw;
        private final long bux;
        private final long buy;
        private final long buz;

        private a(ByteBuffer byteBuffer, long j, long j2, long j3, ByteBuffer byteBuffer2) {
            this.buw = byteBuffer;
            this.bux = j;
            this.buy = j2;
            this.buz = j3;
            this.buA = byteBuffer2;
        }
    }

    private static a a(RandomAccessFile randomAccessFile) throws IOException, b {
        amc<ByteBuffer, Long> b2 = b(randomAccessFile);
        ByteBuffer first = b2.getFirst();
        long longValue = b2.getSecond().longValue();
        if (amg.b(randomAccessFile, longValue)) {
            throw new ArchTaskExecutor("ZIP64 APK not supported");
        }
        long e = e(first, longValue);
        amc<ByteBuffer, Long> a2 = a(randomAccessFile, e);
        ByteBuffer first2 = a2.getFirst();
        return new R(ab(first2), a2.getSecond().longValue(), e, longValue, first);
    }

    public static amc<ByteBuffer, Long> b(RandomAccessFile randomAccessFile) throws IOException, b {
        amc<ByteBuffer, Long> c = amg.c(randomAccessFile);
        if (c != null) {
            return c;
        }
        throw new ArchTaskExecutor("Not an APK file: ZIP End of Central Directory record not found");
    }

    public static long e(ByteBuffer byteBuffer, long j) throws ArchTaskExecutor {
        long ae = amg.ae(byteBuffer);
        if (ae < j) {
            if (amg.af(byteBuffer) + ae == j) {
                return ae;
            }
            throw new ArchTaskExecutor("ZIP Central Directory is not immediately followed by End of Central Directory");
        }
        throw new ArchTaskExecutor("ZIP Central Directory offset out of range: " + ae + ". ZIP End of Central Directory offset: " + j);
    }

    private static final long bD(long j) {
        return ((j + PlaybackStateCompat.ACTION_SET_CAPTIONING_ENABLED) - 1) / PlaybackStateCompat.ACTION_SET_CAPTIONING_ENABLED;
    }

    private static int ba(int i, int i2) {
        return bb(hD(i), hD(i2));
    }

    private static int bb(int i, int i2) {
        switch (i) {
            case 1:
                switch (i2) {
                    case 1:
                        return 0;
                    case 2:
                        return -1;
                    default:
                        throw new IllegalArgumentException("Unknown digestAlgorithm2: " + i2);
                }
            case 2:
                switch (i2) {
                    case 1:
                        return 1;
                    case 2:
                        return 0;
                    default:
                        throw new IllegalArgumentException("Unknown digestAlgorithm2: " + i2);
                }
            default:
                throw new IllegalArgumentException("Unknown digestAlgorithm1: " + i);
        }
    }

    private static int hD(int i) {
        if (i == 769) {
            return 1;
        }
        switch (i) {
            case 257:
            case bul /* 259 */:
                return 1;
            case buk /* 258 */:
            case bum /* 260 */:
                return 2;
            default:
                switch (i) {
                    case 513:
                        return 1;
                    case buo /* 514 */:
                        return 2;
                    default:
                        throw new IllegalArgumentException("Unknown signature algorithm: 0x" + Long.toHexString(i & (-1)));
                }
        }
    }

    private static String hE(int i) {
        switch (i) {
            case 1:
                return "SHA-256";
            case 2:
                return "SHA-512";
            default:
                throw new IllegalArgumentException("Unknown content digest algorthm: " + i);
        }
    }

    private static int hF(int i) {
        switch (i) {
            case 1:
                return 32;
            case 2:
                return 64;
            default:
                throw new IllegalArgumentException("Unknown content digest algorthm: " + i);
        }
    }

    private static String hG(int i) {
        if (i == 769) {
            return "DSA";
        }
        switch (i) {
            case 257:
            case buk /* 258 */:
            case bul /* 259 */:
            case bum /* 260 */:
                return "RSA";
            default:
                switch (i) {
                    case 513:
                    case buo /* 514 */:
                        return "EC";
                    default:
                        throw new IllegalArgumentException("Unknown signature algorithm: 0x" + Long.toHexString(i & (-1)));
                }
        }
    }

    private static amc<String, ? extends AlgorithmParameterSpec> hH(int i) {
        if (i != 769) {
            switch (i) {
                case 257:
                    return amc.i("SHA256withRSA/PSS", new PSSParameterSpec("SHA-256", "MGF1", MGF1ParameterSpec.SHA256, 32, 1));
                case buk /* 258 */:
                    return amc.i("SHA512withRSA/PSS", new PSSParameterSpec("SHA-512", "MGF1", MGF1ParameterSpec.SHA512, 64, 1));
                case bul /* 259 */:
                    return amc.i("SHA256withRSA", null);
                case bum /* 260 */:
                    return amc.i("SHA512withRSA", null);
                default:
                    switch (i) {
                        case 513:
                            return amc.i("SHA256withECDSA", null);
                        case buo /* 514 */:
                            return amc.i("SHA512withECDSA", null);
                        default:
                            throw new IllegalArgumentException("Unknown signature algorithm: 0x" + Long.toHexString(i & (-1)));
                    }
            }
        }
        return amc.i("SHA256withDSA", null);
    }

    public static ByteBuffer a(ByteBuffer byteBuffer, int i, int i2) {
        if (i < 0) {
            throw new IllegalArgumentException("start: " + i);
        }
        if (i2 < i) {
            throw new IllegalArgumentException("end < start: " + i2 + " < " + i);
        }
        int capacity = byteBuffer.capacity();
        if (i2 > byteBuffer.capacity()) {
            throw new IllegalArgumentException("end > capacity: " + i2 + " > " + capacity);
        }
        int limit = byteBuffer.limit();
        int position = byteBuffer.position();
        try {
            byteBuffer.position(0);
            byteBuffer.limit(i2);
            byteBuffer.position(i);
            ByteBuffer slice = byteBuffer.slice();
            slice.order(byteBuffer.order());
            return slice;
        } finally {
            byteBuffer.position(0);
            byteBuffer.limit(limit);
            byteBuffer.position(position);
        }
    }

    public static ByteBuffer l(ByteBuffer byteBuffer, int i) throws BufferUnderflowException {
        if (i < 0) {
            throw new IllegalArgumentException("size: " + i);
        }
        int limit = byteBuffer.limit();
        int position = byteBuffer.position();
        int i2 = i + position;
        if (i2 < position || i2 > limit) {
            throw new BufferUnderflowException();
        }
        byteBuffer.limit(i2);
        try {
            ByteBuffer slice = byteBuffer.slice();
            slice.order(byteBuffer.order());
            byteBuffer.position(i2);
            return slice;
        } finally {
            byteBuffer.limit(limit);
        }
    }

    private static ByteBuffer Z(ByteBuffer byteBuffer) throws IOException {
        if (byteBuffer.remaining() < 4) {
            throw new IOException("Remaining buffer too short to contain length of length-prefixed field. Remaining: " + byteBuffer.remaining());
        }
        int i = byteBuffer.getInt();
        if (i < 0) {
            throw new IllegalArgumentException("Negative length");
        }
        if (i > byteBuffer.remaining()) {
            throw new IOException("Length-prefixed field longer than remaining buffer. Field length: " + i + ", remaining: " + byteBuffer.remaining());
        }
        return l(byteBuffer, i);
    }

    private static byte[] aa(ByteBuffer byteBuffer) throws IOException {
        int i = byteBuffer.getInt();
        if (i < 0) {
            throw new IOException("Negative length");
        }
        if (i > byteBuffer.remaining()) {
            throw new IOException("Underflow while reading length-prefixed value. Length: " + i + ", available: " + byteBuffer.remaining());
        }
        byte[] bArr = new byte[i];
        byteBuffer.get(bArr);
        return bArr;
    }

    private static void b(int i, byte[] bArr, int i2) {
        bArr[i2] = (byte) (i & 255);
        bArr[i2 + 1] = (byte) ((i >>> 8) & 255);
        bArr[i2 + 2] = (byte) ((i >>> 16) & 255);
        bArr[i2 + 3] = (byte) ((i >>> 24) & 255);
    }

    public static amc<ByteBuffer, Long> a(RandomAccessFile randomAccessFile, long j) throws IOException, b {
        if (j < 32) {
            throw new ArchTaskExecutor("APK too small for APK Signing Block. ZIP Central Directory offset: " + j);
        }
        ByteBuffer allocate = ByteBuffer.allocate(24);
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        randomAccessFile.seek(j - allocate.capacity());
        randomAccessFile.readFully(allocate.array(), allocate.arrayOffset(), allocate.capacity());
        if (allocate.getLong(8) != but || allocate.getLong(16) != bus) {
            throw new ArchTaskExecutor("No APK Signing Block before ZIP Central Directory");
        }
        long j2 = allocate.getLong(0);
        if (j2 < allocate.capacity() || j2 > 2147483639) {
            throw new ArchTaskExecutor("APK Signing Block size out of range: " + j2);
        }
        int i = (int) (8 + j2);
        long j3 = j - i;
        if (j3 < 0) {
            throw new ArchTaskExecutor("APK Signing Block offset out of range: " + j3);
        }
        ByteBuffer allocate2 = ByteBuffer.allocate(i);
        allocate2.order(ByteOrder.LITTLE_ENDIAN);
        randomAccessFile.seek(j3);
        randomAccessFile.readFully(allocate2.array(), allocate2.arrayOffset(), allocate2.capacity());
        long j4 = allocate2.getLong(0);
        if (j4 != j2) {
            throw new ArchTaskExecutor("APK Signing Block sizes in header and footer do not match: " + j4 + " vs " + j2);
        }
        return amc.i(allocate2, Long.valueOf(j3));
    }

    private static ByteBuffer ab(ByteBuffer byteBuffer) throws ArchTaskExecutor {
        ac(byteBuffer);
        ByteBuffer a2 = a(byteBuffer, 8, byteBuffer.capacity() - 24);
        int i = 0;
        while (a2.hasRemaining()) {
            i++;
            if (a2.remaining() < 8) {
                throw new ArchTaskExecutor("Insufficient data to read size of APK Signing Block entry #" + i);
            }
            long j = a2.getLong();
            if (j < 4 || j > 2147483647L) {
                throw new ArchTaskExecutor("APK Signing Block entry #" + i + " size out of range: " + j);
            }
            int i2 = (int) j;
            int position = a2.position() + i2;
            if (i2 > a2.remaining()) {
                throw new ArchTaskExecutor("APK Signing Block entry #" + i + " size out of range: " + i2 + ", available: " + a2.remaining());
            }
            if (a2.getInt() == 1896449818) {
                return l(a2, i2 - 4);
            }
            a2.position(position);
        }
        throw new ArchTaskExecutor("No APK Signature Scheme v2 block in APK Signing Block");
    }

    public static void ac(ByteBuffer byteBuffer) {
        if (byteBuffer.order() != ByteOrder.LITTLE_ENDIAN) {
            throw new IllegalArgumentException("ByteBuffer byte order must be little endian");
        }
    }

    /* compiled from: ApkSignatureSchemeV2Verifier.java */
    public static class ArchTaskExecutor extends Exception {
        private static final long serialVersionUID = 1;

        public b(String str) {
            super(str);
        }

        public b(String str, Throwable th) {
            super(str, th);
        }
    }
}
