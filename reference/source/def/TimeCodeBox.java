/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aec
 * 原始类名 : TimeCodeBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aec.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: TimeCodeBox.java */
/* loaded from: classes3.dex */
public class TimeCodeBox extends AbstractBox implements SampleEntry {
    public static final String TYPE = "tmcd";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKB = null;
    private static final /* synthetic */ cfr.b aKH = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    private static final /* synthetic */ cfr.b aLC = null;
    private static final /* synthetic */ cfr.b aLD = null;
    private static final /* synthetic */ cfr.b aLE = null;
    private static final /* synthetic */ cfr.b aLF = null;
    private static final /* synthetic */ cfr.b aLG = null;
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    int aLm;
    int aOd;
    int bhN;
    int bhw;
    int biI;
    int biJ;
    long biK;
    byte[] biL;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TimeCodeBox.java", aec.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getDataReferenceIndex", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "", "", "", "int"), 81);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setDataReferenceIndex", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "int", "dataReferenceIndex", "", "void"), 85);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved1", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "int", "reserved1", "", "void"), avd.bTV);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved2", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "", "", "", "int"), 134);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved2", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "int", "reserved2", "", "void"), 138);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "getFlags", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "", "", "", "long"), 142);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "setFlags", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "long", "flags", "", "void"), 146);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "getRest", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "", "", "", "[B"), 150);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "setRest", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "[B", "rest", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_PATCH_TINKER_ID_NOT_FOUND);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "", "", "", "java.lang.String"), 91);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getTimeScale", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "", "", "", "int"), 102);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "setTimeScale", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "int", "timeScale", "", "void"), 106);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getFrameDuration", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "", "", "", "int"), 110);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "setFrameDuration", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "int", "frameDuration", "", "void"), 114);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "getNumberOfFrames", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "", "", "", "int"), 118);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "setNumberOfFrames", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "int", "numberOfFrames", "", "void"), 122);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved1", "com.googlecode.mp4parser.boxes.apple.TimeCodeBox", "", "", "", "int"), 126);
    }

    public aec() {
        super(TYPE);
        this.biL = new byte[0];
    }

    @Override // def.aal
    protected long BS() {
        return this.biL.length + 28;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.put(new byte[6]);
        so.d(byteBuffer, this.aLm);
        byteBuffer.putInt(this.aOd);
        so.b(byteBuffer, this.biK);
        byteBuffer.putInt(this.biI);
        byteBuffer.putInt(this.bhw);
        so.f(byteBuffer, this.biJ);
        so.c(byteBuffer, this.bhN);
        byteBuffer.put(this.biL);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        byteBuffer.position(6);
        this.aLm = sm.p(byteBuffer);
        this.aOd = byteBuffer.getInt();
        this.biK = sm.n(byteBuffer);
        this.biI = byteBuffer.getInt();
        this.bhw = byteBuffer.getInt();
        this.biJ = sm.r(byteBuffer);
        this.bhN = sm.o(byteBuffer);
        this.biL = new byte[byteBuffer.remaining()];
        byteBuffer.get(this.biL);
    }

    @Override // def.wj
    public int Fd() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aLm;
    }

    @Override // def.wj
    public void eh(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.aLm = i;
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "TimeCodeBox{timeScale=" + this.biI + ", frameDuration=" + this.bhw + ", numberOfFrames=" + this.biJ + ", reserved1=" + this.aOd + ", reserved2=" + this.bhN + ", flags=" + this.biK + '}';
    }

    public int Mg() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.biI;
    }

    public void gA(int i) {
        aau.JG().a(chf.a(aKs, this, this, cgs.sL(i)));
        this.biI = i;
    }

    public int KZ() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.bhw;
    }

    public void fJ(int i) {
        aau.JG().a(chf.a(aKu, this, this, cgs.sL(i)));
        this.bhw = i;
    }

    public int getNumberOfFrames() {
        aau.JG().a(chf.a(aKA, this, this));
        return this.biJ;
    }

    public void gB(int i) {
        aau.JG().a(chf.a(aKB, this, this, cgs.sL(i)));
        this.biJ = i;
    }

    public int Fq() {
        aau.JG().a(chf.a(aKH, this, this));
        return this.aOd;
    }

    public void em(int i) {
        aau.JG().a(chf.a(aLf, this, this, cgs.sL(i)));
        this.aOd = i;
    }

    public int Lp() {
        aau.JG().a(chf.a(aLg, this, this));
        return this.bhN;
    }

    public void fY(int i) {
        aau.JG().a(chf.a(aLC, this, this, cgs.sL(i)));
        this.bhN = i;
    }

    public long getFlags() {
        aau.JG().a(chf.a(aLD, this, this));
        return this.biK;
    }

    public void bp(long j) {
        aau.JG().a(chf.a(aLE, this, this, cgs.dU(j)));
        this.biK = j;
    }

    public byte[] Mh() {
        aau.JG().a(chf.a(aLF, this, this));
        return this.biL;
    }

    public void L(byte[] bArr) {
        aau.JG().a(chf.a(aLG, this, this, bArr));
        this.biL = bArr;
    }
}
