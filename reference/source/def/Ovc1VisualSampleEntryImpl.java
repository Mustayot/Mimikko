/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wi
 * 原始类名 : Ovc1VisualSampleEntryImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: Ovc1VisualSampleEntryImpl.java */
/* loaded from: classes.dex */
public class Ovc1VisualSampleEntryImpl extends AbstractSampleEntry {
    public static final String TYPE = "ovc1";
    private byte[] aOj;

    public wi() {
        super(TYPE);
        this.aOj = new byte[0];
    }

    public byte[] Fs() {
        return this.aOj;
    }

    public void C(byte[] bArr) {
        this.aOj = bArr;
    }

    @Override // def.we, def.aam, def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        ByteBuffer allocate = ByteBuffer.allocate(agv.bA(j));
        aapVar.read(allocate);
        allocate.position(6);
        this.aLm = sm.p(allocate);
        this.aOj = new byte[allocate.remaining()];
        allocate.get(this.aOj);
    }

    @Override // def.we, def.aam, def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        writableByteChannel.write(JD());
        ByteBuffer allocate = ByteBuffer.allocate(8);
        allocate.position(6);
        so.d(allocate, this.aLm);
        writableByteChannel.write((ByteBuffer) allocate.rewind());
        writableByteChannel.write(ByteBuffer.wrap(this.aOj));
    }

    @Override // def.aam, def.sv
    public long getSize() {
        int i = 16;
        if (!this.aNC && this.aOj.length + 16 < 4294967296L) {
            i = 8;
        }
        return i + this.aOj.length + 8;
    }
}
