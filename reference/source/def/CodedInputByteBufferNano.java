/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.zy
 * 原始类名 : CodedInputByteBufferNano
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/zy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;

/* compiled from: CodedInputByteBufferNano.java */
/* loaded from: classes.dex */
public final class CodedInputByteBufferNano {
    private static final int aZm = 64;
    private static final int aZn = 67108864;
    private int aZe;
    private int aZf;
    private int aZg;
    private int aZh;
    private int aZj;
    private final byte[] buffer;
    private int bufferSize;
    private int aZi = Integer.MAX_VALUE;
    private int aZk = 64;
    private int aZl = aZn;

    public static long aS(long j) {
        return (-(j & 1)) ^ (j >>> 1);
    }

    public static int eO(int i) {
        return (-(i & 1)) ^ (i >>> 1);
    }

    public void Jj() {
    }

    public static zy E(byte[] bArr) {
        return e(bArr, 0, bArr.length);
    }

    public static zy e(byte[] bArr, int i, int i2) {
        return new CodedInputByteBufferNano(bArr, i, i2);
    }

    public int IR() throws IOException {
        if (Jm()) {
            this.aZh = 0;
            return 0;
        }
        this.aZh = Jf();
        if (this.aZh == 0) {
            throw aaf.invalidTag();
        }
        return this.aZh;
    }

    public void eM(int i) throws InvalidProtocolBufferNanoException {
        if (this.aZh != i) {
            throw aaf.invalidEndTag();
        }
    }

    public boolean eN(int i) throws IOException {
        switch (aak.fu(i)) {
            case 0:
                IV();
                return true;
            case 1:
                Ji();
                return true;
            case 2:
                eV(Jf());
                return true;
            case 3:
                IS();
                eM(aak.aQ(aak.fv(i), 4));
                return true;
            case 4:
                return false;
            case 5:
                Jh();
                return true;
            default:
                throw aaf.invalidWireType();
        }
    }

    public void IS() throws IOException {
        int IR;
        do {
            IR = IR();
            if (IR == 0) {
                return;
            }
        } while (eN(IR));
    }

    public double readDouble() throws IOException {
        return Double.longBitsToDouble(Ji());
    }

    public float readFloat() throws IOException {
        return Float.intBitsToFloat(Jh());
    }

    public long IT() throws IOException {
        return Jg();
    }

    public long IU() throws IOException {
        return Jg();
    }

    public int IV() throws IOException {
        return Jf();
    }

    public long IW() throws IOException {
        return Ji();
    }

    public int IX() throws IOException {
        return Jh();
    }

    public boolean IY() throws IOException {
        return Jf() != 0;
    }

    public String readString() throws IOException {
        int Jf = Jf();
        if (Jf <= this.bufferSize - this.aZg && Jf > 0) {
            String str = new String(this.buffer, this.aZg, Jf, aae.UTF_8);
            this.aZg += Jf;
            return str;
        }
        return new String(eU(Jf), aae.UTF_8);
    }

    public void a(aah aahVar, int i) throws IOException {
        if (this.aZj >= this.aZk) {
            throw aaf.recursionLimitExceeded();
        }
        this.aZj++;
        aahVar.c(this);
        eM(aak.aQ(i, 4));
        this.aZj--;
    }

    public void a(aah aahVar) throws IOException {
        int Jf = Jf();
        if (this.aZj >= this.aZk) {
            throw aaf.recursionLimitExceeded();
        }
        int eR = eR(Jf);
        this.aZj++;
        aahVar.c(this);
        eM(0);
        this.aZj--;
        eS(eR);
    }

    public byte[] readBytes() throws IOException {
        int Jf = Jf();
        if (Jf > this.bufferSize - this.aZg || Jf <= 0) {
            if (Jf == 0) {
                return aak.bah;
            }
            return eU(Jf);
        }
        byte[] bArr = new byte[Jf];
        System.arraycopy(this.buffer, this.aZg, bArr, 0, Jf);
        this.aZg += Jf;
        return bArr;
    }

    public int IZ() throws IOException {
        return Jf();
    }

    public int Ja() throws IOException {
        return Jf();
    }

    public int Jb() throws IOException {
        return Jh();
    }

    public long Jc() throws IOException {
        return Ji();
    }

    public int Jd() throws IOException {
        return eO(Jf());
    }

    public long Je() throws IOException {
        return aS(Jg());
    }

    public int Jf() throws IOException {
        byte Jn = Jn();
        if (Jn >= 0) {
            return Jn;
        }
        int i = Jn & byx.MAX_VALUE;
        byte Jn2 = Jn();
        if (Jn2 >= 0) {
            return i | (Jn2 << 7);
        }
        int i2 = i | ((Jn2 & byx.MAX_VALUE) << 7);
        byte Jn3 = Jn();
        if (Jn3 >= 0) {
            return i2 | (Jn3 << com.umeng.commonsdk.proguard.ar.l);
        }
        int i3 = i2 | ((Jn3 & byx.MAX_VALUE) << 14);
        byte Jn4 = Jn();
        if (Jn4 >= 0) {
            return i3 | (Jn4 << 21);
        }
        int i4 = i3 | ((Jn4 & byx.MAX_VALUE) << 21);
        byte Jn5 = Jn();
        int i5 = i4 | (Jn5 << 28);
        if (Jn5 >= 0) {
            return i5;
        }
        for (int i6 = 0; i6 < 5; i6++) {
            if (Jn() >= 0) {
                return i5;
            }
        }
        throw aaf.malformedVarint();
    }

