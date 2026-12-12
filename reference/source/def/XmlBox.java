/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vf
 * 原始类名 : XmlBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: XmlBox.java */
/* loaded from: classes.dex */
public class XmlBox extends AbstractFullBox {
    public static final String TYPE = "xml ";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    String aMI;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("XmlBox.java", vf.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getXml", "com.coremedia.iso.boxes.XmlBox", "", "", "", "java.lang.String"), 20);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setXml", "com.coremedia.iso.boxes.XmlBox", "java.lang.String", bfi.cRr, "", "void"), 24);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.XmlBox", "", "", "", "java.lang.String"), 46);
    }

    public vf() {
        super(TYPE);
        this.aMI = "";
    }

    public String DT() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMI;
    }

    public void bB(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.aMI = str;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.aMI) + 4;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMI = sm.a(byteBuffer, byteBuffer.remaining());
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.put(sr.bi(this.aMI));
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "XmlBox{xml='" + this.aMI + "'}";
    }
}
