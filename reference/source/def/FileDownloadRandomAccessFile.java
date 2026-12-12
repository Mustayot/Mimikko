/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aox
 * 原始类名 : FileDownloadRandomAccessFile
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aox.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.FileDownloadHelper;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileDescriptor;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;

/* compiled from: FileDownloadRandomAccessFile.java */
/* loaded from: classes3.dex */
public class FileDownloadRandomAccessFile implements FileDownloadOutputStream {
    private final BufferedOutputStream bBg;
    private final RandomAccessFile bBh;
    private final FileDescriptor fd;

    aox(File file) throws IOException {
        this.bBh = new RandomAccessFile(file, "rw");
        this.fd = this.bBh.getFD();
        this.bBg = new BufferedOutputStream(new FileOutputStream(this.bBh.getFD()));
    }

    @Override // def.aow
    public void write(byte[] bArr, int i, int i2) throws IOException {
        this.bBg.write(bArr, i, i2);
    }

    @Override // def.aow
    public void Vt() throws IOException {
        this.bBg.flush();
        this.fd.sync();
    }

    @Override // def.aow
    public void close() throws IOException {
        this.bBg.close();
        this.bBh.close();
    }

    @Override // def.aow
    public void seek(long j) throws IOException {
        this.bBh.seek(j);
    }

    @Override // def.aow
    public void setLength(long j) throws IOException {
        this.bBh.setLength(j);
    }

    /* compiled from: FileDownloadRandomAccessFile.java */
    public static class R implements FileDownloadHelper.e {
        @Override // def.apb.e
        public boolean Vu() {
            return true;
        }

        @Override // def.apb.e
        public aow M(File file) throws IOException {
            return new FileDownloadRandomAccessFile(file);
        }
    }
}
