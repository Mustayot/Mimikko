/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bms
 * 原始类名 : AvcConfigurationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bms.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Collections;
import java.util.List;

/* compiled from: AvcConfigurationBox.java */
/* loaded from: classes3.dex */
public final class AvcConfigurationBox extends AbstractBox {
    public static final String TYPE = "avcC";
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
    private static final /* synthetic */ cfr.b aLM = null;
    private static final /* synthetic */ cfr.b aLN = null;
    private static final /* synthetic */ cfr.b aLO = null;
    private static final /* synthetic */ cfr.b aLP = null;
    private static final /* synthetic */ cfr.b aLQ = null;
    private static final /* synthetic */ cfr.b aLR = null;
    private static final /* synthetic */ cfr.b aLS = null;
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    private static final /* synthetic */ cfr.b aMC = null;
    public bmt biQ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AvcConfigurationBox.java", bms.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getConfigurationVersion", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "int"), 44);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getAvcProfileIndication", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "int"), 48);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "setAvcLevelIndication", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "int", "avcLevelIndication", "", "void"), 84);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setLengthSizeMinusOne", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "int", "lengthSizeMinusOne", "", "void"), 88);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "setSequenceParameterSets", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "java.util.List", "sequenceParameterSets", "", "void"), 92);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setPictureParameterSets", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "java.util.List", "pictureParameterSets", "", "void"), 96);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "getChromaFormat", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "int"), 100);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "setChromaFormat", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "int", "chromaFormat", "", "void"), 104);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "getBitDepthLumaMinus8", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "int"), 108);
        aLH = chfVar.a(cfr.eaL, chfVar.b("1", "setBitDepthLumaMinus8", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "int", "bitDepthLumaMinus8", "", "void"), 112);
        aLI = chfVar.a(cfr.eaL, chfVar.b("1", "getBitDepthChromaMinus8", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "int"), 116);
        aLJ = chfVar.a(cfr.eaL, chfVar.b("1", "setBitDepthChromaMinus8", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "int", "bitDepthChromaMinus8", "", "void"), 120);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getProfileCompatibility", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "int"), 52);
        aLK = chfVar.a(cfr.eaL, chfVar.b("1", "getSequenceParameterSetExts", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "java.util.List"), TinkerReport.KEY_APPLIED_INFO_CORRUPTED);
        aLL = chfVar.a(cfr.eaL, chfVar.b("1", "setSequenceParameterSetExts", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "java.util.List", "sequenceParameterSetExts", "", "void"), 128);
        aLM = chfVar.a(cfr.eaL, chfVar.b("1", "hasExts", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "boolean"), 132);
        aLN = chfVar.a(cfr.eaL, chfVar.b("1", "setHasExts", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "boolean", "hasExts", "", "void"), 136);
        aLO = chfVar.a(cfr.eaL, chfVar.b("1", "getContentSize", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "long"), 147);
        aLP = chfVar.a(cfr.eaL, chfVar.b("1", "getContent", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "java.nio.ByteBuffer", "byteBuffer", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_APK_TINKER_ID_NOT_FOUND);
        aLQ = chfVar.a(cfr.eaL, chfVar.b("1", "getSPS", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "[Ljava.lang.String;"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_TINKERFLAG_NOT_SUPPORT);
        aLR = chfVar.a(cfr.eaL, chfVar.b("1", "getPPS", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "[Ljava.lang.String;"), 162);
        aLS = chfVar.a(cfr.eaL, chfVar.b("1", "getavcDecoderConfigurationRecord", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "com.mp4parser.iso14496.part15.AvcDecoderConfigurationRecord"), 167);
        aMC = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "java.lang.String"), 172);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getAvcLevelIndication", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "int"), 56);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getLengthSizeMinusOne", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "int"), 60);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getSequenceParameterSets", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "java.util.List"), 64);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getPictureParameterSets", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "", "", "", "java.util.List"), 68);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setConfigurationVersion", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "int", "configurationVersion", "", "void"), 72);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "setAvcProfileIndication", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "int", "avcProfileIndication", "", "void"), 76);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setProfileCompatibility", "com.mp4parser.iso14496.part15.AvcConfigurationBox", "int", "profileCompatibility", "", "void"), 80);
    }

    public bms() {
        super(TYPE);
        this.biQ = new AvcDecoderConfigurationRecord();
    }

    public int aDw() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.biQ.dyj;
    }

    public int aDx() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.biQ.dyk;
    }

    public int aDy() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.biQ.dyl;
    }

    public int aDz() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.biQ.dym;
    }

    public int Mn() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.biQ.dyn;
    }

    public List<byte[]> aDA() {
        aau.JG().a(chf.a(aKt, this, this));
        return Collections.unmodifiableList(this.biQ.dyo);
    }

    public List<byte[]> aDB() {
        aau.JG().a(chf.a(aKu, this, this));
        return Collections.unmodifiableList(this.biQ.dyp);
    }

    public void pC(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.biQ.dyj = i;
    }

    public void pD(int i) {
        aau.JG().a(chf.a(aKB, this, this, cgs.sL(i)));
        this.biQ.dyk = i;
    }

    public void pE(int i) {
        aau.JG().a(chf.a(aKH, this, this, cgs.sL(i)));
        this.biQ.dyl = i;
    }

    public void pF(int i) {
        aau.JG().a(chf.a(aLf, this, this, cgs.sL(i)));
        this.biQ.dym = i;
    }

    public void pG(int i) {
        aau.JG().a(chf.a(aLg, this, this, cgs.sL(i)));
        this.biQ.dyn = i;
    }

    public void bI(List<byte[]> list) {
        aau.JG().a(chf.a(aLC, this, this, list));
        this.biQ.dyo = list;
    }

    public void bJ(List<byte[]> list) {
        aau.JG().a(chf.a(aLD, this, this, list));
        this.biQ.dyp = list;
    }

    public int aDC() {
        aau.JG().a(chf.a(aLE, this, this));
        return this.biQ.dyr;
    }

    public void pH(int i) {
        aau.JG().a(chf.a(aLF, this, this, cgs.sL(i)));
        this.biQ.dyr = i;
    }

    public int aDD() {
        aau.JG().a(chf.a(aLG, this, this));
        return this.biQ.dys;
    }

    public void pI(int i) {
        aau.JG().a(chf.a(aLH, this, this, cgs.sL(i)));
        this.biQ.dys = i;
    }

    public int aDE() {
        aau.JG().a(chf.a(aLI, this, this));
        return this.biQ.dyt;
    }

    public void pJ(int i) {
        aau.JG().a(chf.a(aLJ, this, this, cgs.sL(i)));
        this.biQ.dyt = i;
    }

    public List<byte[]> aDF() {
        aau.JG().a(chf.a(aLK, this, this));
        return this.biQ.dyu;
    }

    public void bK(List<byte[]> list) {
        aau.JG().a(chf.a(aLL, this, this, list));
        this.biQ.dyu = list;
    }

    public boolean aDG() {
        aau.JG().a(chf.a(aLM, this, this));
        return this.biQ.dyq;
    }

    public void fJ(boolean z) {
        aau.JG().a(chf.a(aLN, this, this, cgs.gP(z)));
        this.biQ.dyq = z;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        this.biQ = new AvcDecoderConfigurationRecord(byteBuffer);
    }

    @Override // def.aal
    public long BS() {
        aau.JG().a(chf.a(aLO, this, this));
        return this.biQ.BS();
    }

    @Override // def.aal
    public void B(ByteBuffer byteBuffer) {
        aau.JG().a(chf.a(aLP, this, this, byteBuffer));
        this.biQ.B(byteBuffer);
    }

    public String[] Mo() {
        aau.JG().a(chf.a(aLQ, this, this));
        return this.biQ.Mo();
    }

    public String[] Mp() {
        aau.JG().a(chf.a(aLR, this, this));
        return this.biQ.Mp();
    }

    public bmt aDH() {
        aau.JG().a(chf.a(aLS, this, this));
        return this.biQ;
    }

    public String toString() {
        aau.JG().a(chf.a(aMC, this, this));
        return "AvcConfigurationBox{avcDecoderConfigurationRecord=" + this.biQ + '}';
    }
}
