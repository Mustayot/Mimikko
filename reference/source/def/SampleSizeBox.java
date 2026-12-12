/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ul
 * 原始类名 : SampleSizeBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ul.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: SampleSizeBox.java */
/* loaded from: classes.dex */
public class SampleSizeBox extends AbstractFullBox {
    public static final String TYPE = "stsz";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    private long aMe;
    private long[] aMf;
    int aMg;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SampleSizeBox.java", ul.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleSize", "com.coremedia.iso.boxes.SampleSizeBox", "", "", "", "long"), 50);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleSize", "com.coremedia.iso.boxes.SampleSizeBox", "long", "sampleSize", "", "void"), 54);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleSizeAtIndex", "com.coremedia.iso.boxes.SampleSizeBox", "int", "index", "", "long"), 59);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleCount", "com.coremedia.iso.boxes.SampleSizeBox", "", "", "", "long"), 67);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleSizes", "com.coremedia.iso.boxes.SampleSizeBox", "", "", "", "[J"), 76);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleSizes", "com.coremedia.iso.boxes.SampleSizeBox", "[J", "sampleSizes", "", "void"), 80);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.SampleSizeBox", "", "", "", "java.lang.String"), 119);
    }

    public ul() {
        super(TYPE);
        this.aMf = new long[0];
    }

    public long getSampleSize() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMe;
    }

    public void am(long j) {
        aau.JG().a(chf.a(aKp, this, this, cgs.dU(j)));
        this.aMe = j;
    }

    public long dD(int i) {
        aau.JG().a(chf.a(aKq, this, this, cgs.sL(i)));
        if (this.aMe > 0) {
            return this.aMe;
        }
        return this.aMf[i];
    }

    public long Di() {
        aau.JG().a(chf.a(aKr, this, this));
        if (this.aMe > 0) {
            return this.aMg;
        }
        return this.aMf.length;
    }

    public long[] Dj() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.aMf;
    }

    public void f(long[] jArr) {
        aau.JG().a(chf.a(aKt, this, this, jArr));
        this.aMf = jArr;
    }

    @Override // def.aal
    protected long BS() {
        return (this.aMe == 0 ? this.aMf.length * 4 : 0) + 12;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMe = sm.n(byteBuffer);
        this.aMg = agv.bA(sm.n(byteBuffer));
        if (this.aMe == 0) {
            this.aMf = new long[this.aMg];
            for (int i = 0; i < this.aMg; i++) {
                this.aMf[i] = sm.n(byteBuffer);
            }
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aMe);
        if (this.aMe == 0) {
            so.b(byteBuffer, this.aMf.length);
            for (long j : this.aMf) {
                so.b(byteBuffer, j);
            }
            return;
        }
        so.b(byteBuffer, this.aMg);
    }

    public String toString() {
        aau.JG().a(chf.a(aKu, this, this));
        return "SampleSizeBox[sampleSize=" + getSampleSize() + ";sampleCount=" + Di() + "]";
    }
}
