/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.te
 * 原始类名 : DataEntryUrnBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/te.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: DataEntryUrnBox.java */
/* loaded from: classes.dex */
public class DataEntryUrnBox extends AbstractFullBox {
    public static final String TYPE = "urn ";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private String location;
    private String name;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("DataEntryUrnBox.java", te.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getName", "com.coremedia.iso.boxes.DataEntryUrnBox", "", "", "", "java.lang.String"), 40);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getLocation", "com.coremedia.iso.boxes.DataEntryUrnBox", "", "", "", "java.lang.String"), 44);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.DataEntryUrnBox", "", "", "", "java.lang.String"), 67);
    }

    public te() {
        super(TYPE);
    }

    public String getName() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.name;
    }

    public String getLocation() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.location;
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.name) + 1 + sr.bl(this.location) + 1;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        this.name = sm.s(byteBuffer);
        this.location = sm.s(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.put(sr.bi(this.name));
        byteBuffer.put((byte) 0);
        byteBuffer.put(sr.bi(this.location));
        byteBuffer.put((byte) 0);
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "DataEntryUrlBox[name=" + getName() + ";location=" + getLocation() + "]";
    }
}
