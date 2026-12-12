/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.st
 * 原始类名 : AlbumBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/st.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AlbumBox.java */
/* loaded from: classes.dex */
public class AlbumBox extends AbstractFullBox {
    public static final String TYPE = "albm";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    private String aKm;
    private int aKn;
    private String language;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AlbumBox.java", st.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguage", "com.coremedia.iso.boxes.AlbumBox", "", "", "", "java.lang.String"), 51);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getAlbumTitle", "com.coremedia.iso.boxes.AlbumBox", "", "", "", "java.lang.String"), 55);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getTrackNumber", "com.coremedia.iso.boxes.AlbumBox", "", "", "", "int"), 59);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setLanguage", "com.coremedia.iso.boxes.AlbumBox", "java.lang.String", "language", "", "void"), 63);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "setAlbumTitle", "com.coremedia.iso.boxes.AlbumBox", "java.lang.String", "albumTitle", "", "void"), 67);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setTrackNumber", "com.coremedia.iso.boxes.AlbumBox", "int", "trackNumber", "", "void"), 71);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.AlbumBox", "", "", "", "java.lang.String"), 103);
    }

    public st() {
        super(TYPE);
    }

    public String getLanguage() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.language;
    }

    public String BQ() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aKm;
    }

    public int BR() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aKn;
    }

    public void setLanguage(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.language = str;
    }

    public void bm(String str) {
        aau.JG().a(chf.a(aKs, this, this, str));
        this.aKm = str;
    }

    public void df(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.aKn = i;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.aKm) + 6 + 1 + (this.aKn == -1 ? 0 : 1);
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.language = sm.x(byteBuffer);
        this.aKm = sm.s(byteBuffer);
        if (byteBuffer.remaining() > 0) {
            this.aKn = sm.r(byteBuffer);
        } else {
            this.aKn = -1;
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.a(byteBuffer, this.language);
        byteBuffer.put(sr.bi(this.aKm));
        byteBuffer.put((byte) 0);
        if (this.aKn != -1) {
            so.f(byteBuffer, this.aKn);
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKu, this, this));
        StringBuilder sb = new StringBuilder();
        sb.append("AlbumBox[language=");
        sb.append(getLanguage());
        sb.append(";");
        sb.append("albumTitle=");
        sb.append(BQ());
        if (this.aKn >= 0) {
            sb.append(";trackNumber=");
            sb.append(BR());
        }
        sb.append("]");
        return sb.toString();
    }
}
