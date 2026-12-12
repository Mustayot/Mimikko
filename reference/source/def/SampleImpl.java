/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abe
 * 原始类名 : SampleImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abe.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: SampleImpl.java */
/* loaded from: classes3.dex */
public class SampleImpl implements Sample {
    private final tb aKR;
    private ByteBuffer[] baV;
    private final long offset;
    private final long size;

    public abe(ByteBuffer byteBuffer) {
        this.offset = -1L;
        this.size = byteBuffer.limit();
        this.baV = new ByteBuffer[]{byteBuffer};
        this.aKR = null;
    }

    public abe(ByteBuffer[] byteBufferArr) {
        this.offset = -1L;
        int i = 0;
        for (ByteBuffer byteBuffer : byteBufferArr) {
            i += byteBuffer.remaining();
        }
        this.size = i;
        this.baV = byteBufferArr;
        this.aKR = null;
    }

    public abe(long j, long j2, ByteBuffer byteBuffer) {
        this.offset = j;
        this.size = j2;
        this.baV = new ByteBuffer[]{byteBuffer};
        this.aKR = null;
    }

    public abe(long j, long j2, tb tbVar) {
        this.offset = j;
        this.size = j2;
        this.baV = null;
        this.aKR = tbVar;
    }

    protected void Kb() {
        if (this.baV != null) {
            return;
        }
        if (this.aKR == null) {
            throw new RuntimeException("Missing parent container, can't read sample " + this);
        }
        try {
            this.baV = new ByteBuffer[]{this.aKR.k(this.offset, this.size)};
        } catch (IOException e) {
            throw new RuntimeException("couldn't read sample " + this, e);
        }
    }

    @Override // def.abd
    public void c(WritableByteChannel writableByteChannel) throws IOException {
        Kb();
        for (ByteBuffer byteBuffer : this.baV) {
            writableByteChannel.write(byteBuffer.duplicate());
        }
    }

    @Override // def.abd
    public long getSize() {
        return this.size;
    }

    @Override // def.abd
    public ByteBuffer asByteBuffer() {
        Kb();
        ByteBuffer wrap = ByteBuffer.wrap(new byte[agv.bA(this.size)]);
        for (ByteBuffer byteBuffer : this.baV) {
            wrap.put(byteBuffer.duplicate());
        }
        wrap.rewind();
        return wrap;
    }

    public String toString() {
        return "SampleImpl{offset=" + this.offset + "{size=" + this.size + '}';
    }
}
