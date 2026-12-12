/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdr
 * 原始类名 : InflaterSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.EOFException;
import java.io.IOException;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;

/* compiled from: InflaterSource.java */
/* loaded from: classes3.dex */
public final class InflaterSource implements Source {
    private boolean closed;
    private final Inflater dYJ;
    private int dYM;
    private final cdh source;

    public cdr(ceb cebVar, Inflater inflater) {
        this(cds.e(cebVar), inflater);
    }

    cdr(cdh cdhVar, Inflater inflater) {
        if (cdhVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        if (inflater == null) {
            throw new IllegalArgumentException("inflater == null");
        }
        this.source = cdhVar;
        this.dYJ = inflater;
    }

    @Override // def.ceb
    public long read(cdf cdfVar, long j) throws IOException {
        boolean aUA;
        if (j < 0) {
            throw new IllegalArgumentException("byteCount < 0: " + j);
        }
        if (this.closed) {
            throw new IllegalStateException("closed");
        }
        if (j == 0) {
            return 0L;
        }
        do {
            aUA = aUA();
            try {
                cdx sw = cdfVar.sw(1);
                int inflate = this.dYJ.inflate(sw.data, sw.limit, (int) Math.min(j, 8192 - sw.limit));
                if (inflate > 0) {
                    sw.limit += inflate;
                    long j2 = inflate;
                    cdfVar.size += j2;
                    return j2;
                }
                if (!this.dYJ.finished() && !this.dYJ.needsDictionary()) {
                }
                aUB();
                if (sw.pos != sw.limit) {
                    return -1L;
                }
                cdfVar.dYu = sw.aUH();
                cdy.b(sw);
                return -1L;
            } catch (DataFormatException e) {
                throw new IOException(e);
            }
        } while (!aUA);
        throw new EOFException("source exhausted prematurely");
    }

    public boolean aUA() throws IOException {
        if (!this.dYJ.needsInput()) {
            return false;
        }
        aUB();
        if (this.dYJ.getRemaining() != 0) {
            throw new IllegalStateException("?");
        }
        if (this.source.aUa()) {
            return true;
        }
        cdx cdxVar = this.source.aTW().dYu;
        this.dYM = cdxVar.limit - cdxVar.pos;
        this.dYJ.setInput(cdxVar.data, cdxVar.pos, this.dYM);
        return false;
    }

    private void aUB() throws IOException {
        if (this.dYM == 0) {
            return;
        }
        int remaining = this.dYM - this.dYJ.getRemaining();
        this.dYM -= remaining;
        this.source.dI(remaining);
    }

    @Override // def.ceb
    public cec timeout() {
        return this.source.timeout();
    }

    @Override // def.ceb, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.closed) {
            return;
        }
        this.dYJ.end();
        this.closed = true;
        this.source.close();
    }
}
