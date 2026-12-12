/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdj
 * 原始类名 : DeflaterSink
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.util.zip.Deflater;
import org.codehaus.mojo.animal_sniffer.IgnoreJRERequirement;

/* compiled from: DeflaterSink.java */
/* loaded from: classes3.dex */
public final class DeflaterSink implements Sink {
    private boolean closed;
    private final Deflater dYy;
    private final cdg sink;

    public cdj(cea ceaVar, Deflater deflater) {
        this(cds.f(ceaVar), deflater);
    }

    cdj(cdg cdgVar, Deflater deflater) {
        if (cdgVar == null) {
            throw new IllegalArgumentException("source == null");
        }
        if (deflater == null) {
            throw new IllegalArgumentException("inflater == null");
        }
        this.sink = cdgVar;
        this.dYy = deflater;
    }

    @Override // def.cea
    public void write(cdf cdfVar, long j) throws IOException {
        cee.checkOffsetAndCount(cdfVar.size, 0L, j);
        while (j > 0) {
            cdx cdxVar = cdfVar.dYu;
            int min = (int) Math.min(j, cdxVar.limit - cdxVar.pos);
            this.dYy.setInput(cdxVar.data, cdxVar.pos, min);
            gJ(false);
            long j2 = min;
            cdfVar.size -= j2;
            cdxVar.pos += min;
            if (cdxVar.pos == cdxVar.limit) {
                cdfVar.dYu = cdxVar.aUH();
                cdy.b(cdxVar);
            }
            j -= j2;
        }
    }

    @IgnoreJRERequirement
    private void gJ(boolean z) throws IOException {
        cdx sw;
        int deflate;
        cdf aTW = this.sink.aTW();
        while (true) {
            sw = aTW.sw(1);
            if (z) {
                deflate = this.dYy.deflate(sw.data, sw.limit, 8192 - sw.limit, 2);
            } else {
                deflate = this.dYy.deflate(sw.data, sw.limit, 8192 - sw.limit);
            }
            if (deflate > 0) {
                sw.limit += deflate;
                aTW.size += deflate;
                this.sink.aUr();
            } else if (this.dYy.needsInput()) {
                break;
            }
        }
        if (sw.pos == sw.limit) {
            aTW.dYu = sw.aUH();
            cdy.b(sw);
        }
    }

    @Override // def.cea, java.io.Flushable
    public void flush() throws IOException {
        gJ(true);
        this.sink.flush();
    }

    void aUs() throws IOException {
        this.dYy.finish();
        gJ(false);
    }

    @Override // def.cea, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.closed) {
            return;
        }
        Throwable th = null;
        try {
            aUs();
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

    @Override // def.cea
    public cec timeout() {
        return this.sink.timeout();
    }

    public String toString() {
        return "DeflaterSink(" + this.sink + ")";
    }
}
