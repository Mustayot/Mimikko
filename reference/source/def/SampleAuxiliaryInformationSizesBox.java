/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmr
 * 原始类名 : SampleAuxiliaryInformationSizesBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Arrays;

/* compiled from: SampleAuxiliaryInformationSizesBox.java */
/* loaded from: classes3.dex */
public class SampleAuxiliaryInformationSizesBox extends AbstractFullBox {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String TYPE = "saiz";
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
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    private int aMg;
    private String dyf;
    private String dyg;
    private short dyh;
    private short[] dyi;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SampleAuxiliaryInformationSizesBox.java", bmr.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getSize", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "int", "index", "", "short"), 57);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getAuxInfoType", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "", "", "", "java.lang.String"), 107);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleCount", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "int", "sampleCount", "", "void"), 144);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "", "", "", "java.lang.String"), 149);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setAuxInfoType", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "java.lang.String", "auxInfoType", "", "void"), 111);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getAuxInfoTypeParameter", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "", "", "", "java.lang.String"), 115);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "setAuxInfoTypeParameter", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "java.lang.String", "auxInfoTypeParameter", "", "void"), 119);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultSampleInfoSize", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "", "", "", "int"), TinkerReport.KEY_APPLIED_DEXOPT_FORMAT);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultSampleInfoSize", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "int", "defaultSampleInfoSize", "", "void"), 127);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleInfoSizes", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "", "", "", "[S"), 132);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleInfoSizes", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "[S", "sampleInfoSizes", "", "void"), 136);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleCount", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationSizesBox", "", "", "", "int"), 140);
    }

    public bmr() {
        super(TYPE);
        this.dyi = new short[0];
    }

    @Override // def.aal
    protected long BS() {
        return ((getFlags() & 1) == 1 ? 12 : 4) + 5 + (this.dyh == 0 ? this.dyi.length : 0);
    }

    public short pz(int i) {
        aau.JG().a(chf.a(aKo, this, this, cgs.sL(i)));
        if (aDt() == 0) {
            return this.dyi[i];
        }
        return this.dyh;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        if ((getFlags() & 1) == 1) {
            byteBuffer.put(sl.bk(this.dyf));
            byteBuffer.put(sl.bk(this.dyg));
        }
        so.f(byteBuffer, this.dyh);
        if (this.dyh == 0) {
            so.b(byteBuffer, this.dyi.length);
            for (short s : this.dyi) {
                so.f(byteBuffer, s);
            }
            return;
        }
        so.b(byteBuffer, this.aMg);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        if ((getFlags() & 1) == 1) {
            this.dyf = sm.y(byteBuffer);
            this.dyg = sm.y(byteBuffer);
        }
        this.dyh = (short) sm.r(byteBuffer);
        this.aMg = agv.bA(sm.n(byteBuffer));
        if (this.dyh == 0) {
            this.dyi = new short[this.aMg];
            for (int i = 0; i < this.aMg; i++) {
                this.dyi[i] = (short) sm.r(byteBuffer);
            }
        }
    }

    public String aDq() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.dyf;
    }

    public void lS(String str) {
        aau.JG().a(chf.a(aKq, this, this, str));
        this.dyf = str;
    }

    public String aDr() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.dyg;
    }

    public void lT(String str) {
        aau.JG().a(chf.a(aKs, this, this, str));
        this.dyg = str;
    }

    public int aDt() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.dyh;
    }

    public void pA(int i) {
        aau.JG().a(chf.a(aKu, this, this, cgs.sL(i)));
        this.dyh = (short) i;
    }

    public short[] aDu() {
        aau.JG().a(chf.a(aKA, this, this));
        return Arrays.copyOf(this.dyi, this.dyi.length);
    }

    public void c(short[] sArr) {
        aau.JG().a(chf.a(aKB, this, this, sArr));
        this.dyi = Arrays.copyOf(sArr, sArr.length);
    }

    public int aDv() {
        aau.JG().a(chf.a(aKH, this, this));
        return this.aMg;
    }

    public void pB(int i) {
        aau.JG().a(chf.a(aLf, this, this, cgs.sL(i)));
        this.aMg = i;
    }

    public String toString() {
        aau.JG().a(chf.a(aLg, this, this));
        return "SampleAuxiliaryInformationSizesBox{defaultSampleInfoSize=" + ((int) this.dyh) + ", sampleCount=" + this.aMg + ", auxInfoType='" + this.dyf + "', auxInfoTypeParameter='" + this.dyg + "'}";
    }
}
