/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ace
 * 原始类名 : DTSSpecificBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ace.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.android.launcher3.pageindicators.PageIndicatorLineCaret;
import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: DTSSpecificBox.java */
/* loaded from: classes3.dex */
public class DTSSpecificBox extends AbstractBox {
    public static final String TYPE = "ddts";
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
    private static final /* synthetic */ cfr.b bhH = null;
    private static final /* synthetic */ cfr.b bhI = null;
    int aNp;
    long bbT;
    long bbU;
    int bhA;
    int bhB;
    int bhC;
    int bhD;
    int bhE;
    int bhF;
    int bhG;
    long bhu;
    int bhv;
    int bhw;
    int bhx;
    int bhy;
    int bhz;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("DTSSpecificBox.java", ace.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getAvgBitRate", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "long"), 89);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setAvgBitRate", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "long", "avgBitRate", "", "void"), 93);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getStreamConstruction", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), 129);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setStreamConstruction", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "streamConstruction", "", "void"), 133);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "getCoreLFEPresent", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), 137);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setCoreLFEPresent", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "coreLFEPresent", "", "void"), 141);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "getCoreLayout", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), 145);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "setCoreLayout", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "coreLayout", "", "void"), 149);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "getCoreSize", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_APK_TINKER_ID_NOT_FOUND);
        aLH = chfVar.a(cfr.eaL, chfVar.b("1", "setCoreSize", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "coreSize", "", "void"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_RES_META);
        aLI = chfVar.a(cfr.eaL, chfVar.b("1", "getStereoDownmix", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), 161);
        aLJ = chfVar.a(cfr.eaL, chfVar.b("1", "setStereoDownmix", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "stereoDownmix", "", "void"), PageIndicatorLineCaret.aha);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getDTSSamplingFrequency", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "long"), 97);
        aLK = chfVar.a(cfr.eaL, chfVar.b("1", "getRepresentationType", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), 169);
        aLL = chfVar.a(cfr.eaL, chfVar.b("1", "setRepresentationType", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "representationType", "", "void"), 173);
        aLM = chfVar.a(cfr.eaL, chfVar.b("1", "getChannelLayout", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), 177);
        aLN = chfVar.a(cfr.eaL, chfVar.b("1", "setChannelLayout", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "channelLayout", "", "void"), TinkerReport.KEY_APPLIED_PATCH_FILE_EXTRACT);
        aLO = chfVar.a(cfr.eaL, chfVar.b("1", "getMultiAssetFlag", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), 185);
        aLP = chfVar.a(cfr.eaL, chfVar.b("1", "setMultiAssetFlag", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "multiAssetFlag", "", "void"), 189);
        aLQ = chfVar.a(cfr.eaL, chfVar.b("1", "getLBRDurationMod", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), 193);
        aLR = chfVar.a(cfr.eaL, chfVar.b("1", "setLBRDurationMod", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "LBRDurationMod", "", "void"), 197);
        aLS = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), TinkerReport.KEY_APPLIED_SUCC_COST_10S_LESS);
        aMC = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "reserved", "", "void"), TinkerReport.KEY_APPLIED_FAIL_COST_5S_LESS);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setDTSSamplingFrequency", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "long", "DTSSamplingFrequency", "", "void"), 101);
        bhH = chfVar.a(cfr.eaL, chfVar.b("1", "getReservedBoxPresent", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), TinkerReport.KEY_APPLIED_FAIL_COST_OTHER);
        bhI = chfVar.a(cfr.eaL, chfVar.b("1", "setReservedBoxPresent", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "reservedBoxPresent", "", "void"), 213);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getMaxBitRate", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "long"), 105);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setMaxBitRate", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "long", "maxBitRate", "", "void"), 109);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getPcmSampleDepth", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), 113);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setPcmSampleDepth", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "pcmSampleDepth", "", "void"), 117);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getFrameDuration", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "", "", "", "int"), 121);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setFrameDuration", "com.googlecode.mp4parser.boxes.DTSSpecificBox", "int", "frameDuration", "", "void"), 125);
    }

    @Override // def.aal
    protected long BS() {
        return 20L;
    }

    public ace() {
        super(TYPE);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        this.bhu = sm.n(byteBuffer);
        this.bbT = sm.n(byteBuffer);
        this.bbU = sm.n(byteBuffer);
        this.bhv = sm.r(byteBuffer);
        aev aevVar = new BitReaderBuffer(byteBuffer);
        this.bhw = aevVar.gK(2);
        this.bhx = aevVar.gK(5);
        this.bhy = aevVar.gK(1);
        this.bhz = aevVar.gK(6);
        this.bhA = aevVar.gK(14);
        this.bhB = aevVar.gK(1);
        this.bhC = aevVar.gK(3);
        this.bhD = aevVar.gK(16);
        this.bhE = aevVar.gK(1);
        this.bhF = aevVar.gK(1);
        this.bhG = aevVar.gK(1);
        this.aNp = aevVar.gK(5);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        so.b(byteBuffer, this.bhu);
        so.b(byteBuffer, this.bbT);
        so.b(byteBuffer, this.bbU);
        so.f(byteBuffer, this.bhv);
        aew aewVar = new BitWriterBuffer(byteBuffer);
        aewVar.aS(this.bhw, 2);
        aewVar.aS(this.bhx, 5);
        aewVar.aS(this.bhy, 1);
        aewVar.aS(this.bhz, 6);
        aewVar.aS(this.bhA, 14);
        aewVar.aS(this.bhB, 1);
        aewVar.aS(this.bhC, 3);
        aewVar.aS(this.bhD, 16);
        aewVar.aS(this.bhE, 1);
        aewVar.aS(this.bhF, 1);
        aewVar.aS(this.bhG, 1);
        aewVar.aS(this.aNp, 5);
    }

    public long KV() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bbU;
    }

    public void bj(long j) {
        aau.JG().a(chf.a(aKp, this, this, cgs.dU(j)));
        this.bbU = j;
    }

    public long KW() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bhu;
    }

    public void bk(long j) {
        aau.JG().a(chf.a(aKr, this, this, cgs.dU(j)));
        this.bhu = j;
    }

    public long KX() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.bbT;
    }

    public void bl(long j) {
        aau.JG().a(chf.a(aKt, this, this, cgs.dU(j)));
        this.bbT = j;
    }

    public int KY() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.bhv;
    }

    public void fI(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.bhv = i;
    }

    public int KZ() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.bhw;
    }

    public void fJ(int i) {
        aau.JG().a(chf.a(aKH, this, this, cgs.sL(i)));
        this.bhw = i;
    }

    public int La() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.bhx;
    }

    public void fK(int i) {
        aau.JG().a(chf.a(aLg, this, this, cgs.sL(i)));
        this.bhx = i;
    }

    public int Lb() {
        aau.JG().a(chf.a(aLC, this, this));
        return this.bhy;
    }

    public void fL(int i) {
        aau.JG().a(chf.a(aLD, this, this, cgs.sL(i)));
        this.bhy = i;
    }

    public int Lc() {
        aau.JG().a(chf.a(aLE, this, this));
        return this.bhz;
    }

    public void fM(int i) {
        aau.JG().a(chf.a(aLF, this, this, cgs.sL(i)));
        this.bhz = i;
    }

    public int Ld() {
        aau.JG().a(chf.a(aLG, this, this));
        return this.bhA;
    }

    public void fN(int i) {
        aau.JG().a(chf.a(aLH, this, this, cgs.sL(i)));
        this.bhA = i;
    }

    public int Le() {
        aau.JG().a(chf.a(aLI, this, this));
        return this.bhB;
    }

    public void fO(int i) {
        aau.JG().a(chf.a(aLJ, this, this, cgs.sL(i)));
        this.bhB = i;
    }

    public int Lf() {
        aau.JG().a(chf.a(aLK, this, this));
        return this.bhC;
    }

    public void fP(int i) {
        aau.JG().a(chf.a(aLL, this, this, cgs.sL(i)));
        this.bhC = i;
    }

    public int Lg() {
        aau.JG().a(chf.a(aLM, this, this));
        return this.bhD;
    }

    public void fQ(int i) {
        aau.JG().a(chf.a(aLN, this, this, cgs.sL(i)));
        this.bhD = i;
    }

    public int Lh() {
        aau.JG().a(chf.a(aLO, this, this));
        return this.bhE;
    }

    public void fR(int i) {
        aau.JG().a(chf.a(aLP, this, this, cgs.sL(i)));
        this.bhE = i;
    }

    public int Li() {
        aau.JG().a(chf.a(aLQ, this, this));
        return this.bhF;
    }

    public void fS(int i) {
        aau.JG().a(chf.a(aLR, this, this, cgs.sL(i)));
        this.bhF = i;
    }

    public int Dd() {
        aau.JG().a(chf.a(aLS, this, this));
        return this.aNp;
    }

    public void dz(int i) {
        aau.JG().a(chf.a(aMC, this, this, cgs.sL(i)));
        this.aNp = i;
    }

    public int Lj() {
        aau.JG().a(chf.a(bhH, this, this));
        return this.bhG;
    }

    public void fT(int i) {
        aau.JG().a(chf.a(bhI, this, this, cgs.sL(i)));
        this.bhG = i;
    }

    @aaw
    public int[] Lk() {
        int i;
        int i2;
        int Lg = Lg();
        if ((Lg & 1) == 1) {
            i = 1;
            i2 = 4;
        } else {
            i = 0;
            i2 = 0;
        }
        if ((Lg & 2) == 2) {
            i += 2;
            i2 = i2 | 1 | 2;
        }
        if ((Lg & 4) == 4) {
            i += 2;
            i2 = i2 | 16 | 32;
        }
        if ((Lg & 8) == 8) {
            i++;
            i2 |= 8;
        }
        if ((Lg & 16) == 16) {
            i++;
            i2 |= 256;
        }
        if ((Lg & 32) == 32) {
            i += 2;
            i2 = i2 | 4096 | 16384;
        }
        if ((Lg & 64) == 64) {
            i += 2;
            i2 = i2 | 16 | 32;
        }
        if ((Lg & 128) == 128) {
            i++;
            i2 |= 8192;
        }
        if ((Lg & 256) == 256) {
            i++;
            i2 |= 2048;
        }
        if ((Lg & 512) == 512) {
            i += 2;
            i2 = i2 | 64 | 128;
        }
        if ((Lg & 1024) == 1024) {
            i += 2;
            i2 = i2 | 512 | 1024;
        }
        if ((Lg & 2048) == 2048) {
            i += 2;
            i2 = i2 | 16 | 32;
        }
        if ((Lg & 4096) == 4096) {
            i++;
            i2 |= 8;
        }
        if ((Lg & 8192) == 8192) {
            i += 2;
            i2 = i2 | 16 | 32;
        }
        if ((Lg & 16384) == 16384) {
            i++;
            i2 |= 65536;
        }
        if ((32768 & Lg) == 32768) {
            i += 2;
            i2 = 131072 | 32768 | i2;
        }
        if ((65536 & Lg) == 65536) {
            i++;
        }
        if ((Lg & 131072) == 131072) {
            i += 2;
        }
        return new int[]{i, i2};
    }
}
