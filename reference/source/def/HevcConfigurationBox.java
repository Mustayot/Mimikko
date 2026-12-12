/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmu
 * 原始类名 : HevcConfigurationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.HevcDecoderConfigurationRecord;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.List;

/* compiled from: HevcConfigurationBox.java */
/* loaded from: classes3.dex */
public class HevcConfigurationBox extends AbstractBox {
    public static final String TYPE = "hvcC";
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
    private bmv dyA;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("HevcConfigurationBox.java", bmu.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getHevcDecoderConfigurationRecord", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "com.mp4parser.iso14496.part15.HevcDecoderConfigurationRecord"), 36);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setHevcDecoderConfigurationRecord", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "com.mp4parser.iso14496.part15.HevcDecoderConfigurationRecord", "hevcDecoderConfigurationRecord", "", "void"), 40);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getGeneral_level_idc", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 88);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "getMin_spatial_segmentation_idc", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 92);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "getParallelismType", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 96);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "getChromaFormat", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 100);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "getBitDepthLumaMinus8", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 104);
        aLF = chfVar.a(cfr.eaL, chfVar.b("1", "getBitDepthChromaMinus8", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 108);
        aLG = chfVar.a(cfr.eaL, chfVar.b("1", "getAvgFrameRate", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 112);
        aLH = chfVar.a(cfr.eaL, chfVar.b("1", "getNumTemporalLayers", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 116);
        aLI = chfVar.a(cfr.eaL, chfVar.b("1", "getLengthSizeMinusOne", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 120);
        aLJ = chfVar.a(cfr.eaL, chfVar.b("1", "isTemporalIdNested", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "boolean"), TinkerReport.KEY_APPLIED_INFO_CORRUPTED);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "equals", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "java.lang.Object", "o", "", "boolean"), 45);
        aLK = chfVar.a(cfr.eaL, chfVar.b("1", "getConstantFrameRate", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 128);
        aLL = chfVar.a(cfr.eaL, chfVar.b("1", "getArrays", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "java.util.List"), 132);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "hashCode", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 58);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getConfigurationVersion", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 63);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getGeneral_profile_space", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 67);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "isGeneral_tier_flag", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "boolean"), 71);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "getGeneral_profile_idc", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "int"), 76);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getGeneral_profile_compatibility_flags", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "long"), 80);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "getGeneral_constraint_indicator_flags", "com.mp4parser.iso14496.part15.HevcConfigurationBox", "", "", "", "long"), 84);
    }

    public bmu() {
        super(TYPE);
        this.dyA = new HevcDecoderConfigurationRecord();
    }

    @Override // def.aal
    protected long BS() {
        return this.dyA.getSize();
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        this.dyA.ah(byteBuffer);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        this.dyA.H(byteBuffer);
    }

    public bmv aDI() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.dyA;
    }

    public void a(bmv bmvVar) {
        aau.JG().a(chf.a(aKp, this, this, bmvVar));
        this.dyA = bmvVar;
    }

    public boolean equals(Object obj) {
        aau.JG().a(chf.a(aKq, this, this, obj));
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        bmu bmuVar = (bmu) obj;
        return this.dyA == null ? bmuVar.dyA == null : this.dyA.equals(bmuVar.dyA);
    }

    public int hashCode() {
        aau.JG().a(chf.a(aKr, this, this));
        if (this.dyA != null) {
            return this.dyA.hashCode();
        }
        return 0;
    }

    public int aDw() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.dyA.dyj;
    }

    public int aDJ() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.dyA.dyB;
    }

    public boolean aDK() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.dyA.dyC;
    }

    public int aDL() {
        aau.JG().a(chf.a(aKA, this, this));
        return this.dyA.dyD;
    }

    public long aDM() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.dyA.dyE;
    }

    public long aDN() {
        aau.JG().a(chf.a(aKH, this, this));
        return this.dyA.dyF;
    }

    public int aDO() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.dyA.dyG;
    }

    public int aDP() {
        aau.JG().a(chf.a(aLg, this, this));
        return this.dyA.dyH;
    }

    public int aDQ() {
        aau.JG().a(chf.a(aLC, this, this));
        return this.dyA.dyI;
    }

    public int aDC() {
        aau.JG().a(chf.a(aLD, this, this));
        return this.dyA.dyr;
    }

    public int aDD() {
        aau.JG().a(chf.a(aLE, this, this));
        return this.dyA.dys;
    }

    public int aDE() {
        aau.JG().a(chf.a(aLF, this, this));
        return this.dyA.dyt;
    }

    public int aDR() {
        aau.JG().a(chf.a(aLG, this, this));
        return this.dyA.dyM;
    }

    public int aDS() {
        aau.JG().a(chf.a(aLH, this, this));
        return this.dyA.dyO;
    }

    public int Mn() {
        aau.JG().a(chf.a(aLI, this, this));
        return this.dyA.dyn;
    }

    public boolean aDT() {
        aau.JG().a(chf.a(aLJ, this, this));
        return this.dyA.dyP;
    }

    public int aDU() {
        aau.JG().a(chf.a(aLK, this, this));
        return this.dyA.dyN;
    }

    public List<bmv.a> KB() {
        aau.JG().a(chf.a(aLL, this, this));
        return this.dyA.dyQ;
    }
}
