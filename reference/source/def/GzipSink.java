/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdn
 * 原始类名 : GzipSink
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.util.zip.CRC32;
import java.util.zip.Deflater;

/* compiled from: GzipSink.java */
/* loaded from: classes3.dex */
public final class GzipSink implements Sink {
    private boolean closed;
    private final CRC32 crc = new CRC32();
    private final cdj dYA;
    private final Deflater dYy;
    private final cdg sink;

    public cdn(cea ceaVar) {
        if (ceaVar == null) {
            throw new IllegalArgumentException("sink == null");
        }
        this.dYy = new Deflater(-1, true);
        this.sink = cds.f(ceaVar);
        this.dYA = new DeflaterSink(this.sink, this.dYy);
        aUv();
    }

    @Override // def.cea
    public void write(cdf cdfVar, long j) throws IOException {
        if (j < 0) {
            throw new IllegalArgumentException("byteCount < 0: " + j);
        }
        if (j == 0) {
            return;
        }
        b(cdfVar, j);
        this.dYA.write(cdfVar, j);
    }

    @Override // def.cea, java.io.Flushable
    public void flush() throws IOException {
        this.dYA.flush();
    }

    @Override // def.cea
    public cec timeout() {
        return this.sink.timeout();
    }

    @Override // def.cea, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.closed) {
            return;
        }
        Throwable th = null;
        try {
            this.dYA.aUs();
            aUw();
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            this.dYy.end();
        } catch (Throwable th3) {
            if (th == null) {
                th = th3;
            }
        }
        try {
            this.sink.close();
        } catch (Throwable th4) {
            if (th == null) {
                th = th4;
            }
        }
        this.closed = true;
        if (th != null) {
            cee.Q(th);
        }
    }

    public Deflater aUu() {
        return this.dYy;
    }

    private void aUv() {
        cdf aTW = this.sink.aTW();
        aTW.sB(8075);
        aTW.sC(8);
        aTW.sC(0);
        aTW.sz(0);
        aTW.sC(0);
        aTW.sC(0);
    }

    private void aUw() throws IOException {
        this.sink.sy((int) this.crc.getValue());
        this.sink.sy((int) this.dYy.getBytesRead());
    }

    private void b(cdf cdfVar, long j) {
        cdx cdxVar = cdfVar.dYu;
        while (j > 0) {
            int min = (int) Math.min(j, cdxVar.limit - cdxVar.pos);
            this.crc.update(cdxVar.data, cdxVar.pos, min);
            j -= min;
            cdxVar = cdxVar.dZd;
        }
    }
}
