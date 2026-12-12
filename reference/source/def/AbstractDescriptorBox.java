/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aeq
 * 原始类名 : AbstractDescriptorBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aeq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.logging.Level;
import java.util.logging.Logger;

/* compiled from: AbstractDescriptorBox.java */
/* loaded from: classes3.dex */
public class AbstractDescriptorBox extends AbstractFullBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static Logger bjE;
    protected ByteBuffer aET;
    protected aeu bjF;

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AbstractDescriptorBox.java", aeq.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getData", "com.googlecode.mp4parser.boxes.mp4.AbstractDescriptorBox", "", "", "", "java.nio.ByteBuffer"), 42);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getDescriptor", "com.googlecode.mp4parser.boxes.mp4.AbstractDescriptorBox", "", "", "", "com.googlecode.mp4parser.boxes.mp4.objectdescriptors.BaseDescriptor"), 58);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getDescriptorAsString", "com.googlecode.mp4parser.boxes.mp4.AbstractDescriptorBox", "", "", "", "java.lang.String"), 62);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setDescriptor", "com.googlecode.mp4parser.boxes.mp4.AbstractDescriptorBox", "com.googlecode.mp4parser.boxes.mp4.objectdescriptors.BaseDescriptor", "descriptor", "", "void"), 66);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "setData", "com.googlecode.mp4parser.boxes.mp4.AbstractDescriptorBox", "java.nio.ByteBuffer", "data", "", "void"), 70);
    }

    static {
        BT();
        bjE = Logger.getLogger(aeq.class.getName());
    }

    public aeq(String str) {
        super(str);
    }

    public ByteBuffer getData() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aET;
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        this.aET.rewind();
        byteBuffer.put(this.aET);
    }

    @Override // def.aal
    protected long BS() {
        return this.aET.limit() + 4;
    }

    public aeu MH() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.bjF;
    }

    public String MI() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bjF.toString();
    }

    public void a(aeu aeuVar) {
        aau.JG().a(chf.a(aKr, this, this, aeuVar));
        this.bjF = aeuVar;
    }

    public void C(ByteBuffer byteBuffer) {
        aau.JG().a(chf.a(aKs, this, this, byteBuffer));
        this.aET = byteBuffer;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aET = byteBuffer.slice();
        byteBuffer.position(byteBuffer.position() + byteBuffer.remaining());
        try {
            this.aET.rewind();
            this.bjF = aff.f(-1, this.aET);
        } catch (IOException e) {
            bjE.log(Level.WARNING, "Error parsing ObjectDescriptor", (Throwable) e);
        } catch (IndexOutOfBoundsException e2) {
            bjE.log(Level.WARNING, "Error parsing ObjectDescriptor", (Throwable) e2);
        }
    }
}
