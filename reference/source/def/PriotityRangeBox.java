/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmw
 * 原始类名 : PriotityRangeBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: PriotityRangeBox.java */
/* loaded from: classes3.dex */
public class PriotityRangeBox extends AbstractBox {
    public static final String TYPE = "svpr";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    int aOd;
    int bhN;
    int dyZ;
    int dza;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("PriotityRangeBox.java", bmw.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved1", "com.mp4parser.iso14496.part15.PriotityRangeBox", "", "", "", "int"), 45);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved1", "com.mp4parser.iso14496.part15.PriotityRangeBox", "int", "reserved1", "", "void"), 49);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getMin_priorityId", "com.mp4parser.iso14496.part15.PriotityRangeBox", "", "", "", "int"), 53);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setMin_priorityId", "com.mp4parser.iso14496.part15.PriotityRangeBox", "int", "min_priorityId", "", "void"), 57);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getReserved2", "com.mp4parser.iso14496.part15.PriotityRangeBox", "", "", "", "int"), 61);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setReserved2", "com.mp4parser.iso14496.part15.PriotityRangeBox", "int", "reserved2", "", "void"), 65);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getMax_priorityId", "com.mp4parser.iso14496.part15.PriotityRangeBox", "", "", "", "int"), 69);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setMax_priorityId", "com.mp4parser.iso14496.part15.PriotityRangeBox", "int", "max_priorityId", "", "void"), 73);
    }

    @Override // def.aal
    protected long BS() {
        return 2L;
    }

    public bmw() {
        super(TYPE);
        this.aOd = 0;
        this.bhN = 0;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        so.f(byteBuffer, (this.aOd << 6) + this.dyZ);
        so.f(byteBuffer, (this.bhN << 6) + this.dza);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        this.dyZ = sm.r(byteBuffer);
        this.aOd = (this.dyZ & 192) >> 6;
        this.dyZ &= 63;
        this.dza = sm.r(byteBuffer);
        this.bhN = (this.dza & 192) >> 6;
        this.dza &= 63;
    }

    public int Fq() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aOd;
    }

    public void em(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.aOd = i;
    }

    public int aDZ() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.dyZ;
    }

    public void pS(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.dyZ = i;
    }

    public int Lp() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.bhN;
    }

    public void fY(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.bhN = i;
    }

    public int aEa() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.dza;
    }

    public void pT(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.dza = i;
    }
}
