/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vp
 * 原始类名 : MovieExtendsHeaderBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: MovieExtendsHeaderBox.java */
/* loaded from: classes.dex */
public class MovieExtendsHeaderBox extends AbstractFullBox {
    public static final String TYPE = "mehd";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private long aMX;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("MovieExtendsHeaderBox.java", vp.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getFragmentDuration", "com.coremedia.iso.boxes.fragment.MovieExtendsHeaderBox", "", "", "", "long"), 65);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setFragmentDuration", "com.coremedia.iso.boxes.fragment.MovieExtendsHeaderBox", "long", "fragmentDuration", "", "void"), 69);
    }

    public vp() {
        super(TYPE);
    }

    @Override // def.aal
    protected long BS() {
        return getVersion() == 1 ? 12 : 8;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMX = getVersion() == 1 ? sm.t(byteBuffer) : sm.n(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        if (getVersion() == 1) {
            so.a(byteBuffer, this.aMX);
        } else {
            so.b(byteBuffer, this.aMX);
        }
    }

    public long El() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMX;
    }

    public void aw(long j) {
        aau.JG().a(chf.a(aKp, this, this, cgs.dU(j)));
        this.aMX = j;
    }
}
