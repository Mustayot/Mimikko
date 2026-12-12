/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aem
 * 原始类名 : BaseLocationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aem.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: BaseLocationBox.java */
/* loaded from: classes3.dex */
public class BaseLocationBox extends AbstractFullBox {
    public static final String TYPE = "bloc";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    String bjg;
    String bjh;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("BaseLocationBox.java", aem.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getBaseLocation", "com.googlecode.mp4parser.boxes.dece.BaseLocationBox", "", "", "", "java.lang.String"), 44);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setBaseLocation", "com.googlecode.mp4parser.boxes.dece.BaseLocationBox", "java.lang.String", "baseLocation", "", "void"), 48);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getPurchaseLocation", "com.googlecode.mp4parser.boxes.dece.BaseLocationBox", "", "", "", "java.lang.String"), 52);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setPurchaseLocation", "com.googlecode.mp4parser.boxes.dece.BaseLocationBox", "java.lang.String", "purchaseLocation", "", "void"), 56);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "equals", "com.googlecode.mp4parser.boxes.dece.BaseLocationBox", "java.lang.Object", "o", "", "boolean"), 86);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "hashCode", "com.googlecode.mp4parser.boxes.dece.BaseLocationBox", "", "", "", "int"), 100);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.dece.BaseLocationBox", "", "", "", "java.lang.String"), 107);
    }

    @Override // def.aal
    protected long BS() {
        return 1028L;
    }

    public aem() {
        super(TYPE);
        this.bjg = "";
        this.bjh = "";
    }

    public aem(String str, String str2) {
        super(TYPE);
        this.bjg = "";
        this.bjh = "";
        this.bjg = str;
        this.bjh = str2;
    }

    public String Mv() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.bjg;
    }

    public void cL(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.bjg = str;
    }

    public String Mw() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bjh;
    }

    public void cM(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        this.bjh = str;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.bjg = sm.s(byteBuffer);
        byteBuffer.get(new byte[(256 - sr.bl(this.bjg)) - 1]);
        this.bjh = sm.s(byteBuffer);
        byteBuffer.get(new byte[(256 - sr.bl(this.bjh)) - 1]);
        byteBuffer.get(new byte[512]);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.put(sr.bi(this.bjg));
        byteBuffer.put(new byte[256 - sr.bl(this.bjg)]);
        byteBuffer.put(sr.bi(this.bjh));
        byteBuffer.put(new byte[256 - sr.bl(this.bjh)]);
        byteBuffer.put(new byte[512]);
    }

    public boolean equals(Object obj) {
        aau.JG().a(chf.a(aKs, this, this, obj));
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        aem aemVar = (aem) obj;
        if (this.bjg == null ? aemVar.bjg == null : this.bjg.equals(aemVar.bjg)) {
            return this.bjh == null ? aemVar.bjh == null : this.bjh.equals(aemVar.bjh);
        }
        return false;
    }

    public int hashCode() {
        aau.JG().a(chf.a(aKt, this, this));
        return ((this.bjg != null ? this.bjg.hashCode() : 0) * 31) + (this.bjh != null ? this.bjh.hashCode() : 0);
    }

    public String toString() {
        aau.JG().a(chf.a(aKu, this, this));
        return "BaseLocationBox{baseLocation='" + this.bjg + "', purchaseLocation='" + this.bjh + "'}";
    }
}
