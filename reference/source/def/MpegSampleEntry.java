/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wh
 * 原始类名 : MpegSampleEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.Arrays;

/* compiled from: MpegSampleEntry.java */
/* loaded from: classes.dex */
public class MpegSampleEntry extends AbstractSampleEntry {
    public wh() {
        super("mp4s");
    }

    public wh(String str) {
        super(str);
    }

    @Override // def.we, def.aam, def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        ByteBuffer allocate = ByteBuffer.allocate(8);
        aapVar.read(allocate);
        allocate.position(6);
        this.aLm = sm.p(allocate);
        a(aapVar, j - 8, siVar);
    }

    @Override // def.we, def.aam, def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        writableByteChannel.write(JD());
        ByteBuffer allocate = ByteBuffer.allocate(8);
        allocate.position(6);
        so.d(allocate, this.aLm);
        writableByteChannel.write((ByteBuffer) allocate.rewind());
        b(writableByteChannel);
    }

    @Override // def.aao
    public String toString() {
        return "MpegSampleEntry" + Arrays.asList(Ch());
    }

    @Override // def.aam, def.sv
    public long getSize() {
        long JE = JE() + 8;
        return JE + ((this.aNC || JE >= 4294967296L) ? 16 : 8);
    }
}
