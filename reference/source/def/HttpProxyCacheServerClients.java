/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xk
 * 原始类名 : HttpProxyCacheServerClients
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import java.io.File;
import java.io.IOException;
import java.net.Socket;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;

/* compiled from: HttpProxyCacheServerClients.java */
/* loaded from: classes.dex */
final class HttpProxyCacheServerClients {
    private final xg aQj;
    private volatile xi aQp;
    private final xf aQq;
    private final String url;
    private final AtomicInteger aQo = new AtomicInteger(0);
    private final List<xf> listeners = new CopyOnWriteArrayList();

    public xk(String str, xg xgVar) {
        this.url = (String) xp.checkNotNull(str);
        this.aQj = (xg) xp.checkNotNull(xgVar);
        this.aQq = new R(str, this.listeners);
    }

    public void a(xh xhVar, Socket socket) throws ProxyCacheException, IOException {
        Gm();
        try {
            this.aQo.incrementAndGet();
            this.aQp.a(xhVar, socket);
        } finally {
            Gn();
        }
    }

    private synchronized void Gm() throws ProxyCacheException {
        this.aQp = this.aQp == null ? Go() : this.aQp;
    }

    private synchronized void Gn() {
        if (this.aQo.decrementAndGet() <= 0) {
            this.aQp.shutdown();
            this.aQp = null;
        }
    }

    public void a(xf xfVar) {
        this.listeners.add(xfVar);
    }

    public void b(xf xfVar) {
        this.listeners.remove(xfVar);
    }

    public void shutdown() {
        this.listeners.clear();
        if (this.aQp != null) {
            this.aQp.a((xf) null);
            this.aQp.shutdown();
            this.aQp = null;
        }
        this.aQo.set(0);
    }

    public int Gj() {
        return this.aQo.get();
    }

    private xi Go() throws ProxyCacheException {
        xi xiVar = new HttpProxyCache(new HttpUrlSource(this.url, this.aQj.aPR, this.aQj.aPS), new FileCache(this.aQj.bI(this.url), this.aQj.aPQ));
        xiVar.a(this.aQq);
        return xiVar;
    }

    /* compiled from: HttpProxyCacheServerClients.java */
    private static final class R extends Handler implements CacheListener {
        private final List<xf> listeners;
        private final String url;

        public a(String str, List<xf> list) {
            super(Looper.getMainLooper());
            this.url = str;
            this.listeners = list;
        }

        @Override // def.xf
        public void a(File file, String str, int i) {
            Message obtainMessage = obtainMessage();
            obtainMessage.arg1 = i;
            obtainMessage.obj = file;
            sendMessage(obtainMessage);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            Iterator<xf> it = this.listeners.iterator();
            while (it.hasNext()) {
                it.next().a((File) message.obj, this.url, message.arg1);
            }
        }
    }
}
