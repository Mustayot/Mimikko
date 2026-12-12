/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xj
 * 原始类名 : HttpProxyCacheServer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.net.Uri;
import java.io.File;
import java.io.IOException;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.SocketException;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* compiled from: HttpProxyCacheServer.java */
/* loaded from: classes.dex */
public class HttpProxyCacheServer {
    private static final ckk aQc = ckl.pG("HttpProxyCacheServer");
    private static final String aQd = "127.0.0.1";
    private final Object aQe;
    private final ExecutorService aQf;
    private final Map<String, xk> aQg;
    private final ServerSocket aQh;
    private final Thread aQi;
    private final xg aQj;
    private final xo aQk;
    private final int port;

    public xj(Context context) {
        this(new R(context).Gl());
    }

    private xj(xg xgVar) {
        this.aQe = new Object();
        this.aQf = Executors.newFixedThreadPool(8);
        this.aQg = new ConcurrentHashMap();
        this.aQj = (xg) xp.checkNotNull(xgVar);
        try {
            this.aQh = new ServerSocket(0, 8, InetAddress.getByName(aQd));
            this.port = this.aQh.getLocalPort();
            xm.l(aQd, this.port);
            CountDownLatch countDownLatch = new CountDownLatch(1);
            this.aQi = new Thread(new DefaultTaskExecutor(countDownLatch));
            this.aQi.start();
            countDownLatch.await();
            this.aQk = new Pinger(aQd, this.port);
            aQc.info("Proxy cache server started. Is it alive? " + isAlive());
        } catch (IOException | InterruptedException e) {
            this.aQf.shutdown();
            throw new IllegalStateException("Error starting local proxy server", e);
        }
    }

    public String bL(String str) {
        return d(str, true);
    }

    public String d(String str, boolean z) {
        if (!z || !bM(str)) {
            return isAlive() ? bN(str) : str;
        }
        File bO = bO(str);
        s(bO);
        return Uri.fromFile(bO).toString();
    }

    public void a(xf xfVar, String str) {
        xp.d(xfVar, str);
        synchronized (this.aQe) {
            try {
                bP(str).a(xfVar);
            } catch (xr e) {
                aQc.warn("Error registering cache listener", (Throwable) e);
            }
        }
    }

    public void b(xf xfVar, String str) {
        xp.d(xfVar, str);
        synchronized (this.aQe) {
            try {
                bP(str).b(xfVar);
            } catch (xr e) {
                aQc.warn("Error registering cache listener", (Throwable) e);
            }
        }
    }

    public void b(xf xfVar) {
        xp.checkNotNull(xfVar);
        synchronized (this.aQe) {
            Iterator<xk> it = this.aQg.values().iterator();
            while (it.hasNext()) {
                it.next().b(xfVar);
            }
        }
    }

    public boolean bM(String str) {
        xp.checkNotNull(str, "Url can't be null!");
        return bO(str).exists();
    }

    public void shutdown() {
        aQc.info("Shutdown proxy server");
        Gh();
        this.aQj.aPR.release();
        this.aQi.interrupt();
        try {
            if (this.aQh.isClosed()) {
                return;
            }
            this.aQh.close();
        } catch (IOException e) {
            onError(new ProxyCacheException("Error shutting down proxy server", e));
        }
    }

    private boolean isAlive() {
        return this.aQk.az(3, 70);
    }

    private String bN(String str) {
        return String.format(Locale.US, "http://%s:%d/%s", aQd, Integer.valueOf(this.port), xs.encode(str));
    }

    private File bO(String str) {
        return new File(this.aQj.aPO, this.aQj.aPP.bT(str));
    }

    private void s(File file) {
        try {
            this.aQj.aPQ.u(file);
        } catch (IOException e) {
            aQc.error("Error touching file " + file, (Throwable) e);
        }
    }

