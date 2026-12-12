/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tq
 * 原始类名 : HintMediaHeaderBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: HintMediaHeaderBox.java */
/* loaded from: classes.dex */
public class HintMediaHeaderBox extends AbstractMediaHeaderBox {
    public static final String TYPE = "hmhd";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private int aKX;
    private int aKY;
    private long aKZ;
    private long aLa;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("HintMediaHeaderBox.java", tq.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getMaxPduSize", "com.coremedia.iso.boxes.HintMediaHeaderBox", "", "", "", "int"), 42);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getAvgPduSize", "com.coremedia.iso.boxes.HintMediaHeaderBox", "", "", "", "int"), 46);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getMaxBitrate", "com.coremedia.iso.boxes.HintMediaHeaderBox", "", "", "", "long"), 50);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getAvgBitrate", "com.coremedia.iso.boxes.HintMediaHeaderBox", "", "", "", "long"), 54);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.HintMediaHeaderBox", "", "", "", "java.lang.String"), 84);
    }

    @Override // def.aal
    protected long BS() {
        return 20L;
    }

    public tq() {
        super(TYPE);
    }

    public int Cr() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aKX;
    }

    public int Cs() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aKY;
    }

    public long Ct() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aKZ;
    }

    public long Cu() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.aLa;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aKX = sm.p(byteBuffer);
        this.aKY = sm.p(byteBuffer);
        this.aKZ = sm.n(byteBuffer);
        this.aLa = sm.n(byteBuffer);
        sm.n(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.d(byteBuffer, this.aKX);
        so.d(byteBuffer, this.aKY);
        so.b(byteBuffer, this.aKZ);
        so.b(byteBuffer, this.aLa);
        so.b(byteBuffer, 0L);
    }

    public String toString() {
        aau.JG().a(chf.a(aKs, this, this));
        return "HintMediaHeaderBox{maxPduSize=" + this.aKX + ", avgPduSize=" + this.aKY + ", maxBitrate=" + this.aKZ + ", avgBitrate=" + this.aLa + '}';
    }
}
