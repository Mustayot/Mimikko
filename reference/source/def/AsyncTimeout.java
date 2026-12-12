/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdd
 * 原始类名 : AsyncTimeout
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/cdd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.media.session.PlaybackStateCompat;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.util.concurrent.TimeUnit;
import javax.annotation.Nullable;

/* compiled from: AsyncTimeout.java */
/* loaded from: classes.dex */
public class AsyncTimeout extends Timeout {
    private static final long IDLE_TIMEOUT_MILLIS = TimeUnit.SECONDS.toMillis(60);
    private static final long IDLE_TIMEOUT_NANOS = TimeUnit.MILLISECONDS.toNanos(IDLE_TIMEOUT_MILLIS);
    private static final int TIMEOUT_WRITE_SIZE = 65536;

    @Nullable
    static cdd head;
    private boolean inQueue;

    @Nullable
    private cdd next;
    private long timeoutAt;

    protected void timedOut() {
    }

    public final void enter() {
        if (this.inQueue) {
            throw new IllegalStateException("Unbalanced enter/exit");
        }
        long timeoutNanos = timeoutNanos();
        boolean hasDeadline = hasDeadline();
        if (timeoutNanos != 0 || hasDeadline) {
            this.inQueue = true;
            scheduleTimeout(this, timeoutNanos, hasDeadline);
        }
    }

    private static synchronized void scheduleTimeout(cdd cddVar, long j, boolean z) {
        synchronized (cdd.class) {
            if (head == null) {
                head = new AsyncTimeout();
                new R().start();
            }
            long nanoTime = System.nanoTime();
            if (j != 0 && z) {
                cddVar.timeoutAt = Math.min(j, cddVar.deadlineNanoTime() - nanoTime) + nanoTime;
            } else if (j != 0) {
                cddVar.timeoutAt = j + nanoTime;
            } else if (z) {
                cddVar.timeoutAt = cddVar.deadlineNanoTime();
            } else {
                throw new AssertionError();
            }
            long remainingNanos = cddVar.remainingNanos(nanoTime);
            cdd cddVar2 = head;
            while (cddVar2.next != null && remainingNanos >= cddVar2.next.remainingNanos(nanoTime)) {
                cddVar2 = cddVar2.next;
            }
            cddVar.next = cddVar2.next;
            cddVar2.next = cddVar;
            if (cddVar2 == head) {
                cdd.class.notify();
            }
        }
    }

    public final boolean exit() {
        if (!this.inQueue) {
            return false;
        }
        this.inQueue = false;
        return cancelScheduledTimeout(this);
    }

    private static synchronized boolean cancelScheduledTimeout(cdd cddVar) {
        synchronized (cdd.class) {
            for (cdd cddVar2 = head; cddVar2 != null; cddVar2 = cddVar2.next) {
                if (cddVar2.next == cddVar) {
                    cddVar2.next = cddVar.next;
                    cddVar.next = null;
                    return false;
                }
            }
            return true;
        }
    }

    private long remainingNanos(long j) {
        return this.timeoutAt - j;
    }

