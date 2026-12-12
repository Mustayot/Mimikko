/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aat
 * 原始类名 : MemoryDataSourceImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aat.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: MemoryDataSourceImpl.java */
/* loaded from: classes3.dex */
public class MemoryDataSourceImpl implements DataSource {
    ByteBuffer aET;

    @Override // def.aap, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
    }

    public aat(byte[] bArr) {
        this.aET = ByteBuffer.wrap(bArr);
    }

    public aat(ByteBuffer byteBuffer) {
        this.aET = byteBuffer;
    }

    @Override // def.aap
    public int read(ByteBuffer byteBuffer) throws IOException {
        if (this.aET.remaining() == 0 && byteBuffer.remaining() != 0) {
            return -1;
        }
        int min = Math.min(byteBuffer.remaining(), this.aET.remaining());
        if (byteBuffer.hasArray()) {
            byteBuffer.put(this.aET.array(), this.aET.position(), min);
            this.aET.position(this.aET.position() + min);
        } else {
            byte[] bArr = new byte[min];
            this.aET.get(bArr);
            byteBuffer.put(bArr);
        }
        return min;
    }

    @Override // def.aap
    public long size() throws IOException {
        return this.aET.capacity();
    }

    @Override // def.aap
    public long position() throws IOException {
        return this.aET.position();
    }

    @Override // def.aap
    public void aO(long j) throws IOException {
        this.aET.position(agv.bA(j));
    }

    @Override // def.aap
    public long transferTo(long j, long j2, WritableByteChannel writableByteChannel) throws IOException {
        return writableByteChannel.write((ByteBuffer) ((ByteBuffer) this.aET.position(agv.bA(j))).slice().limit(agv.bA(j2)));
    }

    @Override // def.aap
    public ByteBuffer l(long j, long j2) throws IOException {
        int position = this.aET.position();
        this.aET.position(agv.bA(j));
        ByteBuffer slice = this.aET.slice();
        slice.limit(agv.bA(j2));
        this.aET.position(position);
        return slice;
    }
}
