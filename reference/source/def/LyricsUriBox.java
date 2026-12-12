/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wq
 * 原始类名 : LyricsUriBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: LyricsUriBox.java */
/* loaded from: classes.dex */
public class LyricsUriBox extends AbstractFullBox {
    public static final String TYPE = "lrcu";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private String aOO;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("LyricsUriBox.java", wq.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getLyricsUri", "com.coremedia.iso.boxes.vodafone.LyricsUriBox", "", "", "", "java.lang.String"), 39);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setLyricsUri", "com.coremedia.iso.boxes.vodafone.LyricsUriBox", "java.lang.String", "lyricsUri", "", "void"), 43);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.vodafone.LyricsUriBox", "", "", "", "java.lang.String"), 64);
    }

    public wq() {
        super(TYPE);
    }

    public String FM() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aOO;
    }

    public void bH(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.aOO = str;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.aOO) + 5;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aOO = sm.s(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.put(sr.bi(this.aOO));
        byteBuffer.put((byte) 0);
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "LyricsUriBox[lyricsUri=" + FM() + "]";
    }
}