    private void Gh() {
        synchronized (this.aQe) {
            Iterator<xk> it = this.aQg.values().iterator();
            while (it.hasNext()) {
                it.next().shutdown();
            }
            this.aQg.clear();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Gi() {
        while (!Thread.currentThread().isInterrupted()) {
            try {
                Socket accept = this.aQh.accept();
                aQc.debug("Accept new socket " + accept);
                this.aQf.submit(new ArchTaskExecutor(accept));
            } catch (IOException e) {
                onError(new ProxyCacheException("Error during waiting connection", e));
                return;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Socket socket) {
        ckk ckkVar;
        StringBuilder sb;
        try {
            try {
                xh o = xh.o(socket.getInputStream());
                aQc.debug("Request to cache proxy:" + o);
                String decode = xs.decode(o.aPV);
                if (this.aQk.bQ(decode)) {
                    this.aQk.f(socket);
                } else {
                    bP(decode).a(o, socket);
                }
                b(socket);
                ckkVar = aQc;
                sb = new StringBuilder();
            } catch (xr | IOException e) {
                onError(new ProxyCacheException("Error processing request", e));
                b(socket);
                ckkVar = aQc;
                sb = new StringBuilder();
            } catch (SocketException unused) {
                aQc.debug("Closing socket… Socket is closed by client.");
                b(socket);
                ckkVar = aQc;
                sb = new StringBuilder();
            }
            sb.append("Opened connections: ");
            sb.append(Gj());
            ckkVar.debug(sb.toString());
        } catch (Throwable th) {
            b(socket);
            aQc.debug("Opened connections: " + Gj());
            throw th;
        }
    }

    private xk bP(String str) throws ProxyCacheException {
        xk xkVar;
        synchronized (this.aQe) {
            xkVar = this.aQg.get(str);
            if (xkVar == null) {
                xkVar = new HttpProxyCacheServerClients(str, this.aQj);
                this.aQg.put(str, xkVar);
            }
        }
        return xkVar;
    }

    private int Gj() {
        int i;
        synchronized (this.aQe) {
            i = 0;
            Iterator<xk> it = this.aQg.values().iterator();
            while (it.hasNext()) {
                i += it.next().Gj();
            }
        }
        return i;
    }

    private void b(Socket socket) {
        c(socket);
        d(socket);
        e(socket);
    }

    private void c(Socket socket) {
        try {
            if (socket.isInputShutdown()) {
                return;
            }
            socket.shutdownInput();
        } catch (SocketException unused) {
            aQc.debug("Releasing input stream… Socket is closed by client.");
        } catch (IOException e) {
            onError(new ProxyCacheException("Error closing socket input stream", e));
        }
    }

    private void d(Socket socket) {
        try {
            if (socket.isOutputShutdown()) {
                return;
            }
            socket.shutdownOutput();
        } catch (IOException e) {
            aQc.warn("Failed to close socket on proxy side: {}. It seems client have already closed connection.", e.getMessage());
        }
    }

    private void e(Socket socket) {
        try {
            if (socket.isClosed()) {
                return;
            }
            socket.close();
        } catch (IOException e) {
            onError(new ProxyCacheException("Error closing socket", e));
        }
    }

    private void onError(Throwable th) {
        aQc.error("HttpProxyCacheServer error", th);
    }

    /* compiled from: HttpProxyCacheServer.java */
    private final class DefaultTaskExecutor implements Runnable {
        private final CountDownLatch aQn;

        public c(CountDownLatch countDownLatch) {
            this.aQn = countDownLatch;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.aQn.countDown();
            xj.this.Gi();
        }
    }

    /* compiled from: HttpProxyCacheServer.java */
    private final class ArchTaskExecutor implements Runnable {
        private final Socket socket;

        public b(Socket socket) {
            this.socket = socket;
        }

        @Override // java.lang.Runnable
        public void run() {
            xj.this.a(this.socket);
        }
    }

    /* compiled from: HttpProxyCacheServer.java */
    public static final class R {
        private static final long aQl = 536870912;
        private File aPO;
        private yk aPR;
        private xx aPQ = new TotalSizeLruDiskUsage(aQl);
        private xz aPP = new Md5FileNameGenerator();
        private yh aPS = new EmptyHeadersInjector();

        public a(Context context) {
            this.aPR = yl.bp(context);
            this.aPO = xw.bn(context);
        }

        public a t(File file) {
            this.aPO = (File) xp.checkNotNull(file);
            return this;
        }

        public a a(xz xzVar) {
            this.aPP = (xz) xp.checkNotNull(xzVar);
            return this;
        }

        public a aQ(long j) {
            this.aPQ = new TotalSizeLruDiskUsage(j);
            return this;
        }

        public a ez(int i) {
            this.aPQ = new TotalCountLruDiskUsage(i);
            return this;
        }

        public a a(xx xxVar) {
            this.aPQ = (xx) xp.checkNotNull(xxVar);
            return this;
        }

        public a a(yh yhVar) {
            this.aPS = (yh) xp.checkNotNull(yhVar);
            return this;
        }

        public xj Gk() {
            return new HttpProxyCacheServer(Gl());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public xg Gl() {
            return new Config(this.aPO, this.aPP, this.aPQ, this.aPR, this.aPS);
        }
    }
}
