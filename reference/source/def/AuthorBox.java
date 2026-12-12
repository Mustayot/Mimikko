/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.su
 * 原始类名 : AuthorBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/su.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AuthorBox.java */
/* loaded from: classes.dex */
public class AuthorBox extends AbstractFullBox {
    public static final String TYPE = "auth";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private String aKv;
    private String language;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AuthorBox.java", su.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguage", "com.coremedia.iso.boxes.AuthorBox", "", "", "", "java.lang.String"), 51);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getAuthor", "com.coremedia.iso.boxes.AuthorBox", "", "", "", "java.lang.String"), 60);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setLanguage", "com.coremedia.iso.boxes.AuthorBox", "java.lang.String", "language", "", "void"), 64);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setAuthor", "com.coremedia.iso.boxes.AuthorBox", "java.lang.String", SocializeProtocolConstants.AUTHOR, "", "void"), 68);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.AuthorBox", "", "", "", "java.lang.String"), 92);
    }

    public su() {
        super("auth");
    }

    public String getLanguage() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.language;
    }

    public String BU() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aKv;
    }

    public void setLanguage(String str) {
        aau.JG().a(chf.a(aKq, this, this, str));
        this.language = str;
    }

    public void bn(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.aKv = str;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.aKv) + 7;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.language = sm.x(byteBuffer);
        this.aKv = sm.s(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.a(byteBuffer, this.language);
        byteBuffer.put(sr.bi(this.aKv));
        byteBuffer.put((byte) 0);
    }

    public String toString() {
        aau.JG().a(chf.a(aKs, this, this));
        return "AuthorBox[language=" + getLanguage() + ";author=" + BU() + "]";
    }
}
