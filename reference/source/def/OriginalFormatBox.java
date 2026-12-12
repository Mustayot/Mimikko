/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ud
 * 原始类名 : OriginalFormatBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ud.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: OriginalFormatBox.java */
/* loaded from: classes.dex */
public class OriginalFormatBox extends AbstractBox {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String TYPE = "frma";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private String aLX;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("OriginalFormatBox.java", ud.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getDataFormat", "com.coremedia.iso.boxes.OriginalFormatBox", "", "", "", "java.lang.String"), 42);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setDataFormat", "com.coremedia.iso.boxes.OriginalFormatBox", "java.lang.String", "dataFormat", "", "void"), 47);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.OriginalFormatBox", "", "", "", "java.lang.String"), 67);
    }

    @Override // def.aal
    protected long BS() {
        return 4L;
    }

    public ud() {
        super(TYPE);
        this.aLX = "    ";
    }

    public String CV() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aLX;
    }

    public void bu(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.aLX = str;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        this.aLX = sm.y(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.put(sl.bk(this.aLX));
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "OriginalFormatBox[dataFormat=" + CV() + "]";
    }
}
