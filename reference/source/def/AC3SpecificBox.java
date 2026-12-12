/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.acb
 * 原始类名 : AC3SpecificBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/acb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AC3SpecificBox.java */
/* loaded from: classes3.dex */
public class AC3SpecificBox extends AbstractBox {
    public static final String TYPE = "dac3";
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
    private static final /* synthetic */ cfr.b aLf = null;
    private static final /* synthetic */ cfr.b aLg = null;
    int aNp;
    int bhi;
    int bhj;
    int bhk;
    int bhl;
    int bhm;
    int bhn;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AC3SpecificBox.java", acb.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getFscod", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "", "", "", "int"), 55);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setFscod", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "int", "fscod", "", "void"), 59);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getBitRateCode", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "", "", "", "int"), 95);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setBitRateCode", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "int", "bitRateCode", "", "void"), 99);
        aLC = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "", "", "", "int"), 103);
        aLD = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "int", "reserved", "", "void"), 107);
        aLE = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "", "", "", "java.lang.String"), 112);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getBsid", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "", "", "", "int"), 63);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setBsid", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "int", "bsid", "", "void"), 67);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getBsmod", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "", "", "", "int"), 71);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setBsmod", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "int", "bsmod", "", "void"), 75);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getAcmod", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "", "", "", "int"), 79);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setAcmod", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "int", "acmod", "", "void"), 83);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getLfeon", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "", "", "", "int"), 87);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setLfeon", "com.googlecode.mp4parser.boxes.AC3SpecificBox", "int", "lfeon", "", "void"), 91);
    }

    @Override // def.aal
    protected long BS() {
        return 3L;
    }

    public acb() {
        super(TYPE);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        aev aevVar = new BitReaderBuffer(byteBuffer);
        this.bhi = aevVar.gK(2);
        this.bhj = aevVar.gK(5);
        this.bhk = aevVar.gK(3);
        this.bhl = aevVar.gK(3);
        this.bhm = aevVar.gK(1);
        this.bhn = aevVar.gK(5);
        this.aNp = aevVar.gK(5);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        aew aewVar = new BitWriterBuffer(byteBuffer);
        aewVar.aS(this.bhi, 2);
        aewVar.aS(this.bhj, 5);
        aewVar.aS(this.bhk, 3);
        aewVar.aS(this.bhl, 3);
        aewVar.aS(this.bhm, 1);
        aewVar.aS(this.bhn, 5);
        aewVar.aS(this.aNp, 5);
    }

    public int KI() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bhi;
    }

    public void fA(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.bhi = i;
    }

    public int KJ() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bhj;
    }

    public void fB(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.bhj = i;
    }

    public int KK() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.bhk;
    }

    public void fC(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.bhk = i;
    }

    public int KL() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.bhl;
    }

    public void fD(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.bhl = i;
    }

    public int KM() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.bhm;
    }

    public void fE(int i) {
        aau.JG().a(chf.a(aKH, this, this, cgs.sL(i)));
        this.bhm = i;
    }

    public int KN() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.bhn;
    }

    public void fF(int i) {
        aau.JG().a(chf.a(aLg, this, this, cgs.sL(i)));
        this.bhn = i;
    }

    public int Dd() {
        aau.JG().a(chf.a(aLC, this, this));
        return this.aNp;
    }

    public void dz(int i) {
        aau.JG().a(chf.a(aLD, this, this, cgs.sL(i)));
        this.aNp = i;
    }

    public String toString() {
        aau.JG().a(chf.a(aLE, this, this));
        return "AC3SpecificBox{fscod=" + this.bhi + ", bsid=" + this.bhj + ", bsmod=" + this.bhk + ", acmod=" + this.bhl + ", lfeon=" + this.bhm + ", bitRateCode=" + this.bhn + ", reserved=" + this.aNp + '}';
    }
}
