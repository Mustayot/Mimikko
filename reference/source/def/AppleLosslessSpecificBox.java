/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vj
 * 原始类名 : AppleLosslessSpecificBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AppleLosslessSpecificBox.java */
/* loaded from: classes.dex */
public final class AppleLosslessSpecificBox extends AbstractFullBox {
    public static final String TYPE = "alac";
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
    private static final /* synthetic */ cfr.b aLH = null;
    private static final /* synthetic */ cfr.b aLI = null;
    private static final /* synthetic */ cfr.b aLJ = null;
    private static final /* synthetic */ cfr.b aLK = null;
    private static final /* synthetic */ cfr.b aLL = null;
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    private long aMN;
    private int aMO;
    private int aMP;
    private int aMQ;
    private int aMR;
    private int aMS;
    private int aMT;
    private long aMU;
    private long aMV;
    private long aMW;
    private int axt;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AppleLosslessSpecificBox.java", vj.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getMaxSamplePerFrame", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "long"), 34);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setMaxSamplePerFrame", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "maxSamplePerFrame", "", "void"), 38);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getKModifier", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "int"), 74);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setKModifier", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "kModifier", "", "void"), 78);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "getChannels", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "int"), 82);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setChannels", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "channels", "", "void"), 86);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown2", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "int"), 90);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown2", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "unknown2", "", "void"), 94);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "getMaxCodedFrameSize", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "long"), 98);
        aLH = chfVar.a(cfr.eaL, chfVar.b("1", "setMaxCodedFrameSize", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "maxCodedFrameSize", "", "void"), 102);
        aLI = chfVar.a(cfr.eaL, chfVar.b("1", "getBitRate", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "long"), 106);
        aLJ = chfVar.a(cfr.eaL, chfVar.b("1", "setBitRate", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "bitRate", "", "void"), 110);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getUnknown1", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "int"), 42);
        aLK = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleRate", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "long"), 114);
        aLL = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleRate", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "sampleRate", "", "void"), 118);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setUnknown1", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "unknown1", "", "void"), 46);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleSize", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "int"), 50);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleSize", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "sampleSize", "", "void"), 54);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getHistoryMult", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "int"), 58);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setHistoryMult", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "historyMult", "", "void"), 62);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getInitialHistory", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "", "", "", "int"), 66);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setInitialHistory", "com.coremedia.iso.boxes.apple.AppleLosslessSpecificBox", "int", "initialHistory", "", "void"), 70);
    }

    @Override // def.aal
    protected long BS() {
        return 28L;
    }

    public long DY() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMN;
    }

    public void dL(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.aMN = i;
    }

    public int DZ() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aMO;
    }

    public void dM(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.aMO = i;
    }

    public int Ea() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.axt;
    }

    public void dN(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.axt = i;
    }

    public int Eb() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.aMP;
    }

    public void dO(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.aMP = i;
    }

    public int Ec() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.aMQ;
    }

    public void dP(int i) {
        aau.JG().a(chf.a(aKH, this, this, cgs.sL(i)));
        this.aMQ = i;
    }

    public int Ed() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.aMR;
    }

    public void dQ(int i) {
        aau.JG().a(chf.a(aLg, this, this, cgs.sL(i)));
        this.aMR = i;
    }

    public int Ee() {
        aau.JG().a(chf.a(aLC, this, this));
        return this.aMS;
    }

    public void dR(int i) {
        aau.JG().a(chf.a(aLD, this, this, cgs.sL(i)));
        this.aMS = i;
    }

    public int Ef() {
        aau.JG().a(chf.a(aLE, this, this));
        return this.aMT;
    }

    public void dS(int i) {
        aau.JG().a(chf.a(aLF, this, this, cgs.sL(i)));
        this.aMT = i;
    }

    public long Eg() {
        aau.JG().a(chf.a(aLG, this, this));
        return this.aMU;
    }

    public void dT(int i) {
        aau.JG().a(chf.a(aLH, this, this, cgs.sL(i)));
        this.aMU = i;
    }

    public long Eh() {
        aau.JG().a(chf.a(aLI, this, this));
        return this.aMV;
    }

    public void dU(int i) {
        aau.JG().a(chf.a(aLJ, this, this, cgs.sL(i)));
        this.aMV = i;
    }

    public long Ei() {
        aau.JG().a(chf.a(aLK, this, this));
        return this.aMW;
    }

    public void dV(int i) {
        aau.JG().a(chf.a(aLL, this, this, cgs.sL(i)));
        this.aMW = i;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMN = sm.n(byteBuffer);
        this.aMO = sm.r(byteBuffer);
        this.axt = sm.r(byteBuffer);
        this.aMP = sm.r(byteBuffer);
        this.aMQ = sm.r(byteBuffer);
        this.aMR = sm.r(byteBuffer);
        this.aMS = sm.r(byteBuffer);
        this.aMT = sm.p(byteBuffer);
        this.aMU = sm.n(byteBuffer);
        this.aMV = sm.n(byteBuffer);
        this.aMW = sm.n(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aMN);
        so.f(byteBuffer, this.aMO);
        so.f(byteBuffer, this.axt);
        so.f(byteBuffer, this.aMP);
        so.f(byteBuffer, this.aMQ);
        so.f(byteBuffer, this.aMR);
        so.f(byteBuffer, this.aMS);
        so.d(byteBuffer, this.aMT);
        so.b(byteBuffer, this.aMU);
        so.b(byteBuffer, this.aMV);
        so.b(byteBuffer, this.aMW);
    }

    public vj() {
        super("alac");
    }
}
