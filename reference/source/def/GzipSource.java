/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdo
 * 原始类名 : GzipSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.EOFException;
import java.io.IOException;
import java.util.zip.CRC32;
import java.util.zip.Inflater;

/* compiled from: GzipSource.java */
/* loaded from: classes3.dex */
public final class GzipSource implements Source {
    private static final byte dYB = 1;
    private static final byte dYC = 2;
    private static final byte dYD = 3;
    private static final byte dYE = 4;
    private static final byte dYF = 0;
    private static final byte dYG = 1;
    private static final byte dYH = 2;
    private static final byte dYI = 3;
    private final Inflater dYJ;
    private final cdr dYK;
    private final cdh source;
    private int section = 0;
    private final CRC32 crc = new CRC32();

    public cdo(ceb cebVar) {
        if (cebVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        this.dYJ = new Inflater(true);
        this.source = cds.e(cebVar);
        this.dYK = new InflaterSource(this.source, this.dYJ);
    }

    @Override // def.ceb
    public long read(cdf cdfVar, long j) throws IOException {
        if (j < 0) {
            throw new IllegalArgumentException("byteCount < 0: " + j);
        }
        if (j == 0) {
            return 0L;
        }
        if (this.section == 0) {
            aUx();
            this.section = 1;
        }
        if (this.section == 1) {
            long j2 = cdfVar.size;
            long read = this.dYK.read(cdfVar, j);
            if (read != -1) {
                b(cdfVar, j2, read);
                return read;
            }
            this.section = 2;
        }
        if (this.section == 2) {
            aUy();
            this.section = 3;
            if (!this.source.aUa()) {
                throw new IOException("gzip finished without exhausting source");
            }
        }
        return -1L;
    }

    private void aUx() throws IOException {
        this.source.dA(10L);
        byte dC = this.source.aTW().dC(3L);
        boolean z = ((dC >> 1) & 1) == 1;
        if (z) {
            b(this.source.aTW(), 0L, 10L);
        }
        A("ID1ID2", 8075, this.source.readShort());
        this.source.dI(8L);
        if (((dC >> 2) & 1) == 1) {
            this.source.dA(2L);
            if (z) {
                b(this.source.aTW(), 0L, 2L);
            }
            long aUd = this.source.aTW().aUd();
            this.source.dA(aUd);
            if (z) {
                b(this.source.aTW(), 0L, aUd);
            }
            this.source.dI(aUd);
        }
        if (((dC >> 3) & 1) == 1) {
            long v = this.source.v((byte) 0);
            if (v == -1) {
                throw new EOFException();
            }
            if (z) {
                b(this.source.aTW(), 0L, v + 1);
            }
            this.source.dI(v + 1);
        }
        if (((dC >> 4) & 1) == 1) {
            long v2 = this.source.v((byte) 0);
            if (v2 == -1) {
                throw new EOFException();
            }
            if (z) {
                b(this.source.aTW(), 0L, v2 + 1);
            }
            this.source.dI(v2 + 1);
        }
        if (z) {
            A("FHCRC", this.source.aUd(), (short) this.crc.getValue());
            this.crc.reset();
        }
    }

    private void aUy() throws IOException {
        A("CRC", this.source.aUe(), (int) this.crc.getValue());
        A("ISIZE", this.source.aUe(), (int) this.dYJ.getBytesWritten());
    }

    @Override // def.ceb
    public cec timeout() {
        return this.source.timeout();
    }

    @Override // def.ceb, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.dYK.close();
    }

    private void b(cdf cdfVar, long j, long j2) {
        cdx cdxVar = cdfVar.dYu;
        while (j >= cdxVar.limit - cdxVar.pos) {
            j -= cdxVar.limit - cdxVar.pos;
            cdxVar = cdxVar.dZd;
        }
        while (j2 > 0) {
            int min = (int) Math.min(cdxVar.limit - r6, j2);
            this.crc.update(cdxVar.data, (int) (cdxVar.pos + j), min);
            j2 -= min;
            cdxVar = cdxVar.dZd;
            j = 0;
        }
    }

    private void A(String str, int i, int i2) throws IOException {
        if (i2 != i) {
            throw new IOException(String.format("%s: actual 0x%08x != expected 0x%08x", str, Integer.valueOf(i2), Integer.valueOf(i)));
        }
    }
}
