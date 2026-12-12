/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aei
 * 原始类名 : AvcNalUnitStorageBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aei.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.List;

/* compiled from: AvcNalUnitStorageBox.java */
/* loaded from: classes3.dex */
public class AvcNalUnitStorageBox extends AbstractBox {
    public static final String TYPE = "avcn";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    bmt biQ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AvcNalUnitStorageBox.java", aei.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getAvcDecoderConfigurationRecord", "com.googlecode.mp4parser.boxes.basemediaformat.AvcNalUnitStorageBox", "", "", "", "com.mp4parser.iso14496.part15.AvcDecoderConfigurationRecord"), 44);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getLengthSizeMinusOne", "com.googlecode.mp4parser.boxes.basemediaformat.AvcNalUnitStorageBox", "", "", "", "int"), 49);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getSPS", "com.googlecode.mp4parser.boxes.basemediaformat.AvcNalUnitStorageBox", "", "", "", "[Ljava.lang.String;"), 53);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getPPS", "com.googlecode.mp4parser.boxes.basemediaformat.AvcNalUnitStorageBox", "", "", "", "[Ljava.lang.String;"), 57);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getSequenceParameterSetsAsStrings", "com.googlecode.mp4parser.boxes.basemediaformat.AvcNalUnitStorageBox", "", "", "", "java.util.List"), 61);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getSequenceParameterSetExtsAsStrings", "com.googlecode.mp4parser.boxes.basemediaformat.AvcNalUnitStorageBox", "", "", "", "java.util.List"), 65);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getPictureParameterSetsAsStrings", "com.googlecode.mp4parser.boxes.basemediaformat.AvcNalUnitStorageBox", "", "", "", "java.util.List"), 69);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.basemediaformat.AvcNalUnitStorageBox", "", "", "", "java.lang.String"), 89);
    }

    public aei() {
        super(TYPE);
    }

    public aei(bms bmsVar) {
        super(TYPE);
        this.biQ = bmsVar.aDH();
    }

    public bmt Mm() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.biQ;
    }

    public int Mn() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.biQ.dyn;
    }

    public String[] Mo() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.biQ.Mo();
    }

    public String[] Mp() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.biQ.Mp();
    }

    public List<String> Mq() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.biQ.Mq();
    }

    public List<String> Mr() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.biQ.Mr();
    }

    public List<String> Ms() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.biQ.Ms();
    }

    @Override // def.aal
    protected long BS() {
        return this.biQ.BS();
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        this.biQ = new AvcDecoderConfigurationRecord(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        this.biQ.B(byteBuffer);
    }

    public String toString() {
        aau.JG().a(chf.a(aKA, this, this));
        return "AvcNalUnitStorageBox{SPS=" + this.biQ.Mq() + ",PPS=" + this.biQ.Ms() + ",lengthSize=" + (this.biQ.dyn + 1) + '}';
    }
}
