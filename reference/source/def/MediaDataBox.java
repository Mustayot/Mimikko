/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wc
 * 原始类名 : MediaDataBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.logging.Logger;

/* compiled from: MediaDataBox.java */
/* loaded from: classes.dex */
public final class MediaDataBox implements Box {
    public static final String TYPE = "mdat";
    private static Logger aKc = Logger.getLogger(wc.class.getName());
    tb aKR;
    boolean aNC = false;
    private aap aND;
    private long offset;
    private long size;

    @Override // def.sv
    public String getType() {
        return TYPE;
    }

    @Override // def.sv
    public tb BV() {
        return this.aKR;
    }

    @Override // def.sv
    public void a(tb tbVar) {
        this.aKR = tbVar;
    }

    private static void a(aap aapVar, long j, long j2, WritableByteChannel writableByteChannel) throws IOException {
        long j3 = 0;
        while (j3 < j2) {
            j3 += aapVar.transferTo(j + j3, Math.min(67076096L, j2 - j3), writableByteChannel);
        }
    }

    @Override // def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        a(this.aND, this.offset, this.size, writableByteChannel);
    }

    @Override // def.sv
    public long getSize() {
        return this.size;
    }

    @Override // def.sv
    public long BW() {
        return this.offset;
    }

    @Override // def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        this.offset = aapVar.position() - byteBuffer.remaining();
        this.aND = aapVar;
        this.size = byteBuffer.remaining() + j;
        aapVar.aO(aapVar.position() + j);
    }

    public String toString() {
        return "MediaDataBox{size=" + this.size + '}';
    }
}
