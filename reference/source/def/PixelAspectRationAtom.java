/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aea
 * 原始类名 : PixelAspectRationAtom
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aea.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: PixelAspectRationAtom.java */
/* loaded from: classes3.dex */
public class PixelAspectRationAtom extends AbstractBox {
    public static final String TYPE = "pasp";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private int bis;
    private int bit;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("PixelAspectRationAtom.java", aea.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "gethSpacing", "com.googlecode.mp4parser.boxes.apple.PixelAspectRationAtom", "", "", "", "int"), 35);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "sethSpacing", "com.googlecode.mp4parser.boxes.apple.PixelAspectRationAtom", "int", "hSpacing", "", "void"), 39);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getvSpacing", "com.googlecode.mp4parser.boxes.apple.PixelAspectRationAtom", "", "", "", "int"), 43);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setvSpacing", "com.googlecode.mp4parser.boxes.apple.PixelAspectRationAtom", "int", "vSpacing", "", "void"), 47);
    }

    @Override // def.aal
    protected long BS() {
        return 8L;
    }

    public aea() {
        super(TYPE);
    }

    public int LP() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bis;
    }

    public void gq(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.bis = i;
    }

    public int LQ() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bit;
    }

    public void gr(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.bit = i;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.putInt(this.bis);
        byteBuffer.putInt(this.bit);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        this.bis = byteBuffer.getInt();
        this.bit = byteBuffer.getInt();
    }
}
