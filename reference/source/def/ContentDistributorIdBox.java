/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wo
 * 原始类名 : ContentDistributorIdBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: ContentDistributorIdBox.java */
/* loaded from: classes.dex */
public class ContentDistributorIdBox extends AbstractFullBox {
    public static final String TYPE = "cdis";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private String aOM;
    private String language;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("ContentDistributorIdBox.java", wo.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguage", "com.coremedia.iso.boxes.vodafone.ContentDistributorIdBox", "", "", "", "java.lang.String"), 40);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getContentDistributorId", "com.coremedia.iso.boxes.vodafone.ContentDistributorIdBox", "", "", "", "java.lang.String"), 44);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.vodafone.ContentDistributorIdBox", "", "", "", "java.lang.String"), 68);
    }

    public wo() {
        super(TYPE);
    }

    public String getLanguage() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.language;
    }

    public String FK() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aOM;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.aOM) + 2 + 5;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.language = sm.x(byteBuffer);
        this.aOM = sm.s(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.a(byteBuffer, this.language);
        byteBuffer.put(sr.bi(this.aOM));
        byteBuffer.put((byte) 0);
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "ContentDistributorIdBox[language=" + getLanguage() + ";contentDistributorId=" + FK() + "]";
    }
}
