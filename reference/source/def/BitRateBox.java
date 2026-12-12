/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmp
 * 原始类名 : BitRateBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: BitRateBox.java */
/* loaded from: classes3.dex */
public final class BitRateBox extends AbstractBox {
    public static final String TYPE = "btrt";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private long aKZ;
    private long aLa;
    private long dyd;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("BitRateBox.java", bmp.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getBufferSizeDb", "com.mp4parser.iso14496.part12.BitRateBox", "", "", "", "long"), 74);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setBufferSizeDb", "com.mp4parser.iso14496.part12.BitRateBox", "long", "bufferSizeDb", "", "void"), 82);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getMaxBitrate", "com.mp4parser.iso14496.part12.BitRateBox", "", "", "", "long"), 90);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setMaxBitrate", "com.mp4parser.iso14496.part12.BitRateBox", "long", "maxBitrate", "", "void"), 98);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getAvgBitrate", "com.mp4parser.iso14496.part12.BitRateBox", "", "", "", "long"), 106);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setAvgBitrate", "com.mp4parser.iso14496.part12.BitRateBox", "long", "avgBitrate", "", "void"), 114);
    }

    @Override // def.aal
    protected long BS() {
        return 12L;
    }

    public bmp() {
        super(TYPE);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        this.dyd = sm.n(byteBuffer);
        this.aKZ = sm.n(byteBuffer);
        this.aLa = sm.n(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        so.b(byteBuffer, this.dyd);
        so.b(byteBuffer, this.aKZ);
        so.b(byteBuffer, this.aLa);
    }

    public long aDp() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.dyd;
    }

    public void cS(long j) {
        aau.JG().a(chf.a(aKp, this, this, cgs.dU(j)));
        this.dyd = j;
    }

    public long Ct() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aKZ;
    }

    public void cT(long j) {
        aau.JG().a(chf.a(aKr, this, this, cgs.dU(j)));
        this.aKZ = j;
    }

    public long Cu() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aLa;
    }

    public void cU(long j) {
        aau.JG().a(chf.a(aKt, this, this, cgs.dU(j)));
        this.aLa = j;
    }
}
