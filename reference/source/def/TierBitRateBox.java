/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bnb
 * 原始类名 : TierBitRateBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bnb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: TierBitRateBox.java */
/* loaded from: classes3.dex */
public class TierBitRateBox extends AbstractBox {
    public static final String TYPE = "tibr";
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
    long bbT;
    long bbU;
    long dzm;
    long dzn;
    long dzo;
    long dzp;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TierBitRateBox.java", bnb.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getBaseBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "", "", "", "long"), 52);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setBaseBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "long", "baseBitRate", "", "void"), 56);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "getTierAvgBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "", "", "", "long"), 92);
        aLg = chfVar.a(cfr.eaL, chfVar.b("1", "setTierAvgBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "long", "tierAvgBitRate", "", "void"), 96);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getMaxBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "", "", "", "long"), 60);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setMaxBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "long", "maxBitRate", "", "void"), 64);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getAvgBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "", "", "", "long"), 68);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setAvgBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "long", "avgBitRate", "", "void"), 72);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getTierBaseBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "", "", "", "long"), 76);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setTierBaseBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "long", "tierBaseBitRate", "", "void"), 80);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "getTierMaxBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "", "", "", "long"), 84);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setTierMaxBitRate", "com.mp4parser.iso14496.part15.TierBitRateBox", "long", "tierMaxBitRate", "", "void"), 88);
    }

    @Override // def.aal
    protected long BS() {
        return 24L;
    }

    public bnb() {
        super(TYPE);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        so.b(byteBuffer, this.dzm);
        so.b(byteBuffer, this.bbT);
        so.b(byteBuffer, this.bbU);
        so.b(byteBuffer, this.dzn);
        so.b(byteBuffer, this.dzo);
        so.b(byteBuffer, this.dzp);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        this.dzm = sm.n(byteBuffer);
        this.bbT = sm.n(byteBuffer);
        this.bbU = sm.n(byteBuffer);
        this.dzn = sm.n(byteBuffer);
        this.dzo = sm.n(byteBuffer);
        this.dzp = sm.n(byteBuffer);
    }

    public long aEn() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.dzm;
    }

    public void cZ(long j) {
        aau.JG().a(chf.a(aKp, this, this, cgs.dU(j)));
        this.dzm = j;
    }

    public long KX() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bbT;
    }

    public void bl(long j) {
        aau.JG().a(chf.a(aKr, this, this, cgs.dU(j)));
        this.bbT = j;
    }

    public long KV() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.bbU;
    }

    public void bj(long j) {
        aau.JG().a(chf.a(aKt, this, this, cgs.dU(j)));
        this.bbU = j;
    }

    public long aEo() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.dzn;
    }

    public void da(long j) {
        aau.JG().a(chf.a(aKA, this, this, cgs.dU(j)));
        this.dzn = j;
    }

    public long aEp() {
        aau.JG().a(chf.a(aKB, this, this));
        return this.dzo;
    }

    public void db(long j) {
        aau.JG().a(chf.a(aKH, this, this, cgs.dU(j)));
        this.dzo = j;
    }

    public long aEq() {
        aau.JG().a(chf.a(aLf, this, this));
        return this.dzp;
    }

    public void dc(long j) {
        aau.JG().a(chf.a(aLg, this, this, cgs.dU(j)));
        this.dzp = j;
    }
}
