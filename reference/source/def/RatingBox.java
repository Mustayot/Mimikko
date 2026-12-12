/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.uh
 * 原始类名 : RatingBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/uh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: RatingBox.java */
/* loaded from: classes.dex */
public class RatingBox extends AbstractFullBox {
    public static final String TYPE = "rtng";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKB = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    private String aMa;
    private String aMb;
    private String aMc;
    private String language;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("RatingBox.java", uh.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "setRatingEntity", "com.coremedia.iso.boxes.RatingBox", "java.lang.String", "ratingEntity", "", "void"), 46);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setRatingCriteria", "com.coremedia.iso.boxes.RatingBox", "java.lang.String", "ratingCriteria", "", "void"), 50);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "setLanguage", "com.coremedia.iso.boxes.RatingBox", "java.lang.String", "language", "", "void"), 54);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setRatingInfo", "com.coremedia.iso.boxes.RatingBox", "java.lang.String", "ratingInfo", "", "void"), 58);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguage", "com.coremedia.iso.boxes.RatingBox", "", "", "", "java.lang.String"), 62);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getRatingEntity", "com.coremedia.iso.boxes.RatingBox", "", "", "", "java.lang.String"), 73);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getRatingCriteria", "com.coremedia.iso.boxes.RatingBox", "", "", "", "java.lang.String"), 83);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "getRatingInfo", "com.coremedia.iso.boxes.RatingBox", "", "", "", "java.lang.String"), 87);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.RatingBox", "", "", "", "java.lang.String"), 115);
    }

    public uh() {
        super(TYPE);
    }

    public void bw(String str) {
        aau.JG().a(chf.a(aKo, this, this, str));
        this.aMa = str;
    }

    public void bx(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.aMb = str;
    }

    public void setLanguage(String str) {
        aau.JG().a(chf.a(aKq, this, this, str));
        this.language = str;
    }

    public void by(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.aMc = str;
    }

    public String getLanguage() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.language;
    }

    public String CZ() {
        aau.JG().a(chf.a(aKt, this, this));
        return this.aMa;
    }

    public String Da() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.aMb;
    }

    public String Db() {
        aau.JG().a(chf.a(aKA, this, this));
        return this.aMc;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.aMc) + 15;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMa = sm.y(byteBuffer);
        this.aMb = sm.y(byteBuffer);
        this.language = sm.x(byteBuffer);
        this.aMc = sm.s(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.put(sl.bk(this.aMa));
        byteBuffer.put(sl.bk(this.aMb));
        so.a(byteBuffer, this.language);
        byteBuffer.put(sr.bi(this.aMc));
        byteBuffer.put((byte) 0);
    }

    public String toString() {
        aau.JG().a(chf.a(aKB, this, this));
        return "RatingBox[language=" + getLanguage() + "ratingEntity=" + CZ() + ";ratingCriteria=" + Da() + ";language=" + getLanguage() + ";ratingInfo=" + Db() + "]";
    }
}
