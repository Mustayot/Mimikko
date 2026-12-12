/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdv
 * 原始类名 : RealBufferedSink
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.media.session.PlaybackStateCompat;
import java.io.EOFException;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;

/* compiled from: RealBufferedSink.java */
/* loaded from: classes3.dex */
final class RealBufferedSink implements BufferedSink {
    public final cdf buffer = new Buffer();
    boolean closed;
    public final cea dYV;

    cdv(cea ceaVar) {
        if (ceaVar == null) {
            throw new NullPointerException("sink == null");
        }
        this.dYV = ceaVar;
    }

    @Override // def.cdg, def.cdh
    public cdf aTW() {
        return this.buffer;
    }

    @Override // def.cea
    public void write(cdf cdfVar, long j) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.write(cdfVar, j);
        aUr();
    }

    @Override // def.cdg
    public cdg d(cdi cdiVar) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.d(cdiVar);
        return aUr();
    }

    @Override // def.cdg
    public cdg oW(String str) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.oW(str);
        return aUr();
    }

    @Override // def.cdg
    public cdg z(String str, int i, int i2) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.z(str, i, i2);
        return aUr();
    }

    @Override // def.cdg
    public cdg sD(int i) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.sD(i);
        return aUr();
    }

    @Override // def.cdg
    public cdg d(String str, Charset charset) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.d(str, charset);
        return aUr();
    }

    @Override // def.cdg
    public cdg b(String str, int i, int i2, Charset charset) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.b(str, i, i2, charset);
        return aUr();
    }

    @Override // def.cdg
    public cdg bk(byte[] bArr) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.bk(bArr);
        return aUr();
    }

    @Override // def.cdg
    public cdg m(byte[] bArr, int i, int i2) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.m(bArr, i, i2);
        return aUr();
    }

    @Override // java.nio.channels.WritableByteChannel
    public int write(ByteBuffer byteBuffer) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        int write = this.buffer.write(byteBuffer);
        aUr();
        return write;
    }

    @Override // def.cdg
    public long a(ceb cebVar) throws IOException {
        if (cebVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        long j = 0;
        while (true) {
            long read = cebVar.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI);
            if (read == -1) {
                return j;
            }
            j += read;
            aUr();
        }
    }

    @Override // def.cdg
    public cdg a(ceb cebVar, long j) throws IOException {
        while (j > 0) {
            long read = cebVar.read(this.buffer, j);
            if (read == -1) {
                throw new EOFException();
            }
            j -= read;
            aUr();
        }
        return this;
    }

    @Override // def.cdg
    public cdg sC(int i) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.sC(i);
        return aUr();
    }

    @Override // def.cdg
    public cdg sB(int i) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.sB(i);
        return aUr();
    }

    @Override // def.cdg
    public cdg sA(int i) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.sA(i);
        return aUr();
    }

    @Override // def.cdg
    public cdg sz(int i) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.sz(i);
        return aUr();
    }

    @Override // def.cdg
    public cdg sy(int i) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.sy(i);
        return aUr();
    }

    @Override // def.cdg
    public cdg dQ(long j) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.dQ(j);
        return aUr();
    }

    @Override // def.cdg
    public cdg dP(long j) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.dP(j);
        return aUr();
    }

    @Override // def.cdg
    public cdg dO(long j) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.dO(j);
        return aUr();
    }

    @Override // def.cdg
    public cdg dN(long j) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        this.buffer.dN(j);
        return aUr();
    }

    @Override // def.cdg
    public cdg aUr() throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        long aUc = this.buffer.aUc();
        if (aUc > 0) {
            this.dYV.write(this.buffer, aUc);
        }
        return this;
    }

    @Override // def.cdg
    public cdg aTZ() throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        long size = this.buffer.size();
        if (size > 0) {
            this.dYV.write(this.buffer, size);
        }
        return this;
    }

    @Override // def.cdg
    public OutputStream aTX() {
        return new OutputStream() { // from class: def.cdv.1
            @Override // java.io.OutputStream
            public void write(int i) throws IOException {
                if (cdv.this.closed) {
                    throw new IOException("closed");
                }
                cdv.this.buffer.sC((byte) i);
                cdv.this.aUr();
            }

            @Override // java.io.OutputStream
            public void write(byte[] bArr, int i, int i2) throws IOException {
                if (cdv.this.closed) {
                    throw new IOException("closed");
                }
                cdv.this.buffer.m(bArr, i, i2);
                cdv.this.aUr();
            }

            @Override // java.io.OutputStream, java.io.Flushable
            public void flush() throws IOException {
                if (cdv.this.closed) {
                    return;
                }
                cdv.this.flush();
            }

            @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                cdv.this.close();
            }

            public String toString() {
                return cdv.this + ".outputStream()";
            }
        };
    }

    @Override // def.cdg, def.cea, java.io.Flushable
    public void flush() throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        if (this.buffer.size > 0) {
            this.dYV.write(this.buffer, this.buffer.size);
        }
        this.dYV.flush();
    }

    @Override // java.nio.channels.Channel
    public boolean isOpen() {
        return !this.closed;
    }

    @Override // def.cea, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.closed) {
            return;
        }
        Throwable th = null;
        try {
            if (this.buffer.size > 0) {
                this.dYV.write(this.buffer, this.buffer.size);
            }
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            this.dYV.close();
        } catch (Throwable th3) {
            if (th == null) {
                th = th3;
            }
        }
        this.closed = true;
        if (th != null) {
            cee.Q(th);
        }
    }

    @Override // def.cea
    public cec timeout() {
        return this.dYV.timeout();
    }

    public String toString() {
        return "buffer(" + this.dYV + ")";
    }
}
