/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xy
 * 原始类名 : FileCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;

/* compiled from: FileCache.java */
/* loaded from: classes.dex */
public class FileCache implements Cache {
    private static final String aQS = ".download";
    private final xx aPQ;
    private RandomAccessFile aQT;
    public File file;

    public xy(File file) throws ProxyCacheException {
        this(file, new UnlimitedDiskUsage());
    }

    public xy(File file, xx xxVar) throws ProxyCacheException {
        File file2;
        try {
            if (xxVar == null) {
                throw new NullPointerException();
            }
            this.aPQ = xxVar;
            ya.w(file.getParentFile());
            boolean exists = file.exists();
            if (exists) {
                file2 = file;
            } else {
                file2 = new File(file.getParentFile(), file.getName() + aQS);
            }
            this.file = file2;
            this.aQT = new RandomAccessFile(this.file, exists ? "r" : "rw");
        } catch (IOException e) {
            throw new ProxyCacheException("Error using file " + file + " as disc cache", e);
        }
    }

    @Override // def.xe
    public synchronized long Gg() throws ProxyCacheException {
        try {
        } catch (IOException e) {
            throw new ProxyCacheException("Error reading length of file " + this.file, e);
        }
        return (int) this.aQT.length();
    }

    @Override // def.xe
    public synchronized int a(byte[] bArr, long j, int i) throws ProxyCacheException {
        try {
            this.aQT.seek(j);
        } catch (IOException e) {
            throw new ProxyCacheException(String.format("Error reading %d bytes with offset %d from file[%d bytes] to buffer[%d bytes]", Integer.valueOf(i), Long.valueOf(j), Long.valueOf(Gg()), Integer.valueOf(bArr.length)), e);
        }
        return this.aQT.read(bArr, 0, i);
    }

    @Override // def.xe
    public synchronized void h(byte[] bArr, int i) throws ProxyCacheException {
        try {
            if (isCompleted()) {
                throw new ProxyCacheException("Error append cache: cache file " + this.file + " is completed!");
            }
            this.aQT.seek(Gg());
            this.aQT.write(bArr, 0, i);
        } catch (IOException e) {
            throw new ProxyCacheException(String.format("Error writing %d bytes to %s from buffer with size %d", Integer.valueOf(i), this.aQT, Integer.valueOf(bArr.length)), e);
        }
    }

    @Override // def.xe
    public synchronized void close() throws ProxyCacheException {
        try {
            this.aQT.close();
            this.aPQ.u(this.file);
        } catch (IOException e) {
            throw new ProxyCacheException("Error closing file " + this.file, e);
        }
    }

    @Override // def.xe
    public synchronized void complete() throws ProxyCacheException {
        if (isCompleted()) {
            return;
        }
        close();
        File file = new File(this.file.getParentFile(), this.file.getName().substring(0, this.file.getName().length() - aQS.length()));
        if (!this.file.renameTo(file)) {
            throw new ProxyCacheException("Error renaming file " + this.file + " to " + file + " for completion!");
        }
        this.file = file;
        try {
            this.aQT = new RandomAccessFile(this.file, "r");
            this.aPQ.u(this.file);
        } catch (IOException e) {
            throw new ProxyCacheException("Error opening " + this.file + " as disc cache", e);
        }
    }

    @Override // def.xe
    public synchronized boolean isCompleted() {
        return !v(this.file);
    }

    public File getFile() {
        return this.file;
    }

    private boolean v(File file) {
        return file.getName().endsWith(aQS);
    }
}
