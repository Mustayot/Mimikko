/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tt
 * 原始类名 : ItemProtectionBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: ItemProtectionBox.java */
/* loaded from: classes.dex */
public class ItemProtectionBox extends AbstractContainerBox implements FullBox {
    public static final String TYPE = "ipro";
    private int flags;
    private int version;

    public tt() {
        super(TYPE);
    }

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

    public uo Cz() {
        if (G(uo.class).isEmpty()) {
            return null;
        }
        return (uo) G(uo.class).get(0);
    }

    @Override // def.aam, def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        ByteBuffer allocate = ByteBuffer.allocate(6);
        aapVar.read(allocate);
        allocate.rewind();
        this.version = sm.r(allocate);
        this.flags = sm.o(allocate);
        a(aapVar, j - 6, siVar);
    }

    @Override // def.aam, def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        writableByteChannel.write(JD());
        ByteBuffer allocate = ByteBuffer.allocate(6);
        so.f(allocate, this.version);
        so.c(allocate, this.flags);
        so.d(allocate, Ch().size());
        writableByteChannel.write((ByteBuffer) allocate.rewind());
        b(writableByteChannel);
    }

    @Override // def.aam, def.sv
    public long getSize() {
        long JE = JE() + 6;
        return JE + ((this.aNC || JE >= 4294967296L) ? 16 : 8);
    }
}
