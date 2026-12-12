/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aah
 * 原始类名 : MessageNano
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aah.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.util.Arrays;

/* compiled from: MessageNano.java */
/* loaded from: classes3.dex */
public abstract class MessageNano {
    protected volatile int aZR = -1;

    public void a(zz zzVar) throws IOException {
    }

    public abstract aah c(zy zyVar) throws IOException;

    protected int rK() {
        return 0;
    }

    public int Jw() {
        if (this.aZR < 0) {
            Jx();
        }
        return this.aZR;
    }

    public int Jx() {
        int rK = rK();
        this.aZR = rK;
        return rK;
    }

    public static final byte[] f(aah aahVar) {
        byte[] bArr = new byte[aahVar.Jx()];
        a(aahVar, bArr, 0, bArr.length);
        return bArr;
    }

    public static final void a(aah aahVar, byte[] bArr, int i, int i2) {
        try {
            zz f = zz.f(bArr, i, i2);
            aahVar.a(f);
            f.Jp();
        } catch (IOException e) {
            throw new RuntimeException("Serializing to a byte array threw an IOException (should never happen).", e);
        }
    }

    public static final <T extends MessageNano> T a(T t, byte[] bArr) throws InvalidProtocolBufferNanoException {
        return (T) b(t, bArr, 0, bArr.length);
    }

    public static final <T extends MessageNano> T b(T t, byte[] bArr, int i, int i2) throws InvalidProtocolBufferNanoException {
        try {
            zy e = zy.e(bArr, i, i2);
            t.c(e);
            e.eM(0);
            return t;
        } catch (aaf e2) {
            throw e2;
        } catch (IOException unused) {
            throw new RuntimeException("Reading from a byte array threw an IOException (should never happen).");
        }
    }

    public static final boolean a(aah aahVar, aah aahVar2) {
        int Jx;
        if (aahVar == aahVar2) {
            return true;
        }
        if (aahVar == null || aahVar2 == null || aahVar.getClass() != aahVar2.getClass() || aahVar2.Jx() != (Jx = aahVar.Jx())) {
            return false;
        }
        byte[] bArr = new byte[Jx];
        byte[] bArr2 = new byte[Jx];
        a(aahVar, bArr, 0, Jx);
        a(aahVar2, bArr2, 0, Jx);
        return Arrays.equals(bArr, bArr2);
    }

    public String toString() {
        return aai.g(this);
    }

    @Override // 
    /* renamed from: Jr, reason: merged with bridge method [inline-methods] */
    public aah clone() throws CloneNotSupportedException {
        return (aah) super.clone();
    }
}
