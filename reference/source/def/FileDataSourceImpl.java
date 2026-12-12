/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aar
 * 原始类名 : FileDataSourceImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aar.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.os.EnvironmentCompat;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.channels.WritableByteChannel;

/* compiled from: FileDataSourceImpl.java */
/* loaded from: classes3.dex */
public class FileDataSourceImpl implements DataSource {
    FileChannel bay;
    String filename;

    public aar(File file) throws FileNotFoundException {
        this.bay = new FileInputStream(file).getChannel();
        this.filename = file.getName();
    }

    public aar(String str) throws FileNotFoundException {
        File file = new File(str);
        this.bay = new FileInputStream(file).getChannel();
        this.filename = file.getName();
    }

    public aar(FileChannel fileChannel) {
        this.bay = fileChannel;
        this.filename = EnvironmentCompat.MEDIA_UNKNOWN;
    }

    public aar(FileChannel fileChannel, String str) {
        this.bay = fileChannel;
        this.filename = str;
    }

    @Override // def.aap
    public int read(ByteBuffer byteBuffer) throws IOException {
        return this.bay.read(byteBuffer);
    }

    @Override // def.aap
    public long size() throws IOException {
        return this.bay.size();
    }

    @Override // def.aap
    public long position() throws IOException {
        return this.bay.position();
    }

    @Override // def.aap
    public void aO(long j) throws IOException {
        this.bay.position(j);
    }

    @Override // def.aap
    public long transferTo(long j, long j2, WritableByteChannel writableByteChannel) throws IOException {
        return this.bay.transferTo(j, j2, writableByteChannel);
    }

    @Override // def.aap
    public ByteBuffer l(long j, long j2) throws IOException {
        return this.bay.map(FileChannel.MapMode.READ_ONLY, j, j2);
    }

    @Override // def.aap, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.bay.close();
    }

    public String toString() {
        return this.filename;
    }
}
