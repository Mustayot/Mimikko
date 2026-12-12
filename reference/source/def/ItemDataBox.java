/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tr
 * 原始类名 : ItemDataBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: ItemDataBox.java */
/* loaded from: classes.dex */
public class ItemDataBox extends AbstractBox {
    public static final String TYPE = "idat";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    ByteBuffer aET;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("ItemDataBox.java", tr.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getData", "com.coremedia.iso.boxes.ItemDataBox", "", "", "", "java.nio.ByteBuffer"), 19);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setData", "com.coremedia.iso.boxes.ItemDataBox", "java.nio.ByteBuffer", "data", "", "void"), 23);
    }

    public tr() {
        super(TYPE);
        this.aET = ByteBuffer.allocate(0);
    }

    public ByteBuffer getData() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aET;
    }

    public void C(ByteBuffer byteBuffer) {
        aau.JG().a(chf.a(aKp, this, this, byteBuffer));
        this.aET = byteBuffer;
    }

    @Override // def.aal
    protected long BS() {
        return this.aET.limit();
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        this.aET = byteBuffer.slice();
        byteBuffer.position(byteBuffer.position() + byteBuffer.remaining());
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.put(this.aET);
    }
}
