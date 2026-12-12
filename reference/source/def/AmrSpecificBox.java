/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wf
 * 原始类名 : AmrSpecificBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AmrSpecificBox.java */
/* loaded from: classes.dex */
public class AmrSpecificBox extends AbstractBox {
    public static final String TYPE = "damr";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    private String aNF;
    private int aNG;
    private int aNH;
    private int aNI;
    private int aNJ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AmrSpecificBox.java", wf.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getVendor", "com.coremedia.iso.boxes.sampleentry.AmrSpecificBox", "", "", "", "java.lang.String"), 46);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getDecoderVersion", "com.coremedia.iso.boxes.sampleentry.AmrSpecificBox", "", "", "", "int"), 50);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getModeSet", "com.coremedia.iso.boxes.sampleentry.AmrSpecificBox", "", "", "", "int"), 54);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getModeChangePeriod", "com.coremedia.iso.boxes.sampleentry.AmrSpecificBox", "", "", "", "int"), 58);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getFramesPerSample", "com.coremedia.iso.boxes.sampleentry.AmrSpecificBox", "", "", "", "int"), 62);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getContent", "com.coremedia.iso.boxes.sampleentry.AmrSpecificBox", "java.nio.ByteBuffer", "byteBuffer", "", "void"), 84);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.sampleentry.AmrSpecificBox", "", "", "", "java.lang.String"), 92);
    }

    @Override // def.aal
    protected long BS() {
        return 9L;
    }

    public wf() {
        super(TYPE);
    }

    public String getVendor() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aNF;
    }

    public int Fe() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aNG;
    }

    public int Ff() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aNH;
    }

    public int Fg() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.aNI;
    }

    public int Fh() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aNJ;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        byte[] bArr = new byte[4];
        byteBuffer.get(bArr);
        this.aNF = sl.A(bArr);
        this.aNG = sm.r(byteBuffer);
        this.aNH = sm.p(byteBuffer);
        this.aNI = sm.r(byteBuffer);
        this.aNJ = sm.r(byteBuffer);
    }

    @Override // def.aal
    public void B(ByteBuffer byteBuffer) {
        aau.JG().a(chf.a(aKt, this, this, byteBuffer));
        byteBuffer.put(sl.bk(this.aNF));
        so.f(byteBuffer, this.aNG);
        so.d(byteBuffer, this.aNH);
        so.f(byteBuffer, this.aNI);
        so.f(byteBuffer, this.aNJ);
    }

    public String toString() {
        aau.JG().a(chf.a(aKu, this, this));
        return "AmrSpecificBox[vendor=" + getVendor() + ";decoderVersion=" + Fe() + ";modeSet=" + Ff() + ";modeChangePeriod=" + Fg() + ";framesPerSample=" + Fh() + "]";
    }
}
