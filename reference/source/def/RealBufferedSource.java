/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdw
 * 原始类名 : RealBufferedSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/cdw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.media.session.PlaybackStateCompat;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import javax.annotation.Nullable;

/* compiled from: RealBufferedSource.java */
/* loaded from: classes.dex */
final class RealBufferedSource implements BufferedSource {
    public final cdf buffer = new Buffer();
    boolean closed;
    public final ceb dYW;

    cdw(ceb cebVar) {
        if (cebVar == null) {
            throw new NullPointerException("source == null");
        }
        this.dYW = cebVar;
    }

    @Override // def.cdh
    public cdf aTW() {
        return this.buffer;
    }

    @Override // def.ceb
    public long read(cdf cdfVar, long j) throws IOException {
        if (cdfVar == null) {
            throw new IllegalArgumentException("sink == null");
        }
        if (j < 0) {
            throw new IllegalArgumentException("byteCount < 0: " + j);
        }
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        if (this.buffer.size == 0 && this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1) {
            return -1L;
        }
        return this.buffer.read(cdfVar, Math.min(j, this.buffer.size));
    }

    @Override // def.cdh
    public boolean aUa() throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        return this.buffer.aUa() && this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1;
    }

    @Override // def.cdh
    public void dA(long j) throws IOException {
        if (!dB(j)) {
            throw new EOFException();
        }
    }

    @Override // def.cdh
    public boolean dB(long j) throws IOException {
        if (j < 0) {
            throw new IllegalArgumentException("byteCount < 0: " + j);
        }
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        while (this.buffer.size < j) {
            if (this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1) {
                return false;
            }
        }
        return true;
    }

    @Override // def.cdh
    public byte readByte() throws IOException {
        dA(1L);
        return this.buffer.readByte();
    }

    @Override // def.cdh
    public cdi readByteString() throws IOException {
        this.buffer.a(this.dYW);
        return this.buffer.readByteString();
    }

    @Override // def.cdh
    public cdi dD(long j) throws IOException {
        dA(j);
        return this.buffer.dD(j);
    }

    @Override // def.cdh
    public int a(cdt cdtVar) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        do {
            int b = this.buffer.b(cdtVar);
            if (b == -1) {
                return -1;
            }
            long size = cdtVar.dYR[b].size();
            if (size <= this.buffer.size) {
                this.buffer.dI(size);
                return b;
            }
        } while (this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) != -1);
        return -1;
    }

    @Override // def.cdh
    public byte[] ap() throws IOException {
        this.buffer.a(this.dYW);
        return this.buffer.ap();
    }

    @Override // def.cdh
    public byte[] dH(long j) throws IOException {
        dA(j);
        return this.buffer.dH(j);
    }

    @Override // def.cdh
    public int read(byte[] bArr) throws IOException {
        return read(bArr, 0, bArr.length);
    }

    @Override // def.cdh
    public void readFully(byte[] bArr) throws IOException {
        try {
            dA(bArr.length);
            this.buffer.readFully(bArr);
        } catch (EOFException e) {
            int i = 0;
            while (this.buffer.size > 0) {
                int read = this.buffer.read(bArr, i, (int) this.buffer.size);
                if (read == -1) {
                    throw new AssertionError();
                }
                i += read;
            }
            throw e;
        }
    }

    @Override // def.cdh
    public int read(byte[] bArr, int i, int i2) throws IOException {
        long j = i2;
        cee.checkOffsetAndCount(bArr.length, i, j);
        if (this.buffer.size == 0 && this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1) {
            return -1;
        }
        return this.buffer.read(bArr, i, (int) Math.min(j, this.buffer.size));
    }

    @Override // java.nio.channels.ReadableByteChannel
    public int read(ByteBuffer byteBuffer) throws IOException {
        if (this.buffer.size == 0 && this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1) {
            return -1;
        }
        return this.buffer.read(byteBuffer);
    }

    @Override // def.cdh
    public void a(cdf cdfVar, long j) throws IOException {
        try {
            dA(j);
            this.buffer.a(cdfVar, j);
        } catch (EOFException e) {
            cdfVar.a((ceb) this.buffer);
            throw e;
        }
    }

    @Override // def.cdh
    public long a(cea ceaVar) throws IOException {
        if (ceaVar == null) {
            throw new IllegalArgumentException("sink == null");
        }
        long j = 0;
        while (this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) != -1) {
            long aUc = this.buffer.aUc();
            if (aUc > 0) {
                j += aUc;
                ceaVar.write(this.buffer, aUc);
            }
        }
        if (this.buffer.size() <= 0) {
            return j;
        }
        long size = j + this.buffer.size();
        ceaVar.write(this.buffer, this.buffer.size());
        return size;
    }

    @Override // def.cdh
    public String aUi() throws IOException {
        this.buffer.a(this.dYW);
        return this.buffer.aUi();
    }

    @Override // def.cdh
    public String dE(long j) throws IOException {
        dA(j);
        return this.buffer.dE(j);
    }

    @Override // def.cdh
    public String c(Charset charset) throws IOException {
        if (charset == null) {
            throw new IllegalArgumentException("charset == null");
        }
        this.buffer.a(this.dYW);
        return this.buffer.c(charset);
    }

    @Override // def.cdh
    public String a(long j, Charset charset) throws IOException {
        dA(j);
        if (charset == null) {
            throw new IllegalArgumentException("charset == null");
        }
        return this.buffer.a(j, charset);
    }

    @Override // def.cdh
    @Nullable
    public String aUj() throws IOException {
        long v = v((byte) 10);
        if (v != -1) {
            return this.buffer.dG(v);
        }
        if (this.buffer.size != 0) {
            return dE(this.buffer.size);
        }
        return null;
    }

    @Override // def.cdh
    public String aUk() throws IOException {
        return dF(bzw.MAX_VALUE);
    }

    @Override // def.cdh
    public String dF(long j) throws IOException {
        if (j < 0) {
            throw new IllegalArgumentException("limit < 0: " + j);
        }
        long j2 = j == bzw.MAX_VALUE ? Long.MAX_VALUE : j + 1;
        long a = a((byte) 10, 0L, j2);
        if (a != -1) {
            return this.buffer.dG(a);
        }
        if (j2 < bzw.MAX_VALUE && dB(j2) && this.buffer.dC(j2 - 1) == 13 && dB(1 + j2) && this.buffer.dC(j2) == 10) {
            return this.buffer.dG(j2);
        }
        cdf cdfVar = new Buffer();
        this.buffer.a(cdfVar, 0L, Math.min(32L, this.buffer.size()));
        throw new EOFException("\\n not found: limit=" + Math.min(this.buffer.size(), j) + " content=" + cdfVar.readByteString().hex() + kotlin.text.aa.dSt);
    }

    @Override // def.cdh
    public int aUl() throws IOException {
        dA(1L);
        byte dC = this.buffer.dC(0L);
        if ((dC & 224) == 192) {
            dA(2L);
        } else if ((dC & 240) == 224) {
            dA(3L);
        } else if ((dC & 248) == 240) {
            dA(4L);
        }
        return this.buffer.aUl();
    }

    @Override // def.cdh
    public short readShort() throws IOException {
        dA(2L);
        return this.buffer.readShort();
    }

    @Override // def.cdh
    public short aUd() throws IOException {
        dA(2L);
        return this.buffer.aUd();
    }

    @Override // def.cdh
    public int readInt() throws IOException {
        dA(4L);
        return this.buffer.readInt();
    }

    @Override // def.cdh
    public int aUe() throws IOException {
        dA(4L);
        return this.buffer.aUe();
    }

    @Override // def.cdh
    public long readLong() throws IOException {
        dA(8L);
        return this.buffer.readLong();
    }

    @Override // def.cdh
    public long aUf() throws IOException {
        dA(8L);
        return this.buffer.aUf();
    }

    @Override // def.cdh
    public long aUg() throws IOException {
        byte dC;
        dA(1L);
        int i = 0;
        while (true) {
            int i2 = i + 1;
            if (!dB(i2)) {
                break;
            }
            dC = this.buffer.dC(i);
            if ((dC < 48 || dC > 57) && !(i == 0 && dC == 45)) {
                break;
            }
            i = i2;
        }
        if (i == 0) {
            throw new NumberFormatException(String.format("Expected leading [0-9] or '-' character but was %#x", Byte.valueOf(dC)));
        }
        return this.buffer.aUg();
    }

    /* JADX WARN: Code restructure failed: missing block: B:20:0x0032, code lost:
    
        if (r1 == 0) goto L21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x0049, code lost:
    
        throw new java.lang.NumberFormatException(java.lang.String.format("Expected leading [0-9a-fA-F] character but was %#x", java.lang.Byte.valueOf(r3)));
     */
    @Override // def.cdh
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public long aUh() throws IOException {
        dA(1L);
        int i = 0;
        while (true) {
            int i2 = i + 1;
            if (!dB(i2)) {
                break;
            }
            byte dC = this.buffer.dC(i);
            if ((dC < 48 || dC > 57) && ((dC < 97 || dC > 102) && (dC < 65 || dC > 70))) {
                break;
            }
            i = i2;
        }
        return this.buffer.aUh();
    }

    @Override // def.cdh
    public void dI(long j) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        while (j > 0) {
            if (this.buffer.size == 0 && this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1) {
                throw new EOFException();
            }
            long min = Math.min(j, this.buffer.size());
            this.buffer.dI(min);
            j -= min;
        }
    }

    @Override // def.cdh
    public long v(byte b) throws IOException {
        return a(b, 0L, bzw.MAX_VALUE);
    }

    @Override // def.cdh
    public long c(byte b, long j) throws IOException {
        return a(b, j, bzw.MAX_VALUE);
    }

    @Override // def.cdh
    public long a(byte b, long j, long j2) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        if (j < 0 || j2 < j) {
            throw new IllegalArgumentException(String.format("fromIndex=%s toIndex=%s", Long.valueOf(j), Long.valueOf(j2)));
        }
        while (j < j2) {
            long a = this.buffer.a(b, j, j2);
            if (a != -1) {
                return a;
            }
            long j3 = this.buffer.size;
            if (j3 >= j2 || this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1) {
                return -1L;
            }
            j = Math.max(j, j3);
        }
        return -1L;
    }

    @Override // def.cdh
    public long b(cdi cdiVar) throws IOException {
        return a(cdiVar, 0L);
    }

    @Override // def.cdh
    public long a(cdi cdiVar, long j) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        while (true) {
            long a = this.buffer.a(cdiVar, j);
            if (a != -1) {
                return a;
            }
            long j2 = this.buffer.size;
            if (this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1) {
                return -1L;
            }
            j = Math.max(j, (j2 - cdiVar.size()) + 1);
        }
    }

    @Override // def.cdh
    public long c(cdi cdiVar) throws IOException {
        return b(cdiVar, 0L);
    }

    @Override // def.cdh
    public long b(cdi cdiVar, long j) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        while (true) {
            long b = this.buffer.b(cdiVar, j);
            if (b != -1) {
                return b;
            }
            long j2 = this.buffer.size;
            if (this.dYW.read(this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1) {
                return -1L;
            }
            j = Math.max(j, j2);
        }
    }

    @Override // def.cdh
    public boolean a(long j, cdi cdiVar) throws IOException {
        return a(j, cdiVar, 0, cdiVar.size());
    }

    @Override // def.cdh
    public boolean a(long j, cdi cdiVar, int i, int i2) throws IOException {
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        if (j < 0 || i < 0 || i2 < 0 || cdiVar.size() - i < i2) {
            return false;
        }
        for (int i3 = 0; i3 < i2; i3++) {
            long j2 = i3 + j;
            if (!dB(1 + j2) || this.buffer.dC(j2) != cdiVar.getByte(i + i3)) {
                return false;
            }
        }
        return true;
    }

    @Override // def.cdh
    public InputStream aUb() {
        return new InputStream() { // from class: def.cdw.1
            @Override // java.io.InputStream
            public int read() throws IOException {
                if (cdw.this.closed) {
                    throw new IOException("closed");
                }
                if (cdw.this.buffer.size == 0 && cdw.this.dYW.read(cdw.this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1) {
                    return -1;
                }
                return cdw.this.buffer.readByte() & com.liulishuo.filedownloader.model.b.bAr;
            }

            @Override // java.io.InputStream
            public int read(byte[] bArr, int i, int i2) throws IOException {
                if (cdw.this.closed) {
                    throw new IOException("closed");
                }
                cee.checkOffsetAndCount(bArr.length, i, i2);
                if (cdw.this.buffer.size == 0 && cdw.this.dYW.read(cdw.this.buffer, PlaybackStateCompat.ACTION_PLAY_FROM_URI) == -1) {
                    return -1;
                }
                return cdw.this.buffer.read(bArr, i, i2);
            }

            @Override // java.io.InputStream
            public int available() throws IOException {
                if (cdw.this.closed) {
                    throw new IOException("closed");
                }
                return (int) Math.min(cdw.this.buffer.size, 2147483647L);
            }

            @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                cdw.this.close();
            }

            public String toString() {
                return cdw.this + ".inputStream()";
            }
        };
    }

    @Override // java.nio.channels.Channel
    public boolean isOpen() {
        return !this.closed;
    }

    @Override // def.ceb, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.closed) {
            return;
        }
        this.closed = true;
        this.dYW.close();
        this.buffer.clear();
    }

    @Override // def.ceb
    public cec timeout() {
        return this.dYW.timeout();
    }

    public String toString() {
        return "buffer(" + this.dYW + ")";
    }
}
