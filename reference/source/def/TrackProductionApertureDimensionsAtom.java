/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aeg
 * 原始类名 : TrackProductionApertureDimensionsAtom
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aeg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: TrackProductionApertureDimensionsAtom.java */
/* loaded from: classes3.dex */
public class TrackProductionApertureDimensionsAtom extends AbstractFullBox {
    public static final String TYPE = "prof";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    double aMB;
    double ix;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TrackProductionApertureDimensionsAtom.java", aeg.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getWidth", "com.googlecode.mp4parser.boxes.apple.TrackProductionApertureDimensionsAtom", "", "", "", "double"), 44);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setWidth", "com.googlecode.mp4parser.boxes.apple.TrackProductionApertureDimensionsAtom", "double", SocializeProtocolConstants.WIDTH, "", "void"), 48);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getHeight", "com.googlecode.mp4parser.boxes.apple.TrackProductionApertureDimensionsAtom", "", "", "", "double"), 52);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setHeight", "com.googlecode.mp4parser.boxes.apple.TrackProductionApertureDimensionsAtom", "double", SocializeProtocolConstants.HEIGHT, "", "void"), 56);
    }

    @Override // def.aal
    protected long BS() {
        return 12L;
    }

    public aeg() {
        super(TYPE);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.a(byteBuffer, this.ix);
        so.a(byteBuffer, this.aMB);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.ix = sm.u(byteBuffer);
        this.aMB = sm.u(byteBuffer);
    }

    public double cw() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.ix;
    }

    public void l(double d) {
        aau.JG().a(chf.a(aKp, this, this, cgs.ab(d)));
        this.ix = d;
    }

    public double DM() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aMB;
    }

    public void m(double d) {
        aau.JG().a(chf.a(aKr, this, this, cgs.ab(d)));
        this.aMB = d;
    }
}
