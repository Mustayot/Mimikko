/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sm
 * 原始类名 : IsoTypeReader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.view.MotionEventCompat;
import java.io.ByteArrayOutputStream;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;

/* compiled from: IsoTypeReader.java */
/* loaded from: classes.dex */
public final class IsoTypeReader {
    public static int f(byte b) {
        return b < 0 ? b + com.umeng.commonsdk.proguard.ar.a : b;
    }

    public static long m(ByteBuffer byteBuffer) {
        long r = r(byteBuffer);
        return (r(byteBuffer) << 24) + (r(byteBuffer) << 16) + (r(byteBuffer) << 8) + (r << 0);
    }

    public static long n(ByteBuffer byteBuffer) {
        long j = byteBuffer.getInt();
        return j < 0 ? j + 4294967296L : j;
    }

    public static int o(ByteBuffer byteBuffer) {
        return (p(byteBuffer) << 8) + 0 + f(byteBuffer.get());
    }

    public static int p(ByteBuffer byteBuffer) {
        return (f(byteBuffer.get()) << 8) + 0 + f(byteBuffer.get());
    }

    public static int q(ByteBuffer byteBuffer) {
        return f(byteBuffer.get()) + 0 + (f(byteBuffer.get()) << 8);
    }

    public static int r(ByteBuffer byteBuffer) {
        return f(byteBuffer.get());
    }

    public static String s(ByteBuffer byteBuffer) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        while (true) {
            byte b = byteBuffer.get();
            if (b != 0) {
                byteArrayOutputStream.write(b);
            } else {
                return sr.y(byteArrayOutputStream.toByteArray());
            }
        }
    }

    public static String a(ByteBuffer byteBuffer, int i) {
        byte[] bArr = new byte[i];
        byteBuffer.get(bArr);
        return sr.y(bArr);
    }

    public static long t(ByteBuffer byteBuffer) {
        long n = (n(byteBuffer) << 32) + 0;
        if (n < 0) {
            throw new RuntimeException("I don't know how to deal with UInt64! long is not sufficient and I don't want to use BigInt");
        }
        return n + n(byteBuffer);
    }

    public static double u(ByteBuffer byteBuffer) {
        byte[] bArr = new byte[4];
        byteBuffer.get(bArr);
        double d = 0 | ((bArr[0] << 24) & (-16777216)) | ((bArr[1] << com.umeng.commonsdk.proguard.ar.n) & 16711680) | ((bArr[2] << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK) | (bArr[3] & com.liulishuo.filedownloader.model.b.bAr);
        Double.isNaN(d);
        return d / 65536.0d;
    }

    public static double v(ByteBuffer byteBuffer) {
        byte[] bArr = new byte[4];
        byteBuffer.get(bArr);
        double d = 0 | ((bArr[0] << 24) & (-16777216)) | ((bArr[1] << com.umeng.commonsdk.proguard.ar.n) & 16711680) | ((bArr[2] << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK) | (bArr[3] & com.liulishuo.filedownloader.model.b.bAr);
        Double.isNaN(d);
        return d / 1.073741824E9d;
    }

    public static float w(ByteBuffer byteBuffer) {
        byteBuffer.get(new byte[2]);
        return ((short) (((short) (0 | ((r0[0] << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK))) | (r0[1] & com.liulishuo.filedownloader.model.b.bAr))) / 256.0f;
    }

    public static String x(ByteBuffer byteBuffer) {
        int p = p(byteBuffer);
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 3; i++) {
            sb.append((char) (((p >> ((2 - i) * 5)) & 31) + 96));
        }
        return sb.toString();
    }

    public static String y(ByteBuffer byteBuffer) {
        byte[] bArr = new byte[4];
        byteBuffer.get(bArr);
        try {
            return new String(bArr, "ISO-8859-1");
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException(e);
        }
    }

    public static long z(ByteBuffer byteBuffer) {
        long p = p(byteBuffer) << 32;
        if (p < 0) {
            throw new RuntimeException("I don't know how to deal with UInt64! long is not sufficient and I don't want to use BigInt");
        }
        return p + n(byteBuffer);
    }
}
