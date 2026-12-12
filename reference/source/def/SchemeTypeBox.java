/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.up
 * 原始类名 : SchemeTypeBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/up.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: SchemeTypeBox.java */
/* loaded from: classes.dex */
public class SchemeTypeBox extends AbstractFullBox {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String TYPE = "schm";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    String aMl;
    long aMm;
    String aMn;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("SchemeTypeBox.java", up.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getSchemeType", "com.coremedia.iso.boxes.SchemeTypeBox", "", "", "", "java.lang.String"), 44);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getSchemeVersion", "com.coremedia.iso.boxes.SchemeTypeBox", "", "", "", "long"), 48);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getSchemeUri", "com.coremedia.iso.boxes.SchemeTypeBox", "", "", "", "java.lang.String"), 52);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setSchemeType", "com.coremedia.iso.boxes.SchemeTypeBox", "java.lang.String", "schemeType", "", "void"), 56);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "setSchemeVersion", "com.coremedia.iso.boxes.SchemeTypeBox", "int", "schemeVersion", "", "void"), 61);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setSchemeUri", "com.coremedia.iso.boxes.SchemeTypeBox", "java.lang.String", "schemeUri", "", "void"), 65);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.SchemeTypeBox", "", "", "", "java.lang.String"), 93);
    }

    public up() {
        super(TYPE);
        this.aMl = "    ";
        this.aMn = null;
    }

    public String Dv() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMl;
    }

    public long Dw() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aMm;
    }

    public String Dx() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aMn;
    }

    public void bz(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.aMl = str;
    }

    public void dF(int i) {
        aau.JG().a(chf.a(aKs, this, this, cgs.sL(i)));
        this.aMm = i;
    }

    public void bA(String str) {
        aau.JG().a(chf.a(aKt, this, this, str));
        this.aMn = str;
    }

    @Override // def.aal
    protected long BS() {
        return ((getFlags() & 1) == 1 ? sr.bl(this.aMn) + 1 : 0) + 12;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMl = sm.y(byteBuffer);
        this.aMm = sm.n(byteBuffer);
        if ((getFlags() & 1) == 1) {
            this.aMn = sm.s(byteBuffer);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.put(sl.bk(this.aMl));
        so.b(byteBuffer, this.aMm);
        if ((getFlags() & 1) == 1) {
            byteBuffer.put(sr.bi(this.aMn));
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKu, this, this));
        return "Schema Type Box[schemeUri=" + this.aMn + "; schemeType=" + this.aMl + "; schemeVersion=" + this.aMm + "; ]";
    }
}
