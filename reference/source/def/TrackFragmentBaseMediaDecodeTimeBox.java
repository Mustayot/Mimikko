/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vx
 * 原始类名 : TrackFragmentBaseMediaDecodeTimeBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: TrackFragmentBaseMediaDecodeTimeBox.java */
/* loaded from: classes.dex */
public class TrackFragmentBaseMediaDecodeTimeBox extends AbstractFullBox {
    public static final String TYPE = "tfdt";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private long aNl;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TrackFragmentBaseMediaDecodeTimeBox.java", vx.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getBaseMediaDecodeTime", "com.coremedia.iso.boxes.fragment.TrackFragmentBaseMediaDecodeTimeBox", "", "", "", "long"), 65);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setBaseMediaDecodeTime", "com.coremedia.iso.boxes.fragment.TrackFragmentBaseMediaDecodeTimeBox", "long", "baseMediaDecodeTime", "", "void"), 69);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.fragment.TrackFragmentBaseMediaDecodeTimeBox", "", "", "", "java.lang.String"), 74);
    }

    public vx() {
        super(TYPE);
    }

    @Override // def.aal
    protected long BS() {
        return getVersion() == 0 ? 8 : 12;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        if (getVersion() == 1) {
            so.a(byteBuffer, this.aNl);
        } else {
            so.b(byteBuffer, this.aNl);
        }
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        if (getVersion() == 1) {
            this.aNl = sm.t(byteBuffer);
        } else {
            this.aNl = sm.n(byteBuffer);
        }
    }

    public long Ez() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aNl;
    }

    public void aB(long j) {
        aau.JG().a(chf.a(aKp, this, this, cgs.dU(j)));
        this.aNl = j;
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "TrackFragmentBaseMediaDecodeTimeBox{baseMediaDecodeTime=" + this.aNl + '}';
    }
}
