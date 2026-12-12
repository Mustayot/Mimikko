/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bnc
 * 原始类名 : TierInfoBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bnc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: TierInfoBox.java */
/* loaded from: classes3.dex */
public class TierInfoBox extends AbstractBox {
    public static final String TYPE = "tiri";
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
    int aMt;
    int aOd;
    int bhN;
    int dyN;
    int dzq;
    int dzr;
    int dzs;
    int dzt;
    int dzu;
    int dzv;
    int dzw;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TierInfoBox.java", bnc.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getTierID", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 69);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setTierID", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "tierID", "", "void"), 73);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getVisualWidth", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 109);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setVisualWidth", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "visualWidth", "", "void"), 113);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "getVisualHeight", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 117);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setVisualHeight", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "visualHeight", "", "void"), 121);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "getDiscardable", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 125);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "setDiscardable", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "discardable", "", "void"), 129);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "getConstantFrameRate", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 133);
        aLH = chfVar.a(cfr.eaL, chfVar.b("1", "setConstantFrameRate", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "constantFrameRate", "", "void"), 137);
        aLI = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved2", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 141);
        aLJ = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved2", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "reserved2", "", "void"), 145);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getProfileIndication", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 77);
        aLK = chfVar.a(cfr.eaL, chfVar.b("1", "getFrameRate", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 149);
        aLL = chfVar.a(cfr.eaL, chfVar.b("1", "setFrameRate", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "frameRate", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_APK_TINKER_ID_NOT_FOUND);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setProfileIndication", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "profileIndication", "", "void"), 81);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getProfile_compatibility", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 85);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setProfile_compatibility", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "profile_compatibility", "", "void"), 89);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getLevelIndication", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 93);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setLevelIndication", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "levelIndication", "", "void"), 97);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved1", "com.mp4parser.iso14496.part15.TierInfoBox", "", "", "", "int"), 101);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved1", "com.mp4parser.iso14496.part15.TierInfoBox", "int", "reserved1", "", "void"), 105);
    }

    @Override // def.aal
    protected long BS() {
        return 13L;
    }

    public bnc() {
        super(TYPE);
        this.aOd = 0;
        this.bhN = 0;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        so.d(byteBuffer, this.dzq);
        so.f(byteBuffer, this.dzr);
        so.f(byteBuffer, this.dzs);
        so.f(byteBuffer, this.dzt);
        so.f(byteBuffer, this.aOd);
        so.d(byteBuffer, this.dzu);
        so.d(byteBuffer, this.dzv);
        so.f(byteBuffer, (this.aMt << 6) + (this.dyN << 4) + this.bhN);
        so.d(byteBuffer, this.dzw);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        this.dzq = sm.p(byteBuffer);
        this.dzr = sm.r(byteBuffer);
        this.dzs = sm.r(byteBuffer);
        this.dzt = sm.r(byteBuffer);
        this.aOd = sm.r(byteBuffer);
        this.dzu = sm.p(byteBuffer);
        this.dzv = sm.p(byteBuffer);
        int r = sm.r(byteBuffer);
        this.aMt = (r & 192) >> 6;
        this.dyN = (r & 48) >> 4;
        this.bhN = r & 15;
        this.dzw = sm.p(byteBuffer);
    }

    public int aEr() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.dzq;
    }

    public void qd(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.dzq = i;
    }

    public int aEs() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.dzr;
    }

    public void qe(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.dzr = i;
    }

    public int aEt() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.dzs;
    }

    public void qf(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.dzs = i;
    }

    public int aEu() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.dzt;
    }

    public void qg(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.dzt = i;
    }

    public int Fq() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.aOd;
    }

    public void em(int i) {
        aau.JG().a(chf.a(aKH, this, this, cgs.sL(i)));
        this.aOd = i;
    }

    public int aEv() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.dzu;
    }

    public void qh(int i) {
        aau.JG().a(chf.a(aLg, this, this, cgs.sL(i)));
        this.dzu = i;
    }

    public int aEw() {
        aau.JG().a(chf.a(aLC, this, this));
        return this.dzv;
    }

    public void qi(int i) {
        aau.JG().a(chf.a(aLD, this, this, cgs.sL(i)));
        this.dzv = i;
    }

    public int DE() {
        aau.JG().a(chf.a(aLE, this, this));
        return this.aMt;
    }

    public void dH(int i) {
        aau.JG().a(chf.a(aLF, this, this, cgs.sL(i)));
        this.aMt = i;
    }

    public int aDU() {
        aau.JG().a(chf.a(aLG, this, this));
        return this.dyN;
    }

    public void pR(int i) {
        aau.JG().a(chf.a(aLH, this, this, cgs.sL(i)));
        this.dyN = i;
    }

    public int Lp() {
        aau.JG().a(chf.a(aLI, this, this));
        return this.bhN;
    }

    public void fY(int i) {
        aau.JG().a(chf.a(aLJ, this, this, cgs.sL(i)));
        this.bhN = i;
    }

    public int aEx() {
        aau.JG().a(chf.a(aLK, this, this));
        return this.dzw;
    }

    public void qj(int i) {
        aau.JG().a(chf.a(aLL, this, this, cgs.sL(i)));
        this.dzw = i;
    }
}
