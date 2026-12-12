/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.so
 * 原始类名 : IsoTypeWriter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/so.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.internal.view.SupportMenu;
import android.support.v4.view.ViewCompat;
import java.nio.ByteBuffer;

/* compiled from: IsoTypeWriter.java */
/* loaded from: classes.dex */
public final class IsoTypeWriter {
    static final /* synthetic */ boolean $assertionsDisabled = false;

    public static void a(ByteBuffer byteBuffer, long j) {
        byteBuffer.putLong(j);
    }

    public static void b(ByteBuffer byteBuffer, long j) {
        byteBuffer.putInt((int) j);
    }

    public static void c(ByteBuffer byteBuffer, long j) {
        e(byteBuffer, ((int) j) & SupportMenu.USER_MASK);
        e(byteBuffer, (int) ((j >> 16) & 65535));
    }

    public static void c(ByteBuffer byteBuffer, int i) {
        int i2 = i & ViewCompat.MEASURED_SIZE_MASK;
        d(byteBuffer, i2 >> 8);
        f(byteBuffer, i2);
    }

    public static void d(ByteBuffer byteBuffer, long j) {
        long j2 = j & 281474976710655L;
        d(byteBuffer, (int) (j2 >> 32));
        b(byteBuffer, j2 & 4294967295L);
    }

    public static void d(ByteBuffer byteBuffer, int i) {
        int i2 = i & SupportMenu.USER_MASK;
        f(byteBuffer, i2 >> 8);
        f(byteBuffer, i2 & 255);
    }

    public static void e(ByteBuffer byteBuffer, int i) {
        int i2 = i & SupportMenu.USER_MASK;
        f(byteBuffer, i2 & 255);
        f(byteBuffer, i2 >> 8);
    }

    public static void f(ByteBuffer byteBuffer, int i) {
        byteBuffer.put((byte) (i & 255));
    }

    public static void a(ByteBuffer byteBuffer, double d) {
        int i = (int) (d * 65536.0d);
        byteBuffer.put((byte) (((-16777216) & i) >> 24));
        byteBuffer.put((byte) ((16711680 & i) >> 16));
        byteBuffer.put((byte) ((65280 & i) >> 8));
        byteBuffer.put((byte) (i & 255));
    }

    public static void b(ByteBuffer byteBuffer, double d) {
        int i = (int) (d * 1.073741824E9d);
        byteBuffer.put((byte) (((-16777216) & i) >> 24));
        byteBuffer.put((byte) ((16711680 & i) >> 16));
        byteBuffer.put((byte) ((65280 & i) >> 8));
        byteBuffer.put((byte) (i & 255));
    }

    public static void c(ByteBuffer byteBuffer, double d) {
        short s = (short) (d * 256.0d);
        byteBuffer.put((byte) ((65280 & s) >> 8));
        byteBuffer.put((byte) (s & 255));
    }

    public static void a(ByteBuffer byteBuffer, String str) {
        if (str.getBytes().length != 3) {
            throw new IllegalArgumentException("\"" + str + "\" language string isn't exactly 3 characters long!");
        }
        int i = 0;
        for (int i2 = 0; i2 < 3; i2++) {
            i += (str.getBytes()[i2] - 96) << ((2 - i2) * 5);
        }
        d(byteBuffer, i);
    }

    public static void b(ByteBuffer byteBuffer, String str) {
        byte[] bi = sr.bi(str);
        f(byteBuffer, bi.length);
        byteBuffer.put(bi);
    }

    public static void c(ByteBuffer byteBuffer, String str) {
        byteBuffer.put(sr.bi(str));
        f(byteBuffer, 0);
    }

    public static void d(ByteBuffer byteBuffer, String str) {
        byteBuffer.put(sr.bi(str));
        f(byteBuffer, 0);
    }
}
