/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ue
 * 原始类名 : PerformerBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ue.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: PerformerBox.java */
/* loaded from: classes.dex */
public class PerformerBox extends AbstractFullBox {
    public static final String TYPE = "perf";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private String aLY;
    private String language;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("PerformerBox.java", ue.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguage", "com.coremedia.iso.boxes.PerformerBox", "", "", "", "java.lang.String"), 41);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getPerformer", "com.coremedia.iso.boxes.PerformerBox", "", "", "", "java.lang.String"), 45);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setLanguage", "com.coremedia.iso.boxes.PerformerBox", "java.lang.String", "language", "", "void"), 49);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setPerformer", "com.coremedia.iso.boxes.PerformerBox", "java.lang.String", "performer", "", "void"), 53);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.PerformerBox", "", "", "", "java.lang.String"), 76);
    }

    public ue() {
        super(TYPE);
    }

    public String getLanguage() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.language;
    }

    public String CW() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aLY;
    }

    public void setLanguage(String str) {
        aau.JG().a(chf.a(aKq, this, this, str));
        this.language = str;
    }

    public void bv(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.aLY = str;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.aLY) + 6 + 1;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.a(byteBuffer, this.language);
        byteBuffer.put(sr.bi(this.aLY));
        byteBuffer.put((byte) 0);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.language = sm.x(byteBuffer);
        this.aLY = sm.s(byteBuffer);
    }

    public String toString() {
        aau.JG().a(chf.a(aKs, this, this));
        return "PerformerBox[language=" + getLanguage() + ";performer=" + CW() + "]";
    }
}
