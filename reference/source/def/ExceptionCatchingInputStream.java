/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rr
 * 原始类名 : ExceptionCatchingInputStream
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.io.IOException;
import java.io.InputStream;
import java.util.Queue;

/* compiled from: ExceptionCatchingInputStream.java */
/* loaded from: classes.dex */
public class ExceptionCatchingInputStream extends InputStream {
    private static final Queue<rr> aJF = rz.dd(0);
    private InputStream aJG;
    private IOException aJH;

    @NonNull
    public static rr n(@NonNull InputStream inputStream) {
        rr poll;
        synchronized (aJF) {
            poll = aJF.poll();
        }
        if (poll == null) {
            poll = new ExceptionCatchingInputStream();
        }
        poll.setInputStream(inputStream);
        return poll;
    }

    static void BC() {
        while (!aJF.isEmpty()) {
            aJF.remove();
        }
    }

    rr() {
    }

    void setInputStream(@NonNull InputStream inputStream) {
        this.aJG = inputStream;
    }

    @Override // java.io.InputStream
    public int available() throws IOException {
        return this.aJG.available();
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.aJG.close();
    }

    @Override // java.io.InputStream
    public void mark(int i) {
        this.aJG.mark(i);
    }

    @Override // java.io.InputStream
    public boolean markSupported() {
        return this.aJG.markSupported();
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr) {
        try {
            return this.aJG.read(bArr);
        } catch (IOException e) {
            this.aJH = e;
            return -1;
        }
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr, int i, int i2) {
        try {
            return this.aJG.read(bArr, i, i2);
        } catch (IOException e) {
            this.aJH = e;
            return -1;
        }
    }

    @Override // java.io.InputStream
    public synchronized void reset() throws IOException {
        this.aJG.reset();
    }

    @Override // java.io.InputStream
    public long skip(long j) {
        try {
            return this.aJG.skip(j);
        } catch (IOException e) {
            this.aJH = e;
            return 0L;
        }
    }

    @Override // java.io.InputStream
    public int read() {
        try {
            return this.aJG.read();
        } catch (IOException e) {
            this.aJH = e;
            return -1;
        }
    }

    @Nullable
    public IOException BD() {
        return this.aJH;
    }

    public void release() {
        this.aJH = null;
        this.aJG = null;
        synchronized (aJF) {
            aJF.offer(this);
        }
    }
}
