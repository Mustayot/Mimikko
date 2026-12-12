/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdf
 * 原始类名 : Buffer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/cdf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.media.session.PlaybackStateCompat;
import com.mimikko.servant.utils.ResumeUtils;
import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.nio.channels.ByteChannel;
import java.nio.charset.Charset;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import javax.annotation.Nullable;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/* compiled from: Buffer.java */
/* loaded from: classes.dex */
public final class Buffer implements BufferedSink, cdh, Cloneable, ByteChannel {
    private static final byte[] dYs = {48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 97, 98, 99, 100, 101, 102};
    static final int dYt = 65533;

    @Nullable
    cdx dYu;
    long size;

    @Override // def.cdg, def.cdh
    public cdf aTW() {
        return this;
    }

    @Override // def.cdg
    /* renamed from: aTY, reason: merged with bridge method [inline-methods] */
    public cdf aUr() {
        return this;
    }

    @Override // def.cdg
    public cdg aTZ() {
        return this;
    }

    @Override // def.cea, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
    }

    @Override // def.cdg, def.cea, java.io.Flushable
    public void flush() {
    }

    @Override // java.nio.channels.Channel
    public boolean isOpen() {
        return true;
    }

    public long size() {
        return this.size;
    }

    @Override // def.cdg
    public OutputStream aTX() {
        return new OutputStream() { // from class: def.cdf.1
            @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() {
            }

            @Override // java.io.OutputStream, java.io.Flushable
            public void flush() {
            }

            @Override // java.io.OutputStream
            public void write(int i) {
                cdf.this.sC((byte) i);
            }

            @Override // java.io.OutputStream
            public void write(byte[] bArr, int i, int i2) {
                cdf.this.m(bArr, i, i2);
            }

            public String toString() {
                return cdf.this + ".outputStream()";
            }
        };
    }

    @Override // def.cdh
    public boolean aUa() {
        return this.size == 0;
    }

    @Override // def.cdh
    public void dA(long j) throws EOFException {
        if (this.size < j) {
            throw new EOFException();
        }
    }

    @Override // def.cdh
    public boolean dB(long j) {
        return this.size >= j;
    }

    @Override // def.cdh
    public InputStream aUb() {
        return new InputStream() { // from class: def.cdf.2
            @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() {
            }

            @Override // java.io.InputStream
            public int read() {
                if (cdf.this.size > 0) {
                    return cdf.this.readByte() & com.liulishuo.filedownloader.model.b.bAr;
                }
                return -1;
            }

            @Override // java.io.InputStream
            public int read(byte[] bArr, int i, int i2) {
                return cdf.this.read(bArr, i, i2);
            }

            @Override // java.io.InputStream
            public int available() {
                return (int) Math.min(cdf.this.size, 2147483647L);
            }

            public String toString() {
                return cdf.this + ".inputStream()";
            }
        };
    }

    public cdf a(OutputStream outputStream) throws IOException {
        return a(outputStream, 0L, this.size);
    }

    public cdf a(OutputStream outputStream, long j, long j2) throws IOException {
        if (outputStream == null) {
            throw new IllegalArgumentException("out == null");
        }
        cee.checkOffsetAndCount(this.size, j, j2);
        if (j2 == 0) {
            return this;
        }
        cdx cdxVar = this.dYu;
        while (j >= cdxVar.limit - cdxVar.pos) {
            j -= cdxVar.limit - cdxVar.pos;
            cdxVar = cdxVar.dZd;
        }
        while (j2 > 0) {
            int min = (int) Math.min(cdxVar.limit - r8, j2);
            outputStream.write(cdxVar.data, (int) (cdxVar.pos + j), min);
            j2 -= min;
            cdxVar = cdxVar.dZd;
            j = 0;
        }
        return this;
    }

    public cdf a(cdf cdfVar, long j, long j2) {
        if (cdfVar == null) {
            throw new IllegalArgumentException("out == null");
        }
        cee.checkOffsetAndCount(this.size, j, j2);
        if (j2 == 0) {
            return this;
        }
        cdfVar.size += j2;
        cdx cdxVar = this.dYu;
        while (j >= cdxVar.limit - cdxVar.pos) {
            j -= cdxVar.limit - cdxVar.pos;
            cdxVar = cdxVar.dZd;
        }
        while (j2 > 0) {
            cdx aUF = cdxVar.aUF();
            aUF.pos = (int) (aUF.pos + j);
            aUF.limit = Math.min(aUF.pos + ((int) j2), aUF.limit);
            if (cdfVar.dYu == null) {
                aUF.dZe = aUF;
                aUF.dZd = aUF;
                cdfVar.dYu = aUF;
            } else {
                cdfVar.dYu.dZe.a(aUF);
            }
            j2 -= aUF.limit - aUF.pos;
            cdxVar = cdxVar.dZd;
            j = 0;
        }
        return this;
    }

    public cdf b(OutputStream outputStream) throws IOException {
        return c(outputStream, this.size);
    }

    public cdf c(OutputStream outputStream, long j) throws IOException {
        if (outputStream == null) {
            throw new IllegalArgumentException("out == null");
        }
        cee.checkOffsetAndCount(this.size, 0L, j);
        cdx cdxVar = this.dYu;
        while (j > 0) {
            int min = (int) Math.min(j, cdxVar.limit - cdxVar.pos);
            outputStream.write(cdxVar.data, cdxVar.pos, min);
            cdxVar.pos += min;
            long j2 = min;
            this.size -= j2;
            j -= j2;
            if (cdxVar.pos == cdxVar.limit) {
                cdx aUH = cdxVar.aUH();
                this.dYu = aUH;
                cdy.b(cdxVar);
                cdxVar = aUH;
            }
        }
        return this;
    }

    public cdf J(InputStream inputStream) throws IOException {
        a(inputStream, bzw.MAX_VALUE, true);
        return this;
    }

    public cdf b(InputStream inputStream, long j) throws IOException {
        if (j < 0) {
            throw new IllegalArgumentException("byteCount < 0: " + j);
        }
        a(inputStream, j, false);
        return this;
    }

    private void a(InputStream inputStream, long j, boolean z) throws IOException {
        if (inputStream == null) {
            throw new IllegalArgumentException("in == null");
        }
        while (true) {
            if (j <= 0 && !z) {
                return;
            }
            cdx sw = sw(1);
            int read = inputStream.read(sw.data, sw.limit, (int) Math.min(j, 8192 - sw.limit));
            if (read == -1) {
                if (!z) {
                    throw new EOFException();
                }
                return;
            } else {
                sw.limit += read;
                long j2 = read;
                this.size += j2;
                j -= j2;
            }
        }
    }

    public long aUc() {
        long j = this.size;
        if (j == 0) {
            return 0L;
        }
        cdx cdxVar = this.dYu.dZe;
        return (cdxVar.limit >= 8192 || !cdxVar.dZc) ? j : j - (cdxVar.limit - cdxVar.pos);
    }

    @Override // def.cdh
    public byte readByte() {
        if (this.size == 0) {
            throw new IllegalStateException("size == 0");
        }
        cdx cdxVar = this.dYu;
        int i = cdxVar.pos;
        int i2 = cdxVar.limit;
        int i3 = i + 1;
        byte b = cdxVar.data[i];
        this.size--;
        if (i3 == i2) {
            this.dYu = cdxVar.aUH();
            cdy.b(cdxVar);
        } else {
            cdxVar.pos = i3;
        }
        return b;
    }

    public byte dC(long j) {
        cee.checkOffsetAndCount(this.size, j, 1L);
        if (this.size - j > j) {
            cdx cdxVar = this.dYu;
            while (true) {
                long j2 = cdxVar.limit - cdxVar.pos;
                if (j >= j2) {
                    j -= j2;
                    cdxVar = cdxVar.dZd;
                } else {
                    return cdxVar.data[cdxVar.pos + ((int) j)];
                }
            }
        } else {
            long j3 = j - this.size;
            cdx cdxVar2 = this.dYu;
            do {
                cdxVar2 = cdxVar2.dZe;
                j3 += cdxVar2.limit - cdxVar2.pos;
            } while (j3 < 0);
            return cdxVar2.data[cdxVar2.pos + ((int) j3)];
        }
    }

    @Override // def.cdh
    public short readShort() {
        if (this.size < 2) {
            throw new IllegalStateException("size < 2: " + this.size);
        }
        cdx cdxVar = this.dYu;
        int i = cdxVar.pos;
        int i2 = cdxVar.limit;
        if (i2 - i < 2) {
            return (short) (((readByte() & com.liulishuo.filedownloader.model.b.bAr) << 8) | (readByte() & com.liulishuo.filedownloader.model.b.bAr));
        }
        byte[] bArr = cdxVar.data;
        int i3 = i + 1;
        int i4 = i3 + 1;
        int i5 = ((bArr[i] & com.liulishuo.filedownloader.model.b.bAr) << 8) | (bArr[i3] & com.liulishuo.filedownloader.model.b.bAr);
        this.size -= 2;
        if (i4 == i2) {
            this.dYu = cdxVar.aUH();
            cdy.b(cdxVar);
        } else {
            cdxVar.pos = i4;
        }
        return (short) i5;
    }

    @Override // def.cdh
    public int readInt() {
        if (this.size < 4) {
            throw new IllegalStateException("size < 4: " + this.size);
        }
        cdx cdxVar = this.dYu;
        int i = cdxVar.pos;
        int i2 = cdxVar.limit;
        if (i2 - i < 4) {
            return ((readByte() & com.liulishuo.filedownloader.model.b.bAr) << 24) | ((readByte() & com.liulishuo.filedownloader.model.b.bAr) << 16) | ((readByte() & com.liulishuo.filedownloader.model.b.bAr) << 8) | (readByte() & com.liulishuo.filedownloader.model.b.bAr);
        }
        byte[] bArr = cdxVar.data;
        int i3 = i + 1;
        int i4 = i3 + 1;
        int i5 = ((bArr[i] & com.liulishuo.filedownloader.model.b.bAr) << 24) | ((bArr[i3] & com.liulishuo.filedownloader.model.b.bAr) << 16);
        int i6 = i4 + 1;
        int i7 = i5 | ((bArr[i4] & com.liulishuo.filedownloader.model.b.bAr) << 8);
        int i8 = i6 + 1;
        int i9 = i7 | (bArr[i6] & com.liulishuo.filedownloader.model.b.bAr);
        this.size -= 4;
        if (i8 == i2) {
            this.dYu = cdxVar.aUH();
            cdy.b(cdxVar);
        } else {
            cdxVar.pos = i8;
        }
        return i9;
    }

    @Override // def.cdh
    public long readLong() {
        if (this.size < 8) {
            throw new IllegalStateException("size < 8: " + this.size);
        }
        cdx cdxVar = this.dYu;
        int i = cdxVar.pos;
        int i2 = cdxVar.limit;
        if (i2 - i < 8) {
            return ((readInt() & 4294967295L) << 32) | (4294967295L & readInt());
        }
        byte[] bArr = cdxVar.data;
        long j = (bArr[i] & 255) << 56;
        long j2 = j | ((bArr[r8] & 255) << 48);
        long j3 = j2 | ((bArr[r1] & 255) << 40);
        long j4 = j3 | ((bArr[r8] & 255) << 32) | ((bArr[r1] & 255) << 24);
        long j5 = j4 | ((bArr[r6] & 255) << 16);
        long j6 = ((bArr[r1] & 255) << 8) | j5;
        int i3 = i + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1;
        long j7 = (bArr[r6] & 255) | j6;
        this.size -= 8;
        if (i3 == i2) {
            this.dYu = cdxVar.aUH();
            cdy.b(cdxVar);
        } else {
            cdxVar.pos = i3;
        }
        return j7;
    }

    @Override // def.cdh
    public short aUd() {
        return cee.v(readShort());
    }

    @Override // def.cdh
    public int aUe() {
        return cee.sI(readInt());
    }

    @Override // def.cdh
    public long aUf() {
        return cee.dT(readLong());
    }

    /* JADX WARN: Removed duplicated region for block: B:36:0x009c  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00aa  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x00ae A[EDGE_INSN: B:47:0x00ae->B:41:0x00ae BREAK  A[LOOP:0: B:4:0x0010->B:46:?], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:48:0x00a6  */
    @Override // def.cdh
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public long aUg() {
        long j = 0;
        if (this.size == 0) {
            throw new IllegalStateException("size == 0");
        }
        int i = 0;
        long j2 = -7;
        boolean z = false;
        boolean z2 = false;
        do {
            cdx cdxVar = this.dYu;
            byte[] bArr = cdxVar.data;
            int i2 = cdxVar.pos;
            int i3 = cdxVar.limit;
            while (i2 < i3) {
                byte b = bArr[i2];
                if (b >= 48 && b <= 57) {
                    int i4 = 48 - b;
                    if (j < -922337203685477580L || (j == -922337203685477580L && i4 < j2)) {
                        cdf sC = new Buffer().dO(j).sC(b);
                        if (!z) {
                            sC.readByte();
                        }
                        throw new NumberFormatException("Number too large: " + sC.aUi());
                    }
                    j = (j * 10) + i4;
                } else if (b == 45 && i == 0) {
                    j2--;
                    z = true;
                } else {
                    if (i == 0) {
                        throw new NumberFormatException("Expected leading [0-9] or '-' character but was 0x" + Integer.toHexString(b));
                    }
                    z2 = true;
                    if (i2 != i3) {
                        this.dYu = cdxVar.aUH();
                        cdy.b(cdxVar);
                    } else {
                        cdxVar.pos = i2;
                    }
                    if (!z2) {
                        break;
                    }
                }
                i2++;
                i++;
            }
            if (i2 != i3) {
            }
            if (!z2) {
            }
        } while (this.dYu != null);
        this.size -= i;
        return z ? j : -j;
    }

    /* JADX WARN: Removed duplicated region for block: B:32:0x0094  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x00a2  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00a6 A[EDGE_INSN: B:40:0x00a6->B:37:0x00a6 BREAK  A[LOOP:0: B:4:0x000b->B:39:?], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x009e  */
    @Override // def.cdh
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public long aUh() {
        int i;
        if (this.size == 0) {
            throw new IllegalStateException("size == 0");
        }
        int i2 = 0;
        long j = 0;
        boolean z = false;
        do {
            cdx cdxVar = this.dYu;
            byte[] bArr = cdxVar.data;
            int i3 = cdxVar.pos;
            int i4 = cdxVar.limit;
            while (i3 < i4) {
                byte b = bArr[i3];
                if (b >= 48 && b <= 57) {
                    i = b - 48;
                } else if (b >= 97 && b <= 102) {
                    i = (b - 97) + 10;
                } else if (b >= 65 && b <= 70) {
                    i = (b - 65) + 10;
                } else {
                    if (i2 == 0) {
                        throw new NumberFormatException("Expected leading [0-9a-fA-F] character but was 0x" + Integer.toHexString(b));
                    }
                    z = true;
                    if (i3 != i4) {
                        this.dYu = cdxVar.aUH();
                        cdy.b(cdxVar);
                    } else {
                        cdxVar.pos = i3;
                    }
                    if (!z) {
                        break;
                    }
                }
                if (((-1152921504606846976L) & j) != 0) {
                    throw new NumberFormatException("Number too large: " + new Buffer().dN(j).sC(b).aUi());
                }
                j = (j << 4) | i;
                i3++;
                i2++;
            }
            if (i3 != i4) {
            }
            if (!z) {
            }
        } while (this.dYu != null);
        this.size -= i2;
        return j;
    }

    @Override // def.cdh
    public cdi readByteString() {
        return new ByteString(ap());
    }

    @Override // def.cdh
    public cdi dD(long j) throws EOFException {
        return new ByteString(dH(j));
    }

    @Override // def.cdh
    public int a(cdt cdtVar) {
        cdx cdxVar = this.dYu;
        if (cdxVar == null) {
            return cdtVar.indexOf(cdi.EMPTY);
        }
        cdi[] cdiVarArr = cdtVar.dYR;
        int length = cdiVarArr.length;
        for (int i = 0; i < length; i++) {
            cdi cdiVar = cdiVarArr[i];
            if (this.size >= cdiVar.size() && a(cdxVar, cdxVar.pos, cdiVar, 0, cdiVar.size())) {
                try {
                    dI(cdiVar.size());
                    return i;
                } catch (EOFException e) {
                    throw new AssertionError(e);
                }
            }
        }
        return -1;
    }

    int b(cdt cdtVar) {
        cdx cdxVar = this.dYu;
        cdi[] cdiVarArr = cdtVar.dYR;
        int length = cdiVarArr.length;
        for (int i = 0; i < length; i++) {
            cdi cdiVar = cdiVarArr[i];
            int min = (int) Math.min(this.size, cdiVar.size());
            if (min == 0 || a(cdxVar, cdxVar.pos, cdiVar, 0, min)) {
                return i;
            }
        }
        return -1;
    }

    @Override // def.cdh
    public void a(cdf cdfVar, long j) throws EOFException {
        if (this.size < j) {
            cdfVar.write(this, this.size);
            throw new EOFException();
        }
        cdfVar.write(this, j);
    }

    @Override // def.cdh
    public long a(cea ceaVar) throws IOException {
        long j = this.size;
        if (j > 0) {
            ceaVar.write(this, j);
        }
        return j;
    }

    @Override // def.cdh
    public String aUi() {
        try {
            return a(this.size, cee.UTF_8);
        } catch (EOFException e) {
            throw new AssertionError(e);
        }
    }

    @Override // def.cdh
    public String dE(long j) throws EOFException {
        return a(j, cee.UTF_8);
    }

    @Override // def.cdh
    public String c(Charset charset) {
        try {
            return a(this.size, charset);
        } catch (EOFException e) {
            throw new AssertionError(e);
        }
    }

    @Override // def.cdh
    public String a(long j, Charset charset) throws EOFException {
        cee.checkOffsetAndCount(this.size, 0L, j);
        if (charset == null) {
            throw new IllegalArgumentException("charset == null");
        }
        if (j > 2147483647L) {
            throw new IllegalArgumentException("byteCount > Integer.MAX_VALUE: " + j);
        }
        if (j == 0) {
            return "";
        }
        cdx cdxVar = this.dYu;
        if (cdxVar.pos + j > cdxVar.limit) {
            return new String(dH(j), charset);
        }
        String str = new String(cdxVar.data, cdxVar.pos, (int) j, charset);
        cdxVar.pos = (int) (cdxVar.pos + j);
        this.size -= j;
        if (cdxVar.pos == cdxVar.limit) {
            this.dYu = cdxVar.aUH();
            cdy.b(cdxVar);
        }
        return str;
    }

    @Override // def.cdh
    @Nullable
    public String aUj() throws EOFException {
        long v = v((byte) 10);
        if (v != -1) {
            return dG(v);
        }
        if (this.size != 0) {
            return dE(this.size);
        }
        return null;
    }

    @Override // def.cdh
    public String aUk() throws EOFException {
        return dF(bzw.MAX_VALUE);
    }

    @Override // def.cdh
    public String dF(long j) throws EOFException {
        if (j < 0) {
            throw new IllegalArgumentException("limit < 0: " + j);
        }
        long j2 = bzw.MAX_VALUE;
        if (j != bzw.MAX_VALUE) {
            j2 = j + 1;
        }
        long a2 = a((byte) 10, 0L, j2);
        if (a2 != -1) {
            return dG(a2);
        }
        if (j2 < size() && dC(j2 - 1) == 13 && dC(j2) == 10) {
            return dG(j2);
        }
        cdf cdfVar = new Buffer();
        a(cdfVar, 0L, Math.min(32L, size()));
        throw new EOFException("\\n not found: limit=" + Math.min(size(), j) + " content=" + cdfVar.readByteString().hex() + kotlin.text.aa.dSt);
    }

    String dG(long j) throws EOFException {
        if (j > 0) {
            long j2 = j - 1;
            if (dC(j2) == 13) {
                String dE = dE(j2);
                dI(2L);
                return dE;
            }
        }
        String dE2 = dE(j);
        dI(1L);
        return dE2;
    }

    @Override // def.cdh
    public int aUl() throws EOFException {
        int i;
        int i2;
        int i3;
        if (this.size == 0) {
            throw new EOFException();
        }
        byte dC = dC(0L);
        if ((dC & byx.MIN_VALUE) == 0) {
            i = dC & byx.MAX_VALUE;
            i2 = 1;
            i3 = 0;
        } else if ((dC & 224) == 192) {
            i = dC & 31;
            i2 = 2;
            i3 = 128;
        } else if ((dC & 240) == 224) {
            i = dC & com.umeng.commonsdk.proguard.ar.m;
            i2 = 3;
            i3 = 2048;
        } else {
            if ((dC & 248) != 240) {
                dI(1L);
                return dYt;
            }
            i = dC & 7;
            i2 = 4;
            i3 = 65536;
        }
        long j = i2;
        if (this.size < j) {
            throw new EOFException("size < " + i2 + ": " + this.size + " (to read code point prefixed 0x" + Integer.toHexString(dC) + ")");
        }
        for (int i4 = 1; i4 < i2; i4++) {
            long j2 = i4;
            byte dC2 = dC(j2);
            if ((dC2 & 192) != 128) {
                dI(j2);
                return dYt;
            }
            i = (i << 6) | (dC2 & 63);
        }
        dI(j);
        return i > 1114111 ? dYt : ((i < 55296 || i > 57343) && i >= i3) ? i : dYt;
    }

    @Override // def.cdh
    public byte[] ap() {
        try {
            return dH(this.size);
        } catch (EOFException e) {
            throw new AssertionError(e);
        }
    }

    @Override // def.cdh
    public byte[] dH(long j) throws EOFException {
        cee.checkOffsetAndCount(this.size, 0L, j);
        if (j > 2147483647L) {
            throw new IllegalArgumentException("byteCount > Integer.MAX_VALUE: " + j);
        }
        byte[] bArr = new byte[(int) j];
        readFully(bArr);
        return bArr;
    }

    @Override // def.cdh
    public int read(byte[] bArr) {
        return read(bArr, 0, bArr.length);
    }

    @Override // def.cdh
    public void readFully(byte[] bArr) throws EOFException {
        int i = 0;
        while (i < bArr.length) {
            int read = read(bArr, i, bArr.length - i);
            if (read == -1) {
                throw new EOFException();
            }
            i += read;
        }
    }

    @Override // def.cdh
    public int read(byte[] bArr, int i, int i2) {
        cee.checkOffsetAndCount(bArr.length, i, i2);
        cdx cdxVar = this.dYu;
        if (cdxVar == null) {
            return -1;
        }
        int min = Math.min(i2, cdxVar.limit - cdxVar.pos);
        System.arraycopy(cdxVar.data, cdxVar.pos, bArr, i, min);
        cdxVar.pos += min;
        this.size -= min;
        if (cdxVar.pos == cdxVar.limit) {
            this.dYu = cdxVar.aUH();
            cdy.b(cdxVar);
        }
        return min;
    }

    @Override // java.nio.channels.ReadableByteChannel
    public int read(ByteBuffer byteBuffer) throws IOException {
        cdx cdxVar = this.dYu;
        if (cdxVar == null) {
            return -1;
        }
        int min = Math.min(byteBuffer.remaining(), cdxVar.limit - cdxVar.pos);
        byteBuffer.put(cdxVar.data, cdxVar.pos, min);
        cdxVar.pos += min;
        this.size -= min;
        if (cdxVar.pos == cdxVar.limit) {
            this.dYu = cdxVar.aUH();
            cdy.b(cdxVar);
        }
        return min;
    }

    public void clear() {
        try {
            dI(this.size);
        } catch (EOFException e) {
            throw new AssertionError(e);
        }
    }

    @Override // def.cdh
    public void dI(long j) throws EOFException {
        while (j > 0) {
            if (this.dYu == null) {
                throw new EOFException();
            }
            int min = (int) Math.min(j, this.dYu.limit - this.dYu.pos);
            long j2 = min;
            this.size -= j2;
            j -= j2;
            this.dYu.pos += min;
            if (this.dYu.pos == this.dYu.limit) {
                cdx cdxVar = this.dYu;
                this.dYu = cdxVar.aUH();
                cdy.b(cdxVar);
            }
        }
    }

    @Override // def.cdg
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public cdf d(cdi cdiVar) {
        if (cdiVar == null) {
            throw new IllegalArgumentException("byteString == null");
        }
        cdiVar.write(this);
        return this;
    }

    @Override // def.cdg
    /* renamed from: oU, reason: merged with bridge method [inline-methods] */
    public cdf oW(String str) {
        return z(str, 0, str.length());
    }

    @Override // def.cdg
    /* renamed from: y, reason: merged with bridge method [inline-methods] */
    public cdf z(String str, int i, int i2) {
        if (str == null) {
            throw new IllegalArgumentException("string == null");
        }
        if (i < 0) {
            throw new IllegalArgumentException("beginIndex < 0: " + i);
        }
        if (i2 < i) {
            throw new IllegalArgumentException("endIndex < beginIndex: " + i2 + " < " + i);
        }
        if (i2 > str.length()) {
            throw new IllegalArgumentException("endIndex > string.length: " + i2 + " > " + str.length());
        }
        while (i < i2) {
            char charAt = str.charAt(i);
            if (charAt < 128) {
                cdx sw = sw(1);
                byte[] bArr = sw.data;
                int i3 = sw.limit - i;
                int min = Math.min(i2, 8192 - i3);
                int i4 = i + 1;
                bArr[i + i3] = (byte) charAt;
                while (i4 < min) {
                    char charAt2 = str.charAt(i4);
                    if (charAt2 >= 128) {
                        break;
                    }
                    bArr[i4 + i3] = (byte) charAt2;
                    i4++;
                }
                int i5 = (i3 + i4) - sw.limit;
                sw.limit += i5;
                this.size += i5;
                i = i4;
            } else if (charAt < 2048) {
                sC((charAt >> 6) | 192);
                sC((charAt & '?') | 128);
                i++;
            } else if (charAt < 55296 || charAt > 57343) {
                sC((charAt >> '\f') | 224);
                sC(((charAt >> 6) & 63) | 128);
                sC((charAt & '?') | 128);
                i++;
            } else {
                int i6 = i + 1;
                char charAt3 = i6 < i2 ? str.charAt(i6) : (char) 0;
                if (charAt > 56319 || charAt3 < 56320 || charAt3 > 57343) {
                    sC(63);
                    i = i6;
                } else {
                    int i7 = (((charAt & 10239) << 10) | (9215 & charAt3)) + 65536;
                    sC((i7 >> 18) | com.android.launcher3.bb.Iu);
                    sC(((i7 >> 12) & 63) | 128);
                    sC(((i7 >> 6) & 63) | 128);
                    sC((i7 & 63) | 128);
                    i += 2;
                }
            }
        }
        return this;
    }

    @Override // def.cdg
    /* renamed from: sq, reason: merged with bridge method [inline-methods] */
    public cdf sD(int i) {
        if (i < 128) {
            sC(i);
        } else if (i < 2048) {
            sC((i >> 6) | 192);
            sC((i & 63) | 128);
        } else if (i < 65536) {
            if (i >= 55296 && i <= 57343) {
                sC(63);
            } else {
                sC((i >> 12) | 224);
                sC(((i >> 6) & 63) | 128);
                sC((i & 63) | 128);
            }
        } else if (i <= 1114111) {
            sC((i >> 18) | com.android.launcher3.bb.Iu);
            sC(((i >> 12) & 63) | 128);
            sC(((i >> 6) & 63) | 128);
            sC((i & 63) | 128);
        } else {
            throw new IllegalArgumentException("Unexpected code point: " + Integer.toHexString(i));
        }
        return this;
    }

    @Override // def.cdg
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public cdf d(String str, Charset charset) {
        return b(str, 0, str.length(), charset);
    }

    @Override // def.cdg
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public cdf b(String str, int i, int i2, Charset charset) {
        if (str == null) {
            throw new IllegalArgumentException("string == null");
        }
        if (i < 0) {
            throw new IllegalAccessError("beginIndex < 0: " + i);
        }
        if (i2 < i) {
            throw new IllegalArgumentException("endIndex < beginIndex: " + i2 + " < " + i);
        }
        if (i2 <= str.length()) {
            if (charset == null) {
                throw new IllegalArgumentException("charset == null");
            }
            if (charset.equals(cee.UTF_8)) {
                return z(str, i, i2);
            }
            byte[] bytes = str.substring(i, i2).getBytes(charset);
            return m(bytes, 0, bytes.length);
        }
        throw new IllegalArgumentException("endIndex > string.length: " + i2 + " > " + str.length());
    }

    @Override // def.cdg
    /* renamed from: bj, reason: merged with bridge method [inline-methods] */
    public cdf bk(byte[] bArr) {
        if (bArr == null) {
            throw new IllegalArgumentException("source == null");
        }
        return m(bArr, 0, bArr.length);
    }

    @Override // def.cdg
    /* renamed from: l, reason: merged with bridge method [inline-methods] */
    public cdf m(byte[] bArr, int i, int i2) {
        if (bArr == null) {
            throw new IllegalArgumentException("source == null");
        }
        long j = i2;
        cee.checkOffsetAndCount(bArr.length, i, j);
        int i3 = i2 + i;
        while (i < i3) {
            cdx sw = sw(1);
            int min = Math.min(i3 - i, 8192 - sw.limit);
            System.arraycopy(bArr, i, sw.data, sw.limit, min);
            i += min;
            sw.limit += min;
        }
        this.size += j;
        return this;
    }

    @Override // java.nio.channels.WritableByteChannel
    public int write(ByteBuffer byteBuffer) throws IOException {
        if (byteBuffer == null) {
            throw new IllegalArgumentException("source == null");
        }
        int remaining = byteBuffer.remaining();
        int i = remaining;
        while (i > 0) {
            cdx sw = sw(1);
            int min = Math.min(i, 8192 - sw.limit);
            byteBuffer.get(sw.data, sw.limit, min);
            i -= min;
            sw.limit += min;
        }
        this.size += remaining;
        return remaining;
    }

    @Override // def.cdg
    public long a(ceb cebVar) throws IOException {
        if (cebVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        long j = 0;
        while (true) {
            long read = cebVar.read(this, PlaybackStateCompat.ACTION_PLAY_FROM_URI);
            if (read == -1) {
                return j;
            }
            j += read;
        }
    }

    @Override // def.cdg
    public cdg a(ceb cebVar, long j) throws IOException {
        while (j > 0) {
            long read = cebVar.read(this, j);
            if (read == -1) {
                throw new EOFException();
            }
            j -= read;
        }
        return this;
    }

    @Override // def.cdg
    /* renamed from: sr, reason: merged with bridge method [inline-methods] */
    public cdf sC(int i) {
        cdx sw = sw(1);
        byte[] bArr = sw.data;
        int i2 = sw.limit;
        sw.limit = i2 + 1;
        bArr[i2] = (byte) i;
        this.size++;
        return this;
    }

    @Override // def.cdg
    /* renamed from: ss, reason: merged with bridge method [inline-methods] */
    public cdf sB(int i) {
        cdx sw = sw(2);
        byte[] bArr = sw.data;
        int i2 = sw.limit;
        int i3 = i2 + 1;
        bArr[i2] = (byte) ((i >>> 8) & 255);
        bArr[i3] = (byte) (i & 255);
        sw.limit = i3 + 1;
        this.size += 2;
        return this;
    }

    @Override // def.cdg
    /* renamed from: st, reason: merged with bridge method [inline-methods] */
    public cdf sA(int i) {
        return sB(cee.v((short) i));
    }

    @Override // def.cdg
    /* renamed from: su, reason: merged with bridge method [inline-methods] */
    public cdf sz(int i) {
        cdx sw = sw(4);
        byte[] bArr = sw.data;
        int i2 = sw.limit;
        int i3 = i2 + 1;
        bArr[i2] = (byte) ((i >>> 24) & 255);
        int i4 = i3 + 1;
        bArr[i3] = (byte) ((i >>> 16) & 255);
        int i5 = i4 + 1;
        bArr[i4] = (byte) ((i >>> 8) & 255);
        bArr[i5] = (byte) (i & 255);
        sw.limit = i5 + 1;
        this.size += 4;
        return this;
    }

    @Override // def.cdg
    /* renamed from: sv, reason: merged with bridge method [inline-methods] */
    public cdf sy(int i) {
        return sz(cee.sI(i));
    }

    @Override // def.cdg
    /* renamed from: dJ, reason: merged with bridge method [inline-methods] */
    public cdf dQ(long j) {
        cdx sw = sw(8);
        byte[] bArr = sw.data;
        int i = sw.limit;
        int i2 = i + 1;
        bArr[i] = (byte) ((j >>> 56) & 255);
        int i3 = i2 + 1;
        bArr[i2] = (byte) ((j >>> 48) & 255);
        int i4 = i3 + 1;
        bArr[i3] = (byte) ((j >>> 40) & 255);
        int i5 = i4 + 1;
        bArr[i4] = (byte) ((j >>> 32) & 255);
        int i6 = i5 + 1;
        bArr[i5] = (byte) ((j >>> 24) & 255);
        int i7 = i6 + 1;
        bArr[i6] = (byte) ((j >>> 16) & 255);
        int i8 = i7 + 1;
        bArr[i7] = (byte) ((j >>> 8) & 255);
        bArr[i8] = (byte) (j & 255);
        sw.limit = i8 + 1;
        this.size += 8;
        return this;
    }

    @Override // def.cdg
    /* renamed from: dK, reason: merged with bridge method [inline-methods] */
    public cdf dP(long j) {
        return dQ(cee.dT(j));
    }

    @Override // def.cdg
    /* renamed from: dL, reason: merged with bridge method [inline-methods] */
    public cdf dO(long j) {
        if (j == 0) {
            return sC(48);
        }
        boolean z = false;
        int i = 1;
        if (j < 0) {
            j = -j;
            if (j < 0) {
                return oW("-9223372036854775808");
            }
            z = true;
        }
        if (j >= 100000000) {
            i = j < 1000000000000L ? j < 10000000000L ? j < 1000000000 ? 9 : 10 : j < 100000000000L ? 11 : 12 : j < 1000000000000000L ? j < 10000000000000L ? 13 : j < 100000000000000L ? 14 : 15 : j < 100000000000000000L ? j < 10000000000000000L ? 16 : 17 : j < 1000000000000000000L ? 18 : 19;
        } else if (j >= ResumeUtils.dka) {
            i = j < 1000000 ? j < 100000 ? 5 : 6 : j < 10000000 ? 7 : 8;
        } else if (j >= 100) {
            i = j < 1000 ? 3 : 4;
        } else if (j >= 10) {
            i = 2;
        }
        if (z) {
            i++;
        }
        cdx sw = sw(i);
        byte[] bArr = sw.data;
        int i2 = sw.limit + i;
        while (j != 0) {
            i2--;
            bArr[i2] = dYs[(int) (j % 10)];
            j /= 10;
        }
        if (z) {
            bArr[i2 - 1] = 45;
        }
        sw.limit += i;
        this.size += i;
        return this;
    }

    @Override // def.cdg
    /* renamed from: dM, reason: merged with bridge method [inline-methods] */
    public cdf dN(long j) {
        if (j == 0) {
            return sC(48);
        }
        int numberOfTrailingZeros = (Long.numberOfTrailingZeros(Long.highestOneBit(j)) / 4) + 1;
        cdx sw = sw(numberOfTrailingZeros);
        byte[] bArr = sw.data;
        int i = sw.limit;
        for (int i2 = (sw.limit + numberOfTrailingZeros) - 1; i2 >= i; i2--) {
            bArr[i2] = dYs[(int) (15 & j)];
            j >>>= 4;
        }
        sw.limit += numberOfTrailingZeros;
        this.size += numberOfTrailingZeros;
        return this;
    }

    cdx sw(int i) {
        if (i < 1 || i > 8192) {
            throw new IllegalArgumentException();
        }
        if (this.dYu == null) {
            this.dYu = cdy.aUJ();
            cdx cdxVar = this.dYu;
            cdx cdxVar2 = this.dYu;
            cdx cdxVar3 = this.dYu;
            cdxVar2.dZe = cdxVar3;
            cdxVar.dZd = cdxVar3;
            return cdxVar3;
        }
        cdx cdxVar4 = this.dYu.dZe;
        return (cdxVar4.limit + i > 8192 || !cdxVar4.dZc) ? cdxVar4.a(cdy.aUJ()) : cdxVar4;
    }

    @Override // def.cea
    public void write(cdf cdfVar, long j) {
        if (cdfVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        if (cdfVar == this) {
            throw new IllegalArgumentException("source == this");
        }
        cee.checkOffsetAndCount(cdfVar.size, 0L, j);
        while (j > 0) {
            if (j < cdfVar.dYu.limit - cdfVar.dYu.pos) {
                cdx cdxVar = this.dYu != null ? this.dYu.dZe : null;
                if (cdxVar != null && cdxVar.dZc) {
                    if ((cdxVar.limit + j) - (cdxVar.dZb ? 0 : cdxVar.pos) <= PlaybackStateCompat.ACTION_PLAY_FROM_URI) {
                        cdfVar.dYu.a(cdxVar, (int) j);
                        cdfVar.size -= j;
                        this.size += j;
                        return;
                    }
                }
                cdfVar.dYu = cdfVar.dYu.sG((int) j);
            }
            cdx cdxVar2 = cdfVar.dYu;
            long j2 = cdxVar2.limit - cdxVar2.pos;
            cdfVar.dYu = cdxVar2.aUH();
            if (this.dYu == null) {
                this.dYu = cdxVar2;
                cdx cdxVar3 = this.dYu;
                cdx cdxVar4 = this.dYu;
                cdx cdxVar5 = this.dYu;
                cdxVar4.dZe = cdxVar5;
                cdxVar3.dZd = cdxVar5;
            } else {
                this.dYu.dZe.a(cdxVar2).aUI();
            }
            cdfVar.size -= j2;
            this.size += j2;
            j -= j2;
        }
    }

    @Override // def.ceb
    public long read(cdf cdfVar, long j) {
        if (cdfVar == null) {
            throw new IllegalArgumentException("sink == null");
        }
        if (j < 0) {
            throw new IllegalArgumentException("byteCount < 0: " + j);
        }
        if (this.size == 0) {
            return -1L;
        }
        if (j > this.size) {
            j = this.size;
        }
        cdfVar.write(this, j);
        return j;
    }

    @Override // def.cdh
    public long v(byte b) {
        return a(b, 0L, bzw.MAX_VALUE);
    }

    @Override // def.cdh
    public long c(byte b, long j) {
        return a(b, j, bzw.MAX_VALUE);
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x0048  */
    @Override // def.cdh
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public long a(byte b, long j, long j2) {
        cdx cdxVar;
        long j3 = 0;
        if (j < 0 || j2 < j) {
            throw new IllegalArgumentException(String.format("size=%s fromIndex=%s toIndex=%s", Long.valueOf(this.size), Long.valueOf(j), Long.valueOf(j2)));
        }
        if (j2 > this.size) {
            j2 = this.size;
        }
        if (j == j2 || (cdxVar = this.dYu) == null) {
            return -1L;
        }
        if (this.size - j >= j) {
            while (true) {
                long j4 = (cdxVar.limit - cdxVar.pos) + j3;
                if (j4 < j) {
                    cdxVar = cdxVar.dZd;
                    j3 = j4;
                }
            }
            while (j3 < j2) {
                byte[] bArr = cdxVar.data;
                int min = (int) Math.min(cdxVar.limit, (cdxVar.pos + j2) - j3);
                for (int i = (int) ((cdxVar.pos + j) - j3); i < min; i++) {
                    if (bArr[i] == b) {
                        return (i - cdxVar.pos) + j3;
                    }
                }
                j = (cdxVar.limit - cdxVar.pos) + j3;
                cdxVar = cdxVar.dZd;
                j3 = j;
            }
            return -1L;
        }
        j3 = this.size;
        while (j3 > j) {
            cdxVar = cdxVar.dZe;
            j3 -= cdxVar.limit - cdxVar.pos;
        }
        while (j3 < j2) {
        }
        return -1L;
    }

    @Override // def.cdh
    public long b(cdi cdiVar) throws IOException {
        return a(cdiVar, 0L);
    }

    @Override // def.cdh
    public long a(cdi cdiVar, long j) throws IOException {
        byte[] bArr;
        cdx cdxVar;
        if (cdiVar.size() == 0) {
            throw new IllegalArgumentException("bytes is empty");
        }
        long j2 = 0;
        if (j < 0) {
            throw new IllegalArgumentException("fromIndex < 0");
        }
        cdx cdxVar2 = this.dYu;
        long j3 = -1;
        if (cdxVar2 == null) {
            return -1L;
        }
        if (this.size - j >= j) {
            while (true) {
                long j4 = (cdxVar2.limit - cdxVar2.pos) + j2;
                if (j4 >= j) {
                    break;
                }
                cdxVar2 = cdxVar2.dZd;
                j2 = j4;
            }
        } else {
            j2 = this.size;
            while (j2 > j) {
                cdxVar2 = cdxVar2.dZe;
                j2 -= cdxVar2.limit - cdxVar2.pos;
            }
        }
        byte b = cdiVar.getByte(0);
        int size = cdiVar.size();
        long j5 = (this.size - size) + 1;
        long j6 = j;
        long j7 = j2;
        cdx cdxVar3 = cdxVar2;
        while (j7 < j5) {
            byte[] bArr2 = cdxVar3.data;
            int min = (int) Math.min(cdxVar3.limit, (cdxVar3.pos + j5) - j7);
            int i = (int) ((cdxVar3.pos + j6) - j7);
            while (i < min) {
                if (bArr2[i] == b) {
                    bArr = bArr2;
                    cdxVar = cdxVar3;
                    if (a(cdxVar3, i + 1, cdiVar, 1, size)) {
                        return (i - cdxVar.pos) + j7;
                    }
                } else {
                    bArr = bArr2;
                    cdxVar = cdxVar3;
                }
                i++;
                cdxVar3 = cdxVar;
                bArr2 = bArr;
            }
            j6 = (r6.limit - r6.pos) + j7;
            cdxVar3 = cdxVar3.dZd;
            j7 = j6;
            j3 = -1;
        }
        return j3;
    }

    @Override // def.cdh
    public long c(cdi cdiVar) {
        return b(cdiVar, 0L);
    }

    @Override // def.cdh
    public long b(cdi cdiVar, long j) {
        long j2 = 0;
        if (j < 0) {
            throw new IllegalArgumentException("fromIndex < 0");
        }
        cdx cdxVar = this.dYu;
        if (cdxVar == null) {
            return -1L;
        }
        if (this.size - j >= j) {
            while (true) {
                long j3 = (cdxVar.limit - cdxVar.pos) + j2;
                if (j3 >= j) {
                    break;
                }
                cdxVar = cdxVar.dZd;
                j2 = j3;
            }
        } else {
            j2 = this.size;
            while (j2 > j) {
                cdxVar = cdxVar.dZe;
                j2 -= cdxVar.limit - cdxVar.pos;
            }
        }
        if (cdiVar.size() == 2) {
            byte b = cdiVar.getByte(0);
            byte b2 = cdiVar.getByte(1);
            while (j2 < this.size) {
                byte[] bArr = cdxVar.data;
                int i = cdxVar.limit;
                for (int i2 = (int) ((cdxVar.pos + j) - j2); i2 < i; i2++) {
                    byte b3 = bArr[i2];
                    if (b3 == b || b3 == b2) {
                        return (i2 - cdxVar.pos) + j2;
                    }
                }
                j = (cdxVar.limit - cdxVar.pos) + j2;
                cdxVar = cdxVar.dZd;
                j2 = j;
            }
        } else {
            byte[] internalArray = cdiVar.internalArray();
            while (j2 < this.size) {
                byte[] bArr2 = cdxVar.data;
                int i3 = cdxVar.limit;
                for (int i4 = (int) ((cdxVar.pos + j) - j2); i4 < i3; i4++) {
                    byte b4 = bArr2[i4];
                    for (byte b5 : internalArray) {
                        if (b4 == b5) {
                            return (i4 - cdxVar.pos) + j2;
                        }
                    }
                }
                j = (cdxVar.limit - cdxVar.pos) + j2;
                cdxVar = cdxVar.dZd;
                j2 = j;
            }
        }
        return -1L;
    }

    @Override // def.cdh
    public boolean a(long j, cdi cdiVar) {
        return a(j, cdiVar, 0, cdiVar.size());
    }

    @Override // def.cdh
    public boolean a(long j, cdi cdiVar, int i, int i2) {
        if (j < 0 || i < 0 || i2 < 0 || this.size - j < i2 || cdiVar.size() - i < i2) {
            return false;
        }
        for (int i3 = 0; i3 < i2; i3++) {
            if (dC(i3 + j) != cdiVar.getByte(i + i3)) {
                return false;
            }
        }
        return true;
    }

    private boolean a(cdx cdxVar, int i, cdi cdiVar, int i2, int i3) {
        int i4 = cdxVar.limit;
        byte[] bArr = cdxVar.data;
        while (i2 < i3) {
            if (i == i4) {
                cdxVar = cdxVar.dZd;
                byte[] bArr2 = cdxVar.data;
                bArr = bArr2;
                i = cdxVar.pos;
                i4 = cdxVar.limit;
            }
            if (bArr[i] != cdiVar.getByte(i2)) {
                return false;
            }
            i++;
            i2++;
        }
        return true;
    }

    @Override // def.cea
    public cec timeout() {
        return cec.NONE;
    }

    List<Integer> aUm() {
        if (this.dYu == null) {
            return Collections.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(Integer.valueOf(this.dYu.limit - this.dYu.pos));
        cdx cdxVar = this.dYu;
        while (true) {
            cdxVar = cdxVar.dZd;
            if (cdxVar == this.dYu) {
                return arrayList;
            }
            arrayList.add(Integer.valueOf(cdxVar.limit - cdxVar.pos));
        }
    }

    public cdi md5() {
        return oV("MD5");
    }

    public cdi sha1() {
        return oV("SHA-1");
    }

    public cdi sha256() {
        return oV("SHA-256");
    }

    public cdi sha512() {
        return oV("SHA-512");
    }

    private cdi oV(String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance(str);
            if (this.dYu != null) {
                messageDigest.update(this.dYu.data, this.dYu.pos, this.dYu.limit - this.dYu.pos);
                cdx cdxVar = this.dYu;
                while (true) {
                    cdxVar = cdxVar.dZd;
                    if (cdxVar == this.dYu) {
                        break;
                    }
                    messageDigest.update(cdxVar.data, cdxVar.pos, cdxVar.limit - cdxVar.pos);
                }
            }
            return cdi.of(messageDigest.digest());
        } catch (NoSuchAlgorithmException unused) {
            throw new AssertionError();
        }
    }

    public cdi hmacSha1(cdi cdiVar) {
        return a("HmacSHA1", cdiVar);
    }

    public cdi hmacSha256(cdi cdiVar) {
        return a("HmacSHA256", cdiVar);
    }

    public cdi hmacSha512(cdi cdiVar) {
        return a("HmacSHA512", cdiVar);
    }

    private cdi a(String str, cdi cdiVar) {
        try {
            Mac mac = Mac.getInstance(str);
            mac.init(new SecretKeySpec(cdiVar.toByteArray(), str));
            if (this.dYu != null) {
                mac.update(this.dYu.data, this.dYu.pos, this.dYu.limit - this.dYu.pos);
                cdx cdxVar = this.dYu;
                while (true) {
                    cdxVar = cdxVar.dZd;
                    if (cdxVar == this.dYu) {
                        break;
                    }
                    mac.update(cdxVar.data, cdxVar.pos, cdxVar.limit - cdxVar.pos);
                }
            }
            return cdi.of(mac.doFinal());
        } catch (InvalidKeyException e) {
            throw new IllegalArgumentException(e);
        } catch (NoSuchAlgorithmException unused) {
            throw new AssertionError();
        }
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Buffer)) {
            return false;
        }
        cdf cdfVar = (cdf) obj;
        if (this.size != cdfVar.size) {
            return false;
        }
        long j = 0;
        if (this.size == 0) {
            return true;
        }
        cdx cdxVar = this.dYu;
        cdx cdxVar2 = cdfVar.dYu;
        int i = cdxVar.pos;
        int i2 = cdxVar2.pos;
        while (j < this.size) {
            long min = Math.min(cdxVar.limit - i, cdxVar2.limit - i2);
            int i3 = i2;
            int i4 = i;
            int i5 = 0;
            while (i5 < min) {
                int i6 = i4 + 1;
                int i7 = i3 + 1;
                if (cdxVar.data[i4] != cdxVar2.data[i3]) {
                    return false;
                }
                i5++;
                i4 = i6;
                i3 = i7;
            }
            if (i4 == cdxVar.limit) {
                cdxVar = cdxVar.dZd;
                i = cdxVar.pos;
            } else {
                i = i4;
            }
            if (i3 == cdxVar2.limit) {
                cdxVar2 = cdxVar2.dZd;
                i2 = cdxVar2.pos;
            } else {
                i2 = i3;
            }
            j += min;
        }
        return true;
    }

    public int hashCode() {
        cdx cdxVar = this.dYu;
        if (cdxVar == null) {
            return 0;
        }
        int i = 1;
        do {
            int i2 = cdxVar.limit;
            for (int i3 = cdxVar.pos; i3 < i2; i3++) {
                i = (i * 31) + cdxVar.data[i3];
            }
            cdxVar = cdxVar.dZd;
        } while (cdxVar != this.dYu);
        return i;
    }

    public String toString() {
        return aUo().toString();
    }

    /* renamed from: aUn, reason: merged with bridge method [inline-methods] */
    public cdf clone() {
        cdf cdfVar = new Buffer();
        if (this.size == 0) {
            return cdfVar;
        }
        cdfVar.dYu = this.dYu.aUF();
        cdx cdxVar = cdfVar.dYu;
        cdx cdxVar2 = cdfVar.dYu;
        cdx cdxVar3 = cdfVar.dYu;
        cdxVar2.dZe = cdxVar3;
        cdxVar.dZd = cdxVar3;
        cdx cdxVar4 = this.dYu;
        while (true) {
            cdxVar4 = cdxVar4.dZd;
            if (cdxVar4 != this.dYu) {
                cdfVar.dYu.dZe.a(cdxVar4.aUF());
            } else {
                cdfVar.size = this.size;
                return cdfVar;
            }
        }
    }

    public cdi aUo() {
        if (this.size > 2147483647L) {
            throw new IllegalArgumentException("size > Integer.MAX_VALUE: " + this.size);
        }
        return sx((int) this.size);
    }

    public cdi sx(int i) {
        if (i == 0) {
            return cdi.EMPTY;
        }
        return new SegmentedByteString(this, i);
    }

    public a aUp() {
        return a(new R());
    }

    public a a(a aVar) {
        if (aVar.buffer != null) {
            throw new IllegalStateException("already attached to a buffer");
        }
        aVar.buffer = this;
        aVar.dYw = false;
        return aVar;
    }

    public a aUq() {
        return b(new R());
    }

    public a b(a aVar) {
        if (aVar.buffer != null) {
            throw new IllegalStateException("already attached to a buffer");
        }
        aVar.buffer = this;
        aVar.dYw = true;
        return aVar;
    }

    /* compiled from: Buffer.java */
    /* loaded from: classes3.dex */
    public static final class R implements Closeable {
        public cdf buffer;
        public boolean dYw;
        private cdx dYx;
        public byte[] data;
        public long offset = -1;
        public int start = -1;
        public int end = -1;

        public int next() {
            if (this.offset != this.buffer.size) {
                return this.offset == -1 ? dR(0L) : dR(this.offset + (this.end - this.start));
            }
            throw new IllegalStateException();
        }

        public int dR(long j) {
            if (j < -1 || j > this.buffer.size) {
                throw new ArrayIndexOutOfBoundsException(String.format("offset=%s > size=%s", Long.valueOf(j), Long.valueOf(this.buffer.size)));
            }
            if (j == -1 || j == this.buffer.size) {
                this.dYx = null;
                this.offset = j;
                this.data = null;
                this.start = -1;
                this.end = -1;
                return -1;
            }
            long j2 = 0;
            long j3 = this.buffer.size;
            cdx cdxVar = this.buffer.dYu;
            cdx cdxVar2 = this.buffer.dYu;
            if (this.dYx != null) {
                long j4 = this.offset - (this.start - this.dYx.pos);
                if (j4 > j) {
                    cdxVar2 = this.dYx;
                    j3 = j4;
                } else {
                    cdxVar = this.dYx;
                    j2 = j4;
                }
            }
            if (j3 - j > j - j2) {
                while (j >= (cdxVar.limit - cdxVar.pos) + j2) {
                    j2 += cdxVar.limit - cdxVar.pos;
                    cdxVar = cdxVar.dZd;
                }
            } else {
                j2 = j3;
                cdxVar = cdxVar2;
                while (j2 > j) {
                    cdxVar = cdxVar.dZe;
                    j2 -= cdxVar.limit - cdxVar.pos;
                }
            }
            if (this.dYw && cdxVar.dZb) {
                cdx aUG = cdxVar.aUG();
                if (this.buffer.dYu == cdxVar) {
                    this.buffer.dYu = aUG;
                }
                cdxVar = cdxVar.a(aUG);
                cdxVar.dZe.aUH();
            }
            this.dYx = cdxVar;
            this.offset = j;
            this.data = cdxVar.data;
            this.start = cdxVar.pos + ((int) (j - j2));
            this.end = cdxVar.limit;
            return this.end - this.start;
        }

        public long dS(long j) {
            if (this.buffer == null) {
                throw new IllegalStateException("not attached to a buffer");
            }
            if (!this.dYw) {
                throw new IllegalStateException("resizeBuffer() only permitted for read/write buffers");
            }
            long j2 = this.buffer.size;
            if (j <= j2) {
                if (j < 0) {
                    throw new IllegalArgumentException("newSize < 0: " + j);
                }
                long j3 = j2 - j;
                while (true) {
                    if (j3 <= 0) {
                        break;
                    }
                    cdx cdxVar = this.buffer.dYu.dZe;
                    long j4 = cdxVar.limit - cdxVar.pos;
                    if (j4 <= j3) {
                        this.buffer.dYu = cdxVar.aUH();
                        cdy.b(cdxVar);
                        j3 -= j4;
                    } else {
                        cdxVar.limit = (int) (cdxVar.limit - j3);
                        break;
                    }
                }
                this.dYx = null;
                this.offset = j;
                this.data = null;
                this.start = -1;
                this.end = -1;
            } else if (j > j2) {
                long j5 = j - j2;
                boolean z = true;
                while (j5 > 0) {
                    cdx sw = this.buffer.sw(1);
                    int min = (int) Math.min(j5, 8192 - sw.limit);
                    sw.limit += min;
                    j5 -= min;
                    if (z) {
                        this.dYx = sw;
                        this.offset = j2;
                        this.data = sw.data;
                        this.start = sw.limit - min;
                        this.end = sw.limit;
                        z = false;
                    }
                }
            }
            this.buffer.size = j;
            return j2;
        }

        public long sE(int i) {
            if (i <= 0) {
                throw new IllegalArgumentException("minByteCount <= 0: " + i);
            }
            if (i > 8192) {
                throw new IllegalArgumentException("minByteCount > Segment.SIZE: " + i);
            }
            if (this.buffer == null) {
                throw new IllegalStateException("not attached to a buffer");
            }
            if (!this.dYw) {
                throw new IllegalStateException("expandBuffer() only permitted for read/write buffers");
            }
            long j = this.buffer.size;
            cdx sw = this.buffer.sw(i);
            int i2 = 8192 - sw.limit;
            sw.limit = 8192;
            long j2 = i2;
            this.buffer.size = j + j2;
            this.dYx = sw;
            this.offset = j;
            this.data = sw.data;
            this.start = 8192 - i2;
            this.end = 8192;
            return j2;
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            if (this.buffer == null) {
                throw new IllegalStateException("not attached to a buffer");
            }
            this.buffer = null;
            this.dYx = null;
            this.offset = -1L;
            this.data = null;
            this.start = -1;
            this.end = -1;
        }
    }
}
