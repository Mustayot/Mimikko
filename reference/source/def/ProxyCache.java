/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xq
 * 原始类名 : ProxyCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.Thread;
import java.util.concurrent.atomic.AtomicInteger;

/* compiled from: ProxyCache.java */
/* loaded from: classes.dex */
class ProxyCache {
    private static final int aQD = 1;
    private static final ckk aQc = ckl.pG("ProxyCache");
    private final xu aQE;
    private final xe aQF;
    private volatile Thread aQJ;
    private volatile boolean aQK;
    private final Object aQG = new Object();
    private final Object aQH = new Object();
    private volatile int aQL = -1;
    private final AtomicInteger aQI = new AtomicInteger();

    protected void ey(int i) {
    }

    public xq(xu xuVar, xe xeVar) {
        this.aQE = (xu) xp.checkNotNull(xuVar);
        this.aQF = (xe) xp.checkNotNull(xeVar);
    }

    public int a(byte[] bArr, long j, int i) throws ProxyCacheException {
        xs.b(bArr, j, i);
        while (!this.aQF.isCompleted() && this.aQF.Gg() < i + j && !this.aQK) {
            Gw();
            Gx();
            Gv();
        }
        int a2 = this.aQF.a(bArr, j, i);
        if (this.aQF.isCompleted() && this.aQL != 100) {
            this.aQL = 100;
            ey(100);
        }
        return a2;
    }

    private void Gv() throws ProxyCacheException {
        int i = this.aQI.get();
        if (i < 1) {
            return;
        }
        this.aQI.set(0);
        throw new ProxyCacheException("Error reading source " + i + " times");
    }

    public void shutdown() {
        synchronized (this.aQH) {
            aQc.debug("Shutdown proxy for " + this.aQE);
            try {
                this.aQK = true;
                if (this.aQJ != null) {
                    this.aQJ.interrupt();
                }
                this.aQF.close();
            } catch (xr e) {
                onError(e);
            }
        }
    }

    private synchronized void Gw() throws ProxyCacheException {
        boolean z = (this.aQJ == null || this.aQJ.getState() == Thread.State.TERMINATED) ? false : true;
        if (!this.aQK && !this.aQF.isCompleted() && !z) {
            this.aQJ = new Thread(new R(), "Source reader for " + this.aQE);
            this.aQJ.start();
        }
    }

    private void Gx() throws ProxyCacheException {
        synchronized (this.aQG) {
            try {
                try {
                    this.aQG.wait(1000L);
                } catch (InterruptedException e) {
                    throw new ProxyCacheException("Waiting source data is interrupted!", e);
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }

    private void m(long j, long j2) {
        n(j, j2);
        synchronized (this.aQG) {
            this.aQG.notifyAll();
        }
    }

    protected void n(long j, long j2) {
        int i = (j2 > 0L ? 1 : (j2 == 0L ? 0 : -1)) == 0 ? 100 : (int) ((j / j2) * 100.0f);
        boolean z = i != this.aQL;
        if ((j2 >= 0) && z) {
            ey(i);
        }
        this.aQL = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Gy() {
        long j;
        Throwable th;
        long j2;
        long j3;
        Throwable th2;
        long j4;
        long j5 = 0;
        try {
            j2 = this.aQF.Gg();
            try {
                this.aQE.aP(j2);
                j4 = this.aQE.length();
            } catch (Throwable th3) {
                j3 = -1;
                th2 = th3;
            }
            try {
                byte[] bArr = new byte[8192];
                while (true) {
                    int read = this.aQE.read(bArr);
                    if (read == -1) {
                        tryComplete();
                        Gz();
                        GA();
                        m(j2, j4);
                        return;
                    }
                    synchronized (this.aQH) {
                        if (isStopped()) {
                            GA();
                            m(j2, j4);
                            return;
                        }
                        this.aQF.h(bArr, read);
                    }
                    j2 += read;
                    m(j2, j4);
                }
            } catch (Throwable th4) {
                th = th4;
                GA();
                m(j2, j4);
                throw th;
            }
        } catch (Throwable th5) {
            j = -1;
            th = th5;
            j2 = 0;
        }
    }

    private void Gz() {
        this.aQL = 100;
        ey(this.aQL);
    }

    private void tryComplete() throws ProxyCacheException {
        synchronized (this.aQH) {
            if (!isStopped() && this.aQF.Gg() == this.aQE.length()) {
                this.aQF.complete();
            }
        }
    }

    private boolean isStopped() {
        return Thread.currentThread().isInterrupted() || this.aQK;
    }

    private void GA() {
        try {
            this.aQE.close();
        } catch (xr e) {
            onError(new ProxyCacheException("Error closing source " + this.aQE, e));
        }
    }

    protected final void onError(Throwable th) {
        if (th instanceof InterruptedProxyCacheException) {
            aQc.debug("ProxyCache is interrupted");
        } else {
            aQc.error("ProxyCache error", th);
        }
    }

    /* compiled from: ProxyCache.java */
    private class R implements Runnable {
        private a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            xq.this.Gy();
        }
    }
}
