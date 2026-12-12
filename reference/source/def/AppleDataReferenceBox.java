/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vh
 * 原始类名 : AppleDataReferenceBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AppleDataReferenceBox.java */
/* loaded from: classes.dex */
public class AppleDataReferenceBox extends AbstractFullBox {
    public static final String TYPE = "rdrf";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private int aMK;
    private String aML;
    private String aMM;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AppleDataReferenceBox.java", vh.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getDataReferenceSize", "com.coremedia.iso.boxes.apple.AppleDataReferenceBox", "", "", "", "long"), 63);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getDataReferenceType", "com.coremedia.iso.boxes.apple.AppleDataReferenceBox", "", "", "", "java.lang.String"), 67);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getDataReference", "com.coremedia.iso.boxes.apple.AppleDataReferenceBox", "", "", "", "java.lang.String"), 71);
    }

    public vh() {
        super(TYPE);
    }

    @Override // def.aal
    protected long BS() {
        return this.aMK + 12;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aML = sm.y(byteBuffer);
        this.aMK = agv.bA(sm.n(byteBuffer));
        this.aMM = sm.a(byteBuffer, this.aMK);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        byteBuffer.put(sl.bk(this.aML));
        so.b(byteBuffer, this.aMK);
        byteBuffer.put(sr.bi(this.aMM));
    }

    public long DV() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMK;
    }

    public String DW() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aML;
    }

    public String DX() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.aMM;
    }
}
