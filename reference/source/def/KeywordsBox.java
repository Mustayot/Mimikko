/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tu
 * 原始类名 : KeywordsBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: KeywordsBox.java */
/* loaded from: classes.dex */
public class KeywordsBox extends AbstractFullBox {
    public static final String TYPE = "kywd";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private String[] aLp;
    private String language;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("KeywordsBox.java", tu.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguage", "com.coremedia.iso.boxes.KeywordsBox", "", "", "", "java.lang.String"), 40);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getKeywords", "com.coremedia.iso.boxes.KeywordsBox", "", "", "", "[Ljava.lang.String;"), 44);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setLanguage", "com.coremedia.iso.boxes.KeywordsBox", "java.lang.String", "language", "", "void"), 48);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setKeywords", "com.coremedia.iso.boxes.KeywordsBox", "[Ljava.lang.String;", "keywords", "", "void"), 52);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.KeywordsBox", "", "", "", "java.lang.String"), 87);
    }

    public tu() {
        super(TYPE);
    }

    public String getLanguage() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.language;
    }

    public String[] getKeywords() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aLp;
    }

    public void setLanguage(String str) {
        aau.JG().a(chf.a(aKq, this, this, str));
        this.language = str;
    }

    public void b(String[] strArr) {
        aau.JG().a(chf.a(aKr, (Object) this, (Object) this, (Object) strArr));
        this.aLp = strArr;
    }

    @Override // def.aal
    protected long BS() {
        long j = 7;
        for (int i = 0; i < this.aLp.length; i++) {
            j += sr.bl(r0[i]) + 1 + 1;
        }
        return j;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.language = sm.x(byteBuffer);
        int r = sm.r(byteBuffer);
        this.aLp = new String[r];
        for (int i = 0; i < r; i++) {
            sm.r(byteBuffer);
            this.aLp[i] = sm.s(byteBuffer);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.a(byteBuffer, this.language);
        so.f(byteBuffer, this.aLp.length);
        for (String str : this.aLp) {
            so.f(byteBuffer, sr.bl(str) + 1);
            byteBuffer.put(sr.bi(str));
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKs, this, this));
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("KeywordsBox[language=");
        stringBuffer.append(getLanguage());
        for (int i = 0; i < this.aLp.length; i++) {
            stringBuffer.append(";keyword");
            stringBuffer.append(i);
            stringBuffer.append("=");
            stringBuffer.append(this.aLp[i]);
        }
        stringBuffer.append("]");
        return stringBuffer.toString();
    }
}
