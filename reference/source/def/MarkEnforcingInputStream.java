/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rv
 * 原始类名 : MarkEnforcingInputStream
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: MarkEnforcingInputStream.java */
/* loaded from: classes.dex */
public class MarkEnforcingInputStream extends FilterInputStream {
    private static final int UNSET = Integer.MIN_VALUE;
    private static final int aJL = -1;
    private int aJM;

    public rv(@NonNull InputStream inputStream) {
        super(inputStream);
        this.aJM = Integer.MIN_VALUE;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public synchronized void mark(int i) {
        super.mark(i);
        this.aJM = i;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public int read() throws IOException {
        if (ac(1L) == -1) {
            return -1;
        }
        int read = super.read();
        ad(1L);
        return read;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public int read(@NonNull byte[] bArr, int i, int i2) throws IOException {
        int ac = (int) ac(i2);
        if (ac == -1) {
            return -1;
        }
        int read = super.read(bArr, i, ac);
        ad(read);
        return read;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public synchronized void reset() throws IOException {
        super.reset();
        this.aJM = Integer.MIN_VALUE;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public long skip(long j) throws IOException {
        long ac = ac(j);
        if (ac == -1) {
            return 0L;
        }
        long skip = super.skip(ac);
        ad(skip);
        return skip;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public int available() throws IOException {
        return this.aJM == Integer.MIN_VALUE ? super.available() : Math.min(this.aJM, super.available());
    }

    private long ac(long j) {
        if (this.aJM == 0) {
            return -1L;
        }
        return (this.aJM == Integer.MIN_VALUE || j <= ((long) this.aJM)) ? j : this.aJM;
    }

    private void ad(long j) {
        if (this.aJM == Integer.MIN_VALUE || j == -1) {
            return;
        }
        this.aJM = (int) (this.aJM - j);
    }
}
