/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aaq
 * 原始类名 : DirectFileReadDataSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aaq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: DirectFileReadDataSource.java */
/* loaded from: classes3.dex */
public class DirectFileReadDataSource implements DataSource {
    private static final int baw = 8192;
    private RandomAccessFile bax;
    private String filename;

    public aaq(File file) throws IOException {
        this.bax = new RandomAccessFile(file, "r");
        this.filename = file.getName();
    }

    @Override // def.aap
    public int read(ByteBuffer byteBuffer) throws IOException {
        int remaining = byteBuffer.remaining();
        byte[] bArr = new byte[8192];
        int i = 0;
        int i2 = 0;
        while (i < remaining) {
            i2 = this.bax.read(bArr, 0, Math.min(remaining - i, 8192));
            if (i2 < 0) {
                break;
            }
            i += i2;
            byteBuffer.put(bArr, 0, i2);
        }
        if (i2 >= 0 || i != 0) {
            return i;
        }
        return -1;
    }

    public int L(ByteBuffer byteBuffer) throws IOException {
        byte[] bArr = new byte[byteBuffer.remaining()];
        int read = this.bax.read(bArr);
        byteBuffer.put(bArr, 0, read);
        return read;
    }

    @Override // def.aap
    public long size() throws IOException {
        return this.bax.length();
    }

    @Override // def.aap
    public long position() throws IOException {
        return this.bax.getFilePointer();
    }

    @Override // def.aap
    public void aO(long j) throws IOException {
        this.bax.seek(j);
    }

    @Override // def.aap
    public long transferTo(long j, long j2, WritableByteChannel writableByteChannel) throws IOException {
        return writableByteChannel.write(l(j, j2));
    }

    @Override // def.aap
    public ByteBuffer l(long j, long j2) throws IOException {
        this.bax.seek(j);
        byte[] bArr = new byte[agv.bA(j2)];
        this.bax.readFully(bArr);
        return ByteBuffer.wrap(bArr);
    }

    @Override // def.aap, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.bax.close();
    }

    public String toString() {
        return this.filename;
    }
}
