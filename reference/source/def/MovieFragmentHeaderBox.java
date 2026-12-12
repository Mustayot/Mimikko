/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vr
 * 原始类名 : MovieFragmentHeaderBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: MovieFragmentHeaderBox.java */
/* loaded from: classes.dex */
public class MovieFragmentHeaderBox extends AbstractFullBox {
    public static final String TYPE = "mfhd";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private long sequenceNumber;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("MovieFragmentHeaderBox.java", vr.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getSequenceNumber", "com.coremedia.iso.boxes.fragment.MovieFragmentHeaderBox", "", "", "", "long"), 59);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setSequenceNumber", "com.coremedia.iso.boxes.fragment.MovieFragmentHeaderBox", "long", "sequenceNumber", "", "void"), 63);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.fragment.MovieFragmentHeaderBox", "", "", "", "java.lang.String"), 68);
    }

    @Override // def.aal
    protected long BS() {
        return 8L;
    }

    public vr() {
        super(TYPE);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.sequenceNumber);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.sequenceNumber = sm.n(byteBuffer);
    }

    public long getSequenceNumber() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.sequenceNumber;
    }

    public void setSequenceNumber(long j) {
        aau.JG().a(chf.a(aKp, this, this, cgs.dU(j)));
        this.sequenceNumber = j;
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "MovieFragmentHeaderBox{sequenceNumber=" + this.sequenceNumber + '}';
    }
}
