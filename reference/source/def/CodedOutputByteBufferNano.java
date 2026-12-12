/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.zz
 * 原始类名 : CodedOutputByteBufferNano
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/zz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.BufferOverflowException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.ReadOnlyBufferException;

/* compiled from: CodedOutputByteBufferNano.java */
/* loaded from: classes.dex */
public final class CodedOutputByteBufferNano {
    private static final int aZo = 3;
    public static final int aZp = 4;
    public static final int aZq = 8;
    private final ByteBuffer aFQ;

    public static int ao(float f) {
        return 4;
    }

    public static int bQ(boolean z) {
        return 1;
    }

    public static int ba(long j) {
        return 8;
    }

    public static int bb(long j) {
        return 8;
    }

    public static int be(long j) {
        if (((-128) & j) == 0) {
            return 1;
        }
        if (((-16384) & j) == 0) {
            return 2;
        }
        if (((-2097152) & j) == 0) {
            return 3;
        }
        if (((-268435456) & j) == 0) {
            return 4;
        }
        if (((-34359738368L) & j) == 0) {
            return 5;
        }
        if (((-4398046511104L) & j) == 0) {
            return 6;
        }
        if (((-562949953421312L) & j) == 0) {
            return 7;
        }
        if (((-72057594037927936L) & j) == 0) {
            return 8;
        }
        return (j & Long.MIN_VALUE) == 0 ? 9 : 10;
    }

    public static long bg(long j) {
        return (j >> 63) ^ (j << 1);
    }

    public static int fe(int i) {
        return 4;
    }

    public static int fh(int i) {
        return 4;
    }

    public static int fm(int i) {
        if ((i & (-128)) == 0) {
            return 1;
        }
        if ((i & (-16384)) == 0) {
            return 2;
        }
        if (((-2097152) & i) == 0) {
            return 3;
        }
        return (i & (-268435456)) == 0 ? 4 : 5;
    }

    public static int fo(int i) {
        return (i >> 31) ^ (i << 1);
    }

    public static int u(double d) {
        return 8;
    }

    private zz(byte[] bArr, int i, int i2) {
        this(ByteBuffer.wrap(bArr, i, i2));
    }

    private zz(ByteBuffer byteBuffer) {
        this.aFQ = byteBuffer;
        this.aFQ.order(ByteOrder.LITTLE_ENDIAN);
    }

    public static zz F(byte[] bArr) {
        return f(bArr, 0, bArr.length);
    }

    public static zz f(byte[] bArr, int i, int i2) {
        return new CodedOutputByteBufferNano(bArr, i, i2);
    }

    public void a(int i, double d) throws IOException {
        aP(i, 1);
        t(d);
    }

    public void b(int i, float f) throws IOException {
        aP(i, 5);
        an(f);
    }

    public void b(int i, long j) throws IOException {
        aP(i, 0);
        aT(j);
    }

    public void c(int i, long j) throws IOException {
        aP(i, 0);
        aU(j);
    }

    public void aD(int i, int i2) throws IOException {
        aP(i, 0);
        eX(i2);
    }

    public void d(int i, long j) throws IOException {
        aP(i, 1);
        aV(j);
    }

    public void aE(int i, int i2) throws IOException {
        aP(i, 5);
        eY(i2);
    }

    public void g(int i, boolean z) throws IOException {
        aP(i, 0);
        bP(z);
    }

    public void g(int i, String str) throws IOException {
        aP(i, 2);
        cw(str);
    }

    public void a(int i, aah aahVar) throws IOException {
        aP(i, 3);
        b(aahVar);
        aP(i, 4);
    }

    public void b(int i, aah aahVar) throws IOException {
        aP(i, 2);
        c(aahVar);
    }

    public void b(int i, byte[] bArr) throws IOException {
        aP(i, 2);
        G(bArr);
    }

    public void aF(int i, int i2) throws IOException {
        aP(i, 0);
        eZ(i2);
    }

    public void aG(int i, int i2) throws IOException {
        aP(i, 0);
        fa(i2);
    }

    public void aH(int i, int i2) throws IOException {
        aP(i, 5);
        fb(i2);
    }

