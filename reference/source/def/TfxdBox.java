/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afw
 * 原始类名 : TfxdBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: TfxdBox.java */
/* loaded from: classes3.dex */
public class TfxdBox extends AbstractFullBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    public long blZ;
    public long bma;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TfxdBox.java", afw.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getFragmentAbsoluteTime", "com.googlecode.mp4parser.boxes.piff.TfxdBox", "", "", "", "long"), 79);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getFragmentAbsoluteDuration", "com.googlecode.mp4parser.boxes.piff.TfxdBox", "", "", "", "long"), 83);
    }

    public afw() {
        super(vc.TYPE);
    }

    @Override // def.aal
    public byte[] JA() {
        return new byte[]{109, 29, -101, 5, 66, -43, 68, -26, byx.MIN_VALUE, -30, 20, 29, -81, -9, 87, -78};
    }

    @Override // def.aal
    protected long BS() {
        return getVersion() == 1 ? 20 : 12;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        if (getVersion() == 1) {
            this.blZ = sm.t(byteBuffer);
            this.bma = sm.t(byteBuffer);
        } else {
            this.blZ = sm.n(byteBuffer);
            this.bma = sm.n(byteBuffer);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        if (getVersion() == 1) {
            so.a(byteBuffer, this.blZ);
            so.a(byteBuffer, this.bma);
        } else {
            so.b(byteBuffer, this.blZ);
            so.b(byteBuffer, this.bma);
        }
    }

    public long NR() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.blZ;
    }

    public long NS() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.bma;
    }
}
