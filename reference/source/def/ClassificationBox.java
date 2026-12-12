/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sy
 * 原始类名 : ClassificationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: ClassificationBox.java */
/* loaded from: classes.dex */
public class ClassificationBox extends AbstractFullBox {
    public static final String TYPE = "clsf";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKB = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    private String aKx;
    private int aKy;
    private String aKz;
    private String language;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("ClassificationBox.java", sy.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getLanguage", "com.coremedia.iso.boxes.ClassificationBox", "", "", "", "java.lang.String"), 44);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getClassificationEntity", "com.coremedia.iso.boxes.ClassificationBox", "", "", "", "java.lang.String"), 48);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getClassificationTableIndex", "com.coremedia.iso.boxes.ClassificationBox", "", "", "", "int"), 52);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getClassificationInfo", "com.coremedia.iso.boxes.ClassificationBox", "", "", "", "java.lang.String"), 56);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "setClassificationEntity", "com.coremedia.iso.boxes.ClassificationBox", "java.lang.String", "classificationEntity", "", "void"), 60);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setClassificationTableIndex", "com.coremedia.iso.boxes.ClassificationBox", "int", "classificationTableIndex", "", "void"), 64);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "setLanguage", "com.coremedia.iso.boxes.ClassificationBox", "java.lang.String", "language", "", "void"), 68);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setClassificationInfo", "com.coremedia.iso.boxes.ClassificationBox", "java.lang.String", "classificationInfo", "", "void"), 72);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.ClassificationBox", "", "", "", "java.lang.String"), 101);
    }

    public sy() {
        super(TYPE);
    }

    public String getLanguage() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.language;
    }

    public String BY() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aKx;
    }

    public int BZ() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aKy;
    }

    public String Ca() {
        aau.JG().a(chf.a(aKr, this, this));
        return this.aKz;
    }

    public void bo(String str) {
        aau.JG().a(chf.a(aKs, this, this, str));
        this.aKx = str;
    }

    public void dg(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.aKy = i;
    }

    public void setLanguage(String str) {
        aau.JG().a(chf.a(aKu, this, this, str));
        this.language = str;
    }

    public void bp(String str) {
        aau.JG().a(chf.a(aKA, this, this, str));
        this.aKz = str;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.aKz) + 8 + 1;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        byte[] bArr = new byte[4];
        byteBuffer.get(bArr);
        this.aKx = sl.A(bArr);
        this.aKy = sm.p(byteBuffer);
        this.language = sm.x(byteBuffer);
        this.aKz = sm.s(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.put(sl.bk(this.aKx));
        so.d(byteBuffer, this.aKy);
        so.a(byteBuffer, this.language);
        byteBuffer.put(sr.bi(this.aKz));
        byteBuffer.put((byte) 0);
    }

    public String toString() {
        aau.JG().a(chf.a(aKB, this, this));
        return "ClassificationBox[language=" + getLanguage() + "classificationEntity=" + BY() + ";classificationTableIndex=" + BZ() + ";language=" + getLanguage() + ";classificationInfo=" + Ca() + "]";
    }
}