    public void e(int i, long j) throws IOException {
        aP(i, 1);
        aW(j);
    }

    public void aI(int i, int i2) throws IOException {
        aP(i, 0);
        fc(i2);
    }

    public void f(int i, long j) throws IOException {
        aP(i, 0);
        aX(j);
    }

    public void t(double d) throws IOException {
        bf(Double.doubleToLongBits(d));
    }

    public void an(float f) throws IOException {
        fn(Float.floatToIntBits(f));
    }

    public void aT(long j) throws IOException {
        bd(j);
    }

    public void aU(long j) throws IOException {
        bd(j);
    }

    public void eX(int i) throws IOException {
        if (i >= 0) {
            fl(i);
        } else {
            bd(i);
        }
    }

    public void aV(long j) throws IOException {
        bf(j);
    }

    public void eY(int i) throws IOException {
        fn(i);
    }

    public void bP(boolean z) throws IOException {
        fj(z ? 1 : 0);
    }

    public void cw(String str) throws IOException {
        try {
            int fm = fm(str.length());
            if (fm == fm(str.length() * 3)) {
                int position = this.aFQ.position();
                if (this.aFQ.remaining() < fm) {
                    throw new R(position + fm, this.aFQ.limit());
                }
                this.aFQ.position(position + fm);
                a(str, this.aFQ);
                int position2 = this.aFQ.position();
                this.aFQ.position(position);
                fl((position2 - position) - fm);
                this.aFQ.position(position2);
                return;
            }
            fl(g(str));
            a(str, this.aFQ);
        } catch (BufferOverflowException e) {
            a aVar = new R(this.aFQ.position(), this.aFQ.limit());
            aVar.initCause(e);
            throw aVar;
        }
    }

    private static int g(CharSequence charSequence) {
        int length = charSequence.length();
        int i = 0;
        while (i < length && charSequence.charAt(i) < 128) {
            i++;
        }
        int i2 = length;
        while (true) {
            if (i < length) {
                char charAt = charSequence.charAt(i);
                if (charAt >= 2048) {
                    i2 += a(charSequence, i);
                    break;
                }
                i2 += (127 - charAt) >>> 31;
                i++;
            } else {
                break;
            }
        }
        if (i2 >= length) {
            return i2;
        }
        throw new IllegalArgumentException("UTF-8 length does not fit in int: " + (i2 + 4294967296L));
    }

    private static int a(CharSequence charSequence, int i) {
        int length = charSequence.length();
        int i2 = 0;
        while (i < length) {
            char charAt = charSequence.charAt(i);
            if (charAt < 2048) {
                i2 += (127 - charAt) >>> 31;
            } else {
                i2 += 2;
                if (55296 <= charAt && charAt <= 57343) {
                    if (Character.codePointAt(charSequence, i) < 65536) {
                        throw new IllegalArgumentException("Unpaired surrogate at index " + i);
                    }
                    i++;
                }
            }
            i++;
        }
        return i2;
    }

    private static void a(CharSequence charSequence, ByteBuffer byteBuffer) {
        if (byteBuffer.isReadOnly()) {
            throw new ReadOnlyBufferException();
        }
        if (byteBuffer.hasArray()) {
            try {
                byteBuffer.position(a(charSequence, byteBuffer.array(), byteBuffer.arrayOffset() + byteBuffer.position(), byteBuffer.remaining()) - byteBuffer.arrayOffset());
                return;
            } catch (ArrayIndexOutOfBoundsException e) {
                BufferOverflowException bufferOverflowException = new BufferOverflowException();
                bufferOverflowException.initCause(e);
                throw bufferOverflowException;
            }
        }
        b(charSequence, byteBuffer);
    }

