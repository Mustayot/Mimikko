/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmq
 * 原始类名 : SampleAuxiliaryInformationOffsetsBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: SampleAuxiliaryInformationOffsetsBox.java */
/* loaded from: classes3.dex */
public class SampleAuxiliaryInformationOffsetsBox extends AbstractFullBox {
    public static final String TYPE = "saio";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private long[] dye;
    private String dyf;
    private String dyg;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SampleAuxiliaryInformationOffsetsBox.java", bmq.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getAuxInfoType", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationOffsetsBox", "", "", "", "java.lang.String"), 107);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setAuxInfoType", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationOffsetsBox", "java.lang.String", "auxInfoType", "", "void"), 111);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getAuxInfoTypeParameter", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationOffsetsBox", "", "", "", "java.lang.String"), 115);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setAuxInfoTypeParameter", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationOffsetsBox", "java.lang.String", "auxInfoTypeParameter", "", "void"), 119);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getOffsets", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationOffsetsBox", "", "", "", "[J"), TinkerReport.KEY_APPLIED_DEXOPT_FORMAT);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setOffsets", "com.mp4parser.iso14496.part12.SampleAuxiliaryInformationOffsetsBox", "[J", "offsets", "", "void"), 127);
    }

    public bmq() {
        super(TYPE);
        this.dye = new long[0];
    }

    @Override // def.aal
    protected long BS() {
        return (getVersion() == 0 ? this.dye.length * 4 : this.dye.length * 8) + 8 + ((getFlags() & 1) != 1 ? 0 : 8);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        if ((getFlags() & 1) == 1) {
            byteBuffer.put(sl.bk(this.dyf));
            byteBuffer.put(sl.bk(this.dyg));
        }
        so.b(byteBuffer, this.dye.length);
        for (long j : this.dye) {
            Long valueOf = Long.valueOf(j);
            if (getVersion() == 0) {
                so.b(byteBuffer, valueOf.longValue());
            } else {
                so.a(byteBuffer, valueOf.longValue());
            }
        }
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        if ((getFlags() & 1) == 1) {
            this.dyf = sm.y(byteBuffer);
            this.dyg = sm.y(byteBuffer);
        }
        int bA = agv.bA(sm.n(byteBuffer));
        this.dye = new long[bA];
        for (int i = 0; i < bA; i++) {
            if (getVersion() == 0) {
                this.dye[i] = sm.n(byteBuffer);
            } else {
                this.dye[i] = sm.t(byteBuffer);
            }
        }
    }

    public String aDq() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.dyf;
    }

    public void lS(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.dyf = str;
    }

    public String aDr() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.dyg;
    }

    public void lT(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.dyg = str;
    }

    public long[] aDs() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.dye;
    }

    public void i(long[] jArr) {
        aau.JG().a(chf.a(aKt, this, this, jArr));
        this.dye = jArr;
    }
}
