/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tm
 * 原始类名 : FreeSpaceBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: FreeSpaceBox.java */
/* loaded from: classes.dex */
public class FreeSpaceBox extends AbstractBox {
    public static final String TYPE = "skip";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    byte[] data;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("FreeSpaceBox.java", tm.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "setData", "com.coremedia.iso.boxes.FreeSpaceBox", "[B", "data", "", "void"), 42);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getData", "com.coremedia.iso.boxes.FreeSpaceBox", "", "", "", "[B"), 46);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.FreeSpaceBox", "", "", "", "java.lang.String"), 61);
    }

    @Override // def.aal
    protected long BS() {
        return this.data.length;
    }

    public tm() {
        super(TYPE);
    }

    public void setData(byte[] bArr) {
        aau.JG().a(chf.a(aKo, this, this, bArr));
        this.data = bArr;
    }

    public byte[] getData() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.data;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        this.data = new byte[byteBuffer.remaining()];
        byteBuffer.get(this.data);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.put(this.data);
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "FreeSpaceBox[size=" + this.data.length + ";type=" + getType() + "]";
    }
}
