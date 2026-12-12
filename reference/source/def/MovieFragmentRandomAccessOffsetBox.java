/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vt
 * 原始类名 : MovieFragmentRandomAccessOffsetBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: MovieFragmentRandomAccessOffsetBox.java */
/* loaded from: classes.dex */
public class MovieFragmentRandomAccessOffsetBox extends AbstractFullBox {
    public static final String TYPE = "mfro";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private long aMY;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("MovieFragmentRandomAccessOffsetBox.java", vt.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getMfraSize", "com.coremedia.iso.boxes.fragment.MovieFragmentRandomAccessOffsetBox", "", "", "", "long"), 56);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setMfraSize", "com.coremedia.iso.boxes.fragment.MovieFragmentRandomAccessOffsetBox", "long", "mfraSize", "", "void"), 60);
    }

    @Override // def.aal
    protected long BS() {
        return 8L;
    }

    public vt() {
        super(TYPE);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMY = sm.n(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aMY);
    }

    public long Ep() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMY;
    }

    public void ax(long j) {
        aau.JG().a(chf.a(aKp, this, this, cgs.dU(j)));
        this.aMY = j;
    }
}
