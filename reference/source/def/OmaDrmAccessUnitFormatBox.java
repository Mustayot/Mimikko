/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.uc
 * 原始类名 : OmaDrmAccessUnitFormatBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/uc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: OmaDrmAccessUnitFormatBox.java */
/* loaded from: classes.dex */
public final class OmaDrmAccessUnitFormatBox extends AbstractFullBox {
    public static final String TYPE = "odaf";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private boolean aLT;
    private byte aLU;
    private int aLV;
    private int aLW;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("OmaDrmAccessUnitFormatBox.java", uc.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "isSelectiveEncryption", "com.coremedia.iso.boxes.OmaDrmAccessUnitFormatBox", "", "", "", "boolean"), 46);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getKeyIndicatorLength", "com.coremedia.iso.boxes.OmaDrmAccessUnitFormatBox", "", "", "", "int"), 50);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getInitVectorLength", "com.coremedia.iso.boxes.OmaDrmAccessUnitFormatBox", "", "", "", "int"), 54);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setInitVectorLength", "com.coremedia.iso.boxes.OmaDrmAccessUnitFormatBox", "int", "initVectorLength", "", "void"), 58);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "setKeyIndicatorLength", "com.coremedia.iso.boxes.OmaDrmAccessUnitFormatBox", "int", "keyIndicatorLength", "", "void"), 62);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setAllBits", "com.coremedia.iso.boxes.OmaDrmAccessUnitFormatBox", "byte", "allBits", "", "void"), 66);
    }

    @Override // def.aal
    protected long BS() {
        return 7L;
    }

    public uc() {
        super(TYPE);
    }

    public boolean CS() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aLT;
    }

    public int CT() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aLV;
    }

    public int CU() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aLW;
    }

    public void dw(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.aLW = i;
    }

    public void dx(int i) {
        aau.JG().a(chf.a(aKs, this, this, cgs.sL(i)));
        this.aLV = i;
    }

    public void g(byte b) {
        aau.JG().a(chf.a(aKt, this, this, cgs.w(b)));
        this.aLU = b;
        this.aLT = (b & byx.MIN_VALUE) == 128;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aLU = (byte) sm.r(byteBuffer);
        this.aLT = (this.aLU & byx.MIN_VALUE) == 128;
        this.aLV = sm.r(byteBuffer);
        this.aLW = sm.r(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.f(byteBuffer, this.aLU);
        so.f(byteBuffer, this.aLV);
        so.f(byteBuffer, this.aLW);
    }
}