    private static void b(CharSequence charSequence, ByteBuffer byteBuffer) {
        int length = charSequence.length();
        int i = 0;
        while (i < length) {
            char charAt = charSequence.charAt(i);
            if (charAt < 128) {
                byteBuffer.put((byte) charAt);
            } else if (charAt < 2048) {
                byteBuffer.put((byte) ((charAt >>> 6) | 960));
                byteBuffer.put((byte) ((charAt & '?') | 128));
            } else if (charAt < 55296 || 57343 < charAt) {
                byteBuffer.put((byte) ((charAt >>> '\f') | 480));
                byteBuffer.put((byte) (((charAt >>> 6) & 63) | 128));
                byteBuffer.put((byte) ((charAt & '?') | 128));
            } else {
                int i2 = i + 1;
                if (i2 != charSequence.length()) {
                    char charAt2 = charSequence.charAt(i2);
                    if (Character.isSurrogatePair(charAt, charAt2)) {
                        int codePoint = Character.toCodePoint(charAt, charAt2);
                        byteBuffer.put((byte) ((codePoint >>> 18) | com.android.launcher3.bb.Iu));
                        byteBuffer.put((byte) (((codePoint >>> 12) & 63) | 128));
                        byteBuffer.put((byte) (((codePoint >>> 6) & 63) | 128));
                        byteBuffer.put((byte) ((codePoint & 63) | 128));
                        i = i2;
                    } else {
                        i = i2;
                    }
                }
                StringBuilder sb = new StringBuilder();
                sb.append("Unpaired surrogate at index ");
                sb.append(i - 1);
                throw new IllegalArgumentException(sb.toString());
            }
            i++;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:12:0x001d, code lost:
    
        return r8 + r0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static int a(CharSequence charSequence, byte[] bArr, int i, int i2) {
        int i3;
        int i4;
        char charAt;
        int length = charSequence.length();
        int i5 = i2 + i;
        int i6 = 0;
        while (i6 < length && (i4 = i6 + i) < i5 && (charAt = charSequence.charAt(i6)) < 128) {
            bArr[i4] = (byte) charAt;
            i6++;
        }
        int i7 = i + i6;
        while (i6 < length) {
            char charAt2 = charSequence.charAt(i6);
            if (charAt2 >= 128 || i7 >= i5) {
                if (charAt2 < 2048 && i7 <= i5 - 2) {
                    int i8 = i7 + 1;
                    bArr[i7] = (byte) ((charAt2 >>> 6) | 960);
                    i7 = i8 + 1;
                    bArr[i8] = (byte) ((charAt2 & '?') | 128);
                } else {
                    if ((charAt2 >= 55296 && 57343 >= charAt2) || i7 > i5 - 3) {
                        if (i7 <= i5 - 4) {
                            int i9 = i6 + 1;
                            if (i9 != charSequence.length()) {
                                char charAt3 = charSequence.charAt(i9);
                                if (Character.isSurrogatePair(charAt2, charAt3)) {
                                    int codePoint = Character.toCodePoint(charAt2, charAt3);
                                    int i10 = i7 + 1;
                                    bArr[i7] = (byte) ((codePoint >>> 18) | com.android.launcher3.bb.Iu);
                                    int i11 = i10 + 1;
                                    bArr[i10] = (byte) (((codePoint >>> 12) & 63) | 128);
                                    int i12 = i11 + 1;
                                    bArr[i11] = (byte) (((codePoint >>> 6) & 63) | 128);
                                    i7 = i12 + 1;
                                    bArr[i12] = (byte) ((codePoint & 63) | 128);
                                    i6 = i9;
                                } else {
                                    i6 = i9;
                                }
                            }
                            StringBuilder sb = new StringBuilder();
                            sb.append("Unpaired surrogate at index ");
                            sb.append(i6 - 1);
                            throw new IllegalArgumentException(sb.toString());
                        }
                        throw new ArrayIndexOutOfBoundsException("Failed writing " + charAt2 + " at index " + i7);
                    }
                    int i13 = i7 + 1;
                    bArr[i7] = (byte) ((charAt2 >>> '\f') | 480);
                    int i14 = i13 + 1;
                    bArr[i13] = (byte) (((charAt2 >>> 6) & 63) | 128);
                    i3 = i14 + 1;
                    bArr[i14] = (byte) ((charAt2 & '?') | 128);
                }
                i6++;
            } else {
                i3 = i7 + 1;
                bArr[i7] = (byte) charAt2;
            }
            i7 = i3;
            i6++;
        }
        return i7;
    }

    public void b(aah aahVar) throws IOException {
        aahVar.a(this);
    }

    public void c(aah aahVar) throws IOException {
        fl(aahVar.Jw());
        aahVar.a(this);
    }

    public void G(byte[] bArr) throws IOException {
        fl(bArr.length);
        I(bArr);
    }

    public void eZ(int i) throws IOException {
        fl(i);
    }

    public void fa(int i) throws IOException {
        fl(i);
    }

    public void fb(int i) throws IOException {
        fn(i);
    }

    public void aW(long j) throws IOException {
        bf(j);
    }

    public void fc(int i) throws IOException {
        fl(fo(i));
    }

    public void aX(long j) throws IOException {
        bd(bg(j));
    }

    public static int b(int i, double d) {
        return fk(i) + u(d);
    }

    public static int c(int i, float f) {
        return fk(i) + ao(f);
    }

    public static int g(int i, long j) {
        return fk(i) + aY(j);
    }

    public static int h(int i, long j) {
        return fk(i) + aZ(j);
    }

    public static int aJ(int i, int i2) {
        return fk(i) + fd(i2);
    }

    public static int i(int i, long j) {
        return fk(i) + ba(j);
    }

    public static int aK(int i, int i2) {
        return fk(i) + fe(i2);
    }

    public static int h(int i, boolean z) {
        return fk(i) + bQ(z);
    }

    public static int h(int i, String str) {
        return fk(i) + cx(str);
    }

    public static int c(int i, aah aahVar) {
        return (fk(i) * 2) + d(aahVar);
    }

    public static int d(int i, aah aahVar) {
        return fk(i) + e(aahVar);
    }

    public static int c(int i, byte[] bArr) {
        return fk(i) + H(bArr);
    }

    public static int aL(int i, int i2) {
        return fk(i) + ff(i2);
    }

    public static int aM(int i, int i2) {
        return fk(i) + fg(i2);
    }

    public static int aN(int i, int i2) {
        return fk(i) + fh(i2);
    }

    public static int j(int i, long j) {
        return fk(i) + bb(j);
    }

    public static int aO(int i, int i2) {
        return fk(i) + fi(i2);
    }

    public static int k(int i, long j) {
        return fk(i) + bc(j);
    }

    public static int aY(long j) {
        return be(j);
    }

    public static int aZ(long j) {
        return be(j);
    }

    public static int fd(int i) {
        if (i >= 0) {
            return fm(i);
        }
        return 10;
    }

    public static int cx(String str) {
        int g = g(str);
        return fm(g) + g;
    }

    public static int d(aah aahVar) {
        return aahVar.Jx();
    }

    public static int e(aah aahVar) {
        int Jx = aahVar.Jx();
        return fm(Jx) + Jx;
    }

    public static int H(byte[] bArr) {
        return fm(bArr.length) + bArr.length;
    }

    public static int ff(int i) {
        return fm(i);
    }

    public static int fg(int i) {
        return fm(i);
    }

    public static int fi(int i) {
        return fm(fo(i));
    }

    public static int bc(long j) {
        return be(bg(j));
    }

    public int Jo() {
        return this.aFQ.remaining();
    }

    public void Jp() {
        if (Jo() != 0) {
            throw new IllegalStateException("Did not write as much data as expected.");
        }
    }

    public int position() {
        return this.aFQ.position();
    }

    public void reset() {
        this.aFQ.clear();
    }

    /* compiled from: CodedOutputByteBufferNano.java */
    public static class R extends IOException {
        private static final long serialVersionUID = -6947486886997889499L;

        a(int i, int i2) {
            super("CodedOutputStream was writing to a flat byte array and ran out of space (pos " + i + " limit " + i2 + ").");
        }
    }

    public void h(byte b) throws IOException {
        if (!this.aFQ.hasRemaining()) {
            throw new R(this.aFQ.position(), this.aFQ.limit());
        }
        this.aFQ.put(b);
    }

    public void fj(int i) throws IOException {
        h((byte) i);
    }

    public void I(byte[] bArr) throws IOException {
        g(bArr, 0, bArr.length);
    }

    public void g(byte[] bArr, int i, int i2) throws IOException {
        if (this.aFQ.remaining() >= i2) {
            this.aFQ.put(bArr, i, i2);
            return;
        }
        throw new R(this.aFQ.position(), this.aFQ.limit());
    }

    public void aP(int i, int i2) throws IOException {
        fl(aak.aQ(i, i2));
    }

    public static int fk(int i) {
        return fm(aak.aQ(i, 0));
    }

    public void fl(int i) throws IOException {
        while ((i & (-128)) != 0) {
            fj((i & 127) | 128);
            i >>>= 7;
        }
        fj(i);
    }

    public void bd(long j) throws IOException {
        while (((-128) & j) != 0) {
            fj((((int) j) & 127) | 128);
            j >>>= 7;
        }
        fj((int) j);
    }

    public void fn(int i) throws IOException {
        if (this.aFQ.remaining() < 4) {
            throw new R(this.aFQ.position(), this.aFQ.limit());
        }
        this.aFQ.putInt(i);
    }

    public void bf(long j) throws IOException {
        if (this.aFQ.remaining() < 8) {
            throw new R(this.aFQ.position(), this.aFQ.limit());
        }
        this.aFQ.putLong(j);
    }

    static int a(int i, int i2, Object obj) {
        switch (i2) {
            case 1:
                return b(i, ((Double) obj).doubleValue());
            case 2:
                return c(i, ((Float) obj).floatValue());
            case 3:
                return h(i, ((Long) obj).longValue());
            case 4:
                return g(i, ((Long) obj).longValue());
            case 5:
                return aJ(i, ((Integer) obj).intValue());
            case 6:
                return i(i, ((Long) obj).longValue());
            case 7:
                return aK(i, ((Integer) obj).intValue());
            case 8:
                return h(i, ((Boolean) obj).booleanValue());
            case 9:
                return h(i, (String) obj);
            case 10:
                return c(i, (aah) obj);
            case 11:
                return d(i, (aah) obj);
            case 12:
                return c(i, (byte[]) obj);
            case 13:
                return aL(i, ((Integer) obj).intValue());
            case 14:
                return aM(i, ((Integer) obj).intValue());
            case 15:
                return aN(i, ((Integer) obj).intValue());
            case 16:
                return j(i, ((Long) obj).longValue());
            case 17:
                return aO(i, ((Integer) obj).intValue());
            case 18:
                return k(i, ((Long) obj).longValue());
            default:
                throw new IllegalArgumentException("Unknown type: " + i2);
        }
    }

    void b(int i, int i2, Object obj) throws IOException {
        switch (i2) {
            case 1:
                a(i, ((Double) obj).doubleValue());
                return;
            case 2:
                b(i, ((Float) obj).floatValue());
                return;
            case 3:
                c(i, ((Long) obj).longValue());
                return;
            case 4:
                b(i, ((Long) obj).longValue());
                return;
            case 5:
                aD(i, ((Integer) obj).intValue());
                return;
            case 6:
                d(i, ((Long) obj).longValue());
                return;
            case 7:
                aE(i, ((Integer) obj).intValue());
                return;
            case 8:
                g(i, ((Boolean) obj).booleanValue());
                return;
            case 9:
                g(i, (String) obj);
                return;
            case 10:
                a(i, (aah) obj);
                return;
            case 11:
                b(i, (aah) obj);
                return;
            case 12:
                b(i, (byte[]) obj);
                return;
            case 13:
                aF(i, ((Integer) obj).intValue());
                return;
            case 14:
                aG(i, ((Integer) obj).intValue());
                return;
            case 15:
                aH(i, ((Integer) obj).intValue());
                return;
            case 16:
                e(i, ((Long) obj).longValue());
                return;
            case 17:
                aI(i, ((Integer) obj).intValue());
                return;
            case 18:
                f(i, ((Long) obj).longValue());
                return;
            default:
                throw new IOException("Unknown type: " + i2);
        }
    }
}
