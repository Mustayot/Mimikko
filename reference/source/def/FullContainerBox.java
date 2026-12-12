/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aas
 * 原始类名 : FullContainerBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aas.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.List;
import java.util.logging.Logger;

/* compiled from: FullContainerBox.java */
/* loaded from: classes3.dex */
public abstract class FullContainerBox extends AbstractContainerBox implements FullBox {
    private static Logger aKc = Logger.getLogger(aas.class.getName());
    private int flags;
    private int version;

    @Override // def.tn
    public int getVersion() {
        return this.version;
    }

    @Override // def.tn
    public void setVersion(int i) {
        this.version = i;
    }

    @Override // def.tn
    public int getFlags() {
        return this.flags;
    }

    @Override // def.tn
    public void setFlags(int i) {
        this.flags = i;
    }

    @Override // def.aao, def.tb
    public <T extends Box> List<T> G(Class<T> cls) {
        return a(cls, false);
    }

    public aas(String str) {
        super(str);
    }

    @Override // def.aam, def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        ByteBuffer allocate = ByteBuffer.allocate(4);
        aapVar.read(allocate);
        F((ByteBuffer) allocate.rewind());
        super.a(aapVar, byteBuffer, j, siVar);
    }

    @Override // def.aam, def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        super.a(writableByteChannel);
    }

    @Override // def.aao
    public String toString() {
        return String.valueOf(getClass().getSimpleName()) + "[childBoxes]";
    }

    protected final long F(ByteBuffer byteBuffer) {
        this.version = sm.r(byteBuffer);
        this.flags = sm.o(byteBuffer);
        return 4L;
    }

    protected final void G(ByteBuffer byteBuffer) {
        so.f(byteBuffer, this.version);
        so.c(byteBuffer, this.flags);
    }

    @Override // def.aam
    protected ByteBuffer JD() {
        ByteBuffer wrap;
        if (this.aNC || getSize() >= 4294967296L) {
            byte[] bArr = new byte[20];
            bArr[3] = 1;
            bArr[4] = this.type.getBytes()[0];
            bArr[5] = this.type.getBytes()[1];
            bArr[6] = this.type.getBytes()[2];
            bArr[7] = this.type.getBytes()[3];
            wrap = ByteBuffer.wrap(bArr);
            wrap.position(8);
            so.a(wrap, getSize());
            G(wrap);
        } else {
            byte[] bArr2 = new byte[12];
            bArr2[4] = this.type.getBytes()[0];
            bArr2[5] = this.type.getBytes()[1];
            bArr2[6] = this.type.getBytes()[2];
            bArr2[7] = this.type.getBytes()[3];
            wrap = ByteBuffer.wrap(bArr2);
            so.b(wrap, getSize());
            wrap.position(8);
            G(wrap);
        }
        wrap.rewind();
        return wrap;
    }
}