    public final cea sink(final cea ceaVar) {
        return new Sink() { // from class: def.cdd.1
            @Override // def.cea
            public void write(cdf cdfVar, long j) throws IOException {
                cee.checkOffsetAndCount(cdfVar.size, 0L, j);
                while (true) {
                    long j2 = 0;
                    if (j <= 0) {
                        return;
                    }
                    cdx cdxVar = cdfVar.dYu;
                    while (true) {
                        if (j2 >= PlaybackStateCompat.ACTION_PREPARE_FROM_SEARCH) {
                            break;
                        }
                        j2 += cdxVar.limit - cdxVar.pos;
                        if (j2 >= j) {
                            j2 = j;
                            break;
                        }
                        cdxVar = cdxVar.dZd;
                    }
                    cdd.this.enter();
                    try {
                        try {
                            ceaVar.write(cdfVar, j2);
                            j -= j2;
                            cdd.this.exit(true);
                        } catch (IOException e) {
                            throw cdd.this.exit(e);
                        }
                    } catch (Throwable th) {
                        cdd.this.exit(false);
                        throw th;
                    }
                }
            }

            @Override // def.cea, java.io.Flushable
            public void flush() throws IOException {
                cdd.this.enter();
                try {
                    try {
                        ceaVar.flush();
                        cdd.this.exit(true);
                    } catch (IOException e) {
                        throw cdd.this.exit(e);
                    }
                } catch (Throwable th) {
                    cdd.this.exit(false);
                    throw th;
                }
            }

            @Override // def.cea, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                cdd.this.enter();
                try {
                    try {
                        ceaVar.close();
                        cdd.this.exit(true);
                    } catch (IOException e) {
                        throw cdd.this.exit(e);
                    }
                } catch (Throwable th) {
                    cdd.this.exit(false);
                    throw th;
                }
            }

            @Override // def.cea
            public cec timeout() {
                return cdd.this;
            }

            public String toString() {
                return "AsyncTimeout.sink(" + ceaVar + ")";
            }
        };
    }

    public final ceb source(final ceb cebVar) {
        return new Source() { // from class: def.cdd.2
            @Override // def.ceb
            public long read(cdf cdfVar, long j) throws IOException {
                cdd.this.enter();
                try {
                    try {
                        long read = cebVar.read(cdfVar, j);
                        cdd.this.exit(true);
                        return read;
                    } catch (IOException e) {
                        throw cdd.this.exit(e);
                    }
                } catch (Throwable th) {
                    cdd.this.exit(false);
                    throw th;
                }
            }

            @Override // def.ceb, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                try {
                    try {
                        cebVar.close();
                        cdd.this.exit(true);
                    } catch (IOException e) {
                        throw cdd.this.exit(e);
                    }
                } catch (Throwable th) {
                    cdd.this.exit(false);
                    throw th;
                }
            }

            @Override // def.ceb
            public cec timeout() {
                return cdd.this;
            }

            public String toString() {
                return "AsyncTimeout.source(" + cebVar + ")";
            }
        };
    }

    final void exit(boolean z) throws IOException {
        if (exit() && z) {
            throw newTimeoutException(null);
        }
    }

    final IOException exit(IOException iOException) throws IOException {
        return !exit() ? iOException : newTimeoutException(iOException);
    }

    protected IOException newTimeoutException(@Nullable IOException iOException) {
        InterruptedIOException interruptedIOException = new InterruptedIOException(com.alipay.sdk.data.a.i);
        if (iOException != null) {
            interruptedIOException.initCause(iOException);
        }
        return interruptedIOException;
    }

    /* compiled from: AsyncTimeout.java */
    /* loaded from: classes3.dex */
    private static final class R extends Thread {
        a() {
            super("Okio Watchdog");
            setDaemon(true);
        }

        /* JADX WARN: Code restructure failed: missing block: B:19:0x0015, code lost:
        
            r1.timedOut();
         */
        @Override // java.lang.Thread, java.lang.Runnable
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void run() {
            while (true) {
                synchronized (cdd.class) {
                    cdd awaitTimeout = cdd.awaitTimeout();
                    if (awaitTimeout != null) {
                        if (awaitTimeout == cdd.head) {
                            cdd.head = null;
                            return;
                        }
                    }
                }
            }
        }
    }

    @Nullable
    static cdd awaitTimeout() throws InterruptedException {
        cdd cddVar = head.next;
        if (cddVar == null) {
            long nanoTime = System.nanoTime();
            cdd.class.wait(IDLE_TIMEOUT_MILLIS);
            if (head.next != null || System.nanoTime() - nanoTime < IDLE_TIMEOUT_NANOS) {
                return null;
            }
            return head;
        }
        long remainingNanos = cddVar.remainingNanos(System.nanoTime());
        if (remainingNanos > 0) {
            long j = remainingNanos / 1000000;
            cdd.class.wait(j, (int) (remainingNanos - (1000000 * j)));
            return null;
        }
        head.next = cddVar.next;
        cddVar.next = null;
        return cddVar;
    }
}
