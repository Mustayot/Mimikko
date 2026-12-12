/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.uu
 * 原始类名 : SyncSampleBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/uu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: SyncSampleBox.java */
/* loaded from: classes.dex */
public class SyncSampleBox extends AbstractFullBox {
    public static final String TYPE = "stss";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private long[] aMv;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SyncSampleBox.java", uu.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getSampleNumber", "com.coremedia.iso.boxes.SyncSampleBox", "", "", "", "[J"), 46);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.SyncSampleBox", "", "", "", "java.lang.String"), 77);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setSampleNumber", "com.coremedia.iso.boxes.SyncSampleBox", "[J", "sampleNumber", "", "void"), 81);
    }

    public uu() {
        super(TYPE);
    }

    public long[] DG() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMv;
    }

    @Override // def.aal
    protected long BS() {
        return (this.aMv.length * 4) + 8;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        int bA = agv.bA(sm.n(byteBuffer));
        this.aMv = new long[bA];
        for (int i = 0; i < bA; i++) {
            this.aMv[i] = sm.n(byteBuffer);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aMv.length);
        for (long j : this.aMv) {
            so.b(byteBuffer, j);
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKp, this, this));
        return "SyncSampleBox[entryCount=" + this.aMv.length + "]";
    }

    public void g(long[] jArr) {
        aau.JG().a(chf.a(aKq, this, this, jArr));
        this.aMv = jArr;
    }
}
