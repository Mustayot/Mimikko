/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vb
 * 原始类名 : UnknownBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: UnknownBox.java */
/* loaded from: classes.dex */
public class UnknownBox extends AbstractBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    ByteBuffer aET;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("UnknownBox.java", vb.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getData", "com.coremedia.iso.boxes.UnknownBox", "", "", "", "java.nio.ByteBuffer"), 52);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setData", "com.coremedia.iso.boxes.UnknownBox", "java.nio.ByteBuffer", "data", "", "void"), 56);
    }

    public vb(String str) {
        super(str);
    }

    @Override // def.aal
    protected long BS() {
        return this.aET.limit();
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        this.aET = byteBuffer;
        byteBuffer.position(byteBuffer.position() + byteBuffer.remaining());
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        this.aET.rewind();
        byteBuffer.put(this.aET);
    }

    public ByteBuffer getData() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aET;
    }

    public void C(ByteBuffer byteBuffer) {
        aau.JG().a(chf.a(aKp, this, this, byteBuffer));
        this.aET = byteBuffer;
    }
}
