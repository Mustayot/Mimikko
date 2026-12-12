/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.acg
 * 原始类名 : MLPSpecificBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/acg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: MLPSpecificBox.java */
/* loaded from: classes3.dex */
public class MLPSpecificBox extends AbstractBox {
    public static final String TYPE = "dmlp";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    int aNp;
    int bhN;
    int bhO;
    int bhP;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("MLPSpecificBox.java", acg.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getFormat_info", "com.googlecode.mp4parser.boxes.MLPSpecificBox", "", "", "", "int"), 49);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setFormat_info", "com.googlecode.mp4parser.boxes.MLPSpecificBox", "int", "format_info", "", "void"), 53);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getPeak_data_rate", "com.googlecode.mp4parser.boxes.MLPSpecificBox", "", "", "", "int"), 57);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setPeak_data_rate", "com.googlecode.mp4parser.boxes.MLPSpecificBox", "int", "peak_data_rate", "", "void"), 61);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved", "com.googlecode.mp4parser.boxes.MLPSpecificBox", "", "", "", "int"), 65);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved", "com.googlecode.mp4parser.boxes.MLPSpecificBox", "int", "reserved", "", "void"), 69);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved2", "com.googlecode.mp4parser.boxes.MLPSpecificBox", "", "", "", "int"), 73);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved2", "com.googlecode.mp4parser.boxes.MLPSpecificBox", "int", "reserved2", "", "void"), 77);
    }

    @Override // def.aal
    protected long BS() {
        return 10L;
    }

    public acg() {
        super(TYPE);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        aev aevVar = new BitReaderBuffer(byteBuffer);
        this.bhO = aevVar.gK(32);
        this.bhP = aevVar.gK(15);
        this.aNp = aevVar.gK(1);
        this.bhN = aevVar.gK(32);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        aew aewVar = new BitWriterBuffer(byteBuffer);
        aewVar.aS(this.bhO, 32);
        aewVar.aS(this.bhP, 15);
        aewVar.aS(this.aNp, 1);
        aewVar.aS(this.bhN, 32);
    }

    public int Ln() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bhO;
    }

    public void fW(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.bhO = i;
    }

    public int Lo() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bhP;
    }

    public void fX(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.bhP = i;
    }

    public int Dd() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aNp;
    }

    public void dz(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.aNp = i;
    }

    public int Lp() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.bhN;
    }

    public void fY(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.bhN = i;
    }
}
