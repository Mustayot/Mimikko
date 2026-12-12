/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xo
 * 原始类名 : Pinger
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.io.OutputStream;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.Socket;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* compiled from: Pinger.java */
/* loaded from: classes.dex */
class Pinger {
    private static final ckk aQc = ckl.pG("Pinger");
    private static final String aQy = "ping";
    private static final String aQz = "ping ok";
    private final ExecutorService aQA = Executors.newSingleThreadExecutor();
    private final String aQB;
    private final int port;

    xo(String str, int i) {
        this.aQB = (String) xp.checkNotNull(str);
        this.port = i;
    }

    boolean az(int i, int i2) {
        xp.checkArgument(i >= 1);
        xp.checkArgument(i2 > 0);
        int i3 = i2;
        int i4 = 0;
        while (i4 < i) {
            try {
            } catch (InterruptedException | ExecutionException e) {
                aQc.error("Error pinging server due to unexpected error", e);
            } catch (TimeoutException unused) {
                aQc.warn("Error pinging server (attempt: " + i4 + ", timeout: " + i3 + "). ");
            }
            if (((Boolean) this.aQA.submit(new R()).get(i3, TimeUnit.MILLISECONDS)).booleanValue()) {
                return true;
            }
            i4++;
            i3 *= 2;
        }
        String format = String.format(Locale.US, "Error pinging server (attempts: %d, max timeout: %d). If you see this message, please, report at https://github.com/danikula/AndroidVideoCache/issues/134. Default proxies are: %s", Integer.valueOf(i4), Integer.valueOf(i3 / 2), Gr());
        aQc.error(format, (Throwable) new ProxyCacheException(format));
        return false;
    }

    private List<Proxy> Gr() {
        try {
            return ProxySelector.getDefault().select(new URI(Gt()));
        } catch (URISyntaxException e) {
            throw new IllegalStateException(e);
        }
    }

    boolean bQ(String str) {
        return aQy.equals(str);
    }

    void f(Socket socket) throws IOException {
        OutputStream outputStream = socket.getOutputStream();
        outputStream.write("HTTP/1.1 200 OK\n\n".getBytes());
        outputStream.write(aQz.getBytes());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean Gs() throws ProxyCacheException {
        xl xlVar = new HttpUrlSource(Gt());
        try {
            byte[] bytes = aQz.getBytes();
            xlVar.aP(0L);
            byte[] bArr = new byte[bytes.length];
            xlVar.read(bArr);
            boolean equals = Arrays.equals(bytes, bArr);
            aQc.info("Ping response: `" + new String(bArr) + "`, pinged? " + equals);
            return equals;
        } catch (xr e) {
            aQc.error("Error reading ping response", (Throwable) e);
            return false;
        } finally {
            xlVar.close();
        }
    }

    private String Gt() {
        return String.format(Locale.US, "http://%s:%d/%s", this.aQB, Integer.valueOf(this.port), aQy);
    }

    /* compiled from: Pinger.java */
    private class R implements Callable<Boolean> {
        private a() {
        }

        @Override // java.util.concurrent.Callable
        /* renamed from: Gu, reason: merged with bridge method [inline-methods] */
        public Boolean call() throws Exception {
            return Boolean.valueOf(xo.this.Gs());
        }
    }
}