    public long Jg() throws IOException {
        long j = 0;
        for (int i = 0; i < 64; i += 7) {
            j |= (r3 & byx.MAX_VALUE) << i;
            if ((Jn() & byx.MIN_VALUE) == 0) {
                return j;
            }
        }
        throw aaf.malformedVarint();
    }

    public int Jh() throws IOException {
        return (Jn() & com.liulishuo.filedownloader.model.b.bAr) | ((Jn() & com.liulishuo.filedownloader.model.b.bAr) << 8) | ((Jn() & com.liulishuo.filedownloader.model.b.bAr) << 16) | ((Jn() & com.liulishuo.filedownloader.model.b.bAr) << 24);
    }

    public long Ji() throws IOException {
        return ((Jn() & 255) << 8) | (Jn() & 255) | ((Jn() & 255) << 16) | ((Jn() & 255) << 24) | ((Jn() & 255) << 32) | ((Jn() & 255) << 40) | ((Jn() & 255) << 48) | ((Jn() & 255) << 56);
    }

    private zy(byte[] bArr, int i, int i2) {
        this.buffer = bArr;
        this.aZe = i;
        this.bufferSize = i2 + i;
        this.aZg = i;
    }

    public int eP(int i) {
        if (i < 0) {
            throw new IllegalArgumentException("Recursion limit cannot be negative: " + i);
        }
        int i2 = this.aZk;
        this.aZk = i;
        return i2;
    }

    public int eQ(int i) {
        if (i < 0) {
            throw new IllegalArgumentException("Size limit cannot be negative: " + i);
        }
        int i2 = this.aZl;
        this.aZl = i;
        return i2;
    }

    public int eR(int i) throws InvalidProtocolBufferNanoException {
        if (i < 0) {
            throw aaf.negativeSize();
        }
        int i2 = i + this.aZg;
        int i3 = this.aZi;
        if (i2 > i3) {
            throw aaf.truncatedMessage();
        }
        this.aZi = i2;
        Jk();
        return i3;
    }

    private void Jk() {
        this.bufferSize += this.aZf;
        int i = this.bufferSize;
        if (i > this.aZi) {
            this.aZf = i - this.aZi;
            this.bufferSize -= this.aZf;
        } else {
            this.aZf = 0;
        }
    }

    public void eS(int i) {
        this.aZi = i;
        Jk();
    }

    public int Jl() {
        if (this.aZi == Integer.MAX_VALUE) {
            return -1;
        }
        return this.aZi - this.aZg;
    }

    public boolean Jm() {
        return this.aZg == this.bufferSize;
    }

    public int getPosition() {
        return this.aZg - this.aZe;
    }

    public byte[] aC(int i, int i2) {
        if (i2 == 0) {
            return aak.bah;
        }
        byte[] bArr = new byte[i2];
        System.arraycopy(this.buffer, this.aZe + i, bArr, 0, i2);
        return bArr;
    }

    public void eT(int i) {
        if (i > this.aZg - this.aZe) {
            throw new IllegalArgumentException("Position " + i + " is beyond current " + (this.aZg - this.aZe));
        }
        if (i < 0) {
            throw new IllegalArgumentException("Bad position " + i);
        }
        this.aZg = this.aZe + i;
    }

    public byte Jn() throws IOException {
        if (this.aZg == this.bufferSize) {
            throw aaf.truncatedMessage();
        }
        byte[] bArr = this.buffer;
        int i = this.aZg;
        this.aZg = i + 1;
        return bArr[i];
    }

    public byte[] eU(int i) throws IOException {
        if (i < 0) {
            throw aaf.negativeSize();
        }
        if (this.aZg + i > this.aZi) {
            eV(this.aZi - this.aZg);
            throw aaf.truncatedMessage();
        }
        if (i <= this.bufferSize - this.aZg) {
            byte[] bArr = new byte[i];
            System.arraycopy(this.buffer, this.aZg, bArr, 0, i);
            this.aZg += i;
            return bArr;
        }
        throw aaf.truncatedMessage();
    }

    public void eV(int i) throws IOException {
        if (i < 0) {
            throw aaf.negativeSize();
        }
        if (this.aZg + i > this.aZi) {
            eV(this.aZi - this.aZg);
            throw aaf.truncatedMessage();
        }
        if (i <= this.bufferSize - this.aZg) {
            this.aZg += i;
            return;
        }
        throw aaf.truncatedMessage();
    }

    Object eW(int i) throws IOException {
        switch (i) {
            case 1:
                return Double.valueOf(readDouble());
            case 2:
                return Float.valueOf(readFloat());
            case 3:
                return Long.valueOf(IU());
            case 4:
                return Long.valueOf(IT());
            case 5:
                return Integer.valueOf(IV());
            case 6:
                return Long.valueOf(IW());
            case 7:
                return Integer.valueOf(IX());
            case 8:
                return Boolean.valueOf(IY());
            case 9:
                return readString();
            case 10:
            case 11:
            default:
                throw new IllegalArgumentException("Unknown type " + i);
            case 12:
                return readBytes();
            case 13:
                return Integer.valueOf(IZ());
            case 14:
                return Integer.valueOf(Ja());
            case 15:
                return Integer.valueOf(Jb());
            case 16:
                return Long.valueOf(Jc());
            case 17:
                return Integer.valueOf(Jd());
            case 18:
                return Long.valueOf(Je());
        }
    }
}
