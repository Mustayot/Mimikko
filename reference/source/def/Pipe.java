/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdu
 * 原始类名 : Pipe
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;

/* compiled from: Pipe.java */
/* loaded from: classes3.dex */
public final class Pipe {
    final long dYS;
    boolean dYT;
    boolean dYU;
    final cdf buffer = new Buffer();
    private final cea dYV = new R();
    private final ceb dYW = new ArchTaskExecutor();

    public cdu(long j) {
        if (j < 1) {
            throw new IllegalArgumentException("maxBufferSize < 1: " + j);
        }
        this.dYS = j;
    }

    public ceb aUD() {
        return this.dYW;
    }

    public cea aUE() {
        return this.dYV;
    }

    /* compiled from: Pipe.java */
    final class R implements Sink {
        final cec timeout = new Timeout();

        a() {
        }

        @Override // def.cea
        public void write(cdf cdfVar, long j) throws IOException {
            synchronized (cdu.this.buffer) {
                if (cdu.this.dYT) {
                    throw new IllegalStateException("closed");
                }
                while (j > 0) {
                    if (cdu.this.dYU) {
                        throw new IOException("source is closed");
                    }
                    long size = cdu.this.dYS - cdu.this.buffer.size();
                    if (size == 0) {
                        this.timeout.waitUntilNotified(cdu.this.buffer);
                    } else {
                        long min = Math.min(size, j);
                        cdu.this.buffer.write(cdfVar, min);
                        j -= min;
                        cdu.this.buffer.notifyAll();
                    }
                }
            }
        }

        @Override // def.cea, java.io.Flushable
        public void flush() throws IOException {
            synchronized (cdu.this.buffer) {
                if (cdu.this.dYT) {
                    throw new IllegalStateException("closed");
                }
                if (cdu.this.dYU && cdu.this.buffer.size() > 0) {
                    throw new IOException("source is closed");
                }
            }
        }

        @Override // def.cea, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            synchronized (cdu.this.buffer) {
                if (cdu.this.dYT) {
                    return;
                }
                if (cdu.this.dYU && cdu.this.buffer.size() > 0) {
                    throw new IOException("source is closed");
                }
                cdu.this.dYT = true;
                cdu.this.buffer.notifyAll();
            }
        }

        @Override // def.cea
        public cec timeout() {
            return this.timeout;
        }
    }

    /* compiled from: Pipe.java */
    final class ArchTaskExecutor implements Source {
        final cec timeout = new Timeout();

        b() {
        }

        @Override // def.ceb
        public long read(cdf cdfVar, long j) throws IOException {
            synchronized (cdu.this.buffer) {
                if (cdu.this.dYU) {
                    throw new IllegalStateException("closed");
                }
                while (cdu.this.buffer.size() == 0) {
                    if (cdu.this.dYT) {
                        return -1L;
                    }
                    this.timeout.waitUntilNotified(cdu.this.buffer);
                }
                long read = cdu.this.buffer.read(cdfVar, j);
                cdu.this.buffer.notifyAll();
                return read;
            }
        }

        @Override // def.ceb, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            synchronized (cdu.this.buffer) {
                cdu.this.dYU = true;
                cdu.this.buffer.notifyAll();
            }
        }

        @Override // def.ceb
        public cec timeout() {
            return this.timeout;
        }
    }
}
