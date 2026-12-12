/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.adr
 * 原始类名 : AppleVariableSignedIntegerBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/adr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AppleVariableSignedIntegerBox.java */
/* loaded from: classes3.dex */
public abstract class AppleVariableSignedIntegerBox extends AppleDataBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    int bic;
    long value;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AppleVariableSignedIntegerBox.java", adr.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getIntLength", "com.googlecode.mp4parser.boxes.apple.AppleVariableSignedIntegerBox", "", "", "", "int"), 19);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setIntLength", "com.googlecode.mp4parser.boxes.apple.AppleVariableSignedIntegerBox", "int", "intLength", "", "void"), 23);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getValue", "com.googlecode.mp4parser.boxes.apple.AppleVariableSignedIntegerBox", "", "", "", "long"), 27);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setValue", "com.googlecode.mp4parser.boxes.apple.AppleVariableSignedIntegerBox", "long", "value", "", "void"), 36);
    }

    protected adr(String str) {
        super(str, 15);
        this.bic = 1;
    }

    public int Lz() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bic;
    }

    public void gd(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.bic = i;
    }

    public long getValue() {
        aau.JG().a(chf.a(aKq, this, this));
        if (!JB()) {
            Jz();
        }
        return this.value;
    }

    public void bm(long j) {
        aau.JG().a(chf.a(aKr, this, this, cgs.dU(j)));
        if (j <= 127 && j > -128) {
            this.bic = 1;
        } else if (j <= 32767 && j > -32768 && this.bic < 2) {
            this.bic = 2;
        } else if (j <= 8388607 && j > -8388608 && this.bic < 3) {
            this.bic = 3;
        } else {
            this.bic = 4;
        }
        this.value = j;
    }

    @Override // def.acr
    protected byte[] Lr() {
        int Ls = Ls();
        ByteBuffer wrap = ByteBuffer.wrap(new byte[Ls]);
        sp.a(this.value, wrap, Ls);
        return wrap.array();
    }

    @Override // def.acr
    protected void S(ByteBuffer byteBuffer) {
        int remaining = byteBuffer.remaining();
        this.value = sn.b(byteBuffer, remaining);
        this.bic = remaining;
    }

    @Override // def.acr
    protected int Ls() {
        return this.bic;
    }
}
