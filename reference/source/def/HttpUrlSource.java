/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xl
 * 原始类名 : HttpUrlSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Map;

/* compiled from: HttpUrlSource.java */
/* loaded from: classes.dex */
public class HttpUrlSource implements Source {
    private static final ckk aQc = ckl.pG("HttpUrlSource");
    private static final int aQr = 5;
    private final yk aPR;
    private final yh aPS;
    private xv aQs;
    private HttpURLConnection aQt;
    private InputStream inputStream;

    public xl(String str) {
        this(str, yl.GB());
    }

    public xl(String str, yk ykVar) {
        this(str, ykVar, new EmptyHeadersInjector());
    }

    public xl(String str, yk ykVar, yh yhVar) {
        this.aPR = (yk) xp.checkNotNull(ykVar);
        this.aPS = (yh) xp.checkNotNull(yhVar);
        xv bW = ykVar.bW(str);
        this.aQs = bW == null ? new SourceInfo(str, -2147483648L, xs.bR(str)) : bW;
    }

    public xl(xl xlVar) {
        this.aQs = xlVar.aQs;
        this.aPR = xlVar.aPR;
        this.aPS = xlVar.aPS;
    }

    @Override // def.xu
    public synchronized long length() throws ProxyCacheException {
        if (this.aQs.aQP == -2147483648L) {
            Gp();
        }
        return this.aQs.aQP;
    }

    @Override // def.xu
    public void aP(long j) throws ProxyCacheException {
        try {
            this.aQt = g(j, -1);
            String contentType = this.aQt.getContentType();
            this.inputStream = new BufferedInputStream(this.aQt.getInputStream(), 8192);
            this.aQs = new SourceInfo(this.aQs.url, a(this.aQt, j, this.aQt.getResponseCode()), contentType);
            this.aPR.a(this.aQs.url, this.aQs);
        } catch (IOException e) {
            throw new ProxyCacheException("Error opening connection for " + this.aQs.url + " with offset " + j, e);
        }
    }

    private long a(HttpURLConnection httpURLConnection, long j, int i) throws IOException {
        long d = d(httpURLConnection);
        return i == 200 ? d : i == 206 ? d + j : this.aQs.aQP;
    }

    private long d(HttpURLConnection httpURLConnection) {
        String headerField = httpURLConnection.getHeaderField("Content-Length");
        if (headerField == null) {
            return -1L;
        }
        return Long.parseLong(headerField);
    }

    @Override // def.xu
    public void close() throws ProxyCacheException {
        if (this.aQt != null) {
            try {
                this.aQt.disconnect();
            } catch (ArrayIndexOutOfBoundsException e) {
                aQc.error("Error closing connection correctly. Should happen only on Android L. If anybody know how to fix it, please visit https://github.com/danikula/AndroidVideoCache/issues/88. Until good solution is not know, just ignore this issue :(", (Throwable) e);
            } catch (IllegalArgumentException | NullPointerException e2) {
                throw new RuntimeException("Wait... but why? WTF!? Really shouldn't happen any more after fixing https://github.com/danikula/AndroidVideoCache/issues/43. If you read it on your device log, please, notify me danikula@gmail.com or create issue here https://github.com/danikula/AndroidVideoCache/issues.", e2);
            }
        }
    }

    @Override // def.xu
    public int read(byte[] bArr) throws ProxyCacheException {
        if (this.inputStream == null) {
            throw new ProxyCacheException("Error reading data from " + this.aQs.url + ": connection is absent!");
        }
        try {
            return this.inputStream.read(bArr, 0, bArr.length);
        } catch (InterruptedIOException e) {
            throw new InterruptedProxyCacheException("Reading source " + this.aQs.url + " is interrupted", e);
        } catch (IOException e2) {
            throw new ProxyCacheException("Error reading data from " + this.aQs.url, e2);
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:10:0x0060, code lost:
    
        if (r0 != 0) goto L24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:11:0x0092, code lost:
    
        r0.disconnect();
        r0 = r0;
        r3 = r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x0095, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0090, code lost:
    
        if (r0 == 0) goto L30;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r0v9, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r2v7, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r3v9, types: [def.xv, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r7v0, types: [def.xl] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void Gp() throws ProxyCacheException {
        InputStream inputStream;
        InputStream inputStream2;
        HttpURLConnection httpURLConnection;
        long d;
        String contentType;
        aQc.debug("Read content info from " + this.aQs.url);
        ?? r0 = 0;
        InputStream inputStream3 = null;
        r3 = null;
        InputStream inputStream4 = null;
        try {
            try {
                r0 = g(0L, 10000);
                try {
                    d = d(r0);
                    contentType = r0.getContentType();
                    inputStream = r0.getInputStream();
                } catch (IOException e) {
                    e = e;
                }
            } catch (Throwable th) {
                th = th;
                inputStream = inputStream3;
            }
            try {
                this.aQs = new SourceInfo(this.aQs.url, d, contentType);
                this.aPR.a(this.aQs.url, this.aQs);
                ckk ckkVar = aQc;
                ?? sb = new StringBuilder();
                sb.append("Source info fetched: ");
                ?? r3 = this.aQs;
                sb.append(r3);
                ckkVar.debug(sb.toString());
                xs.c(inputStream);
                httpURLConnection = r0;
                inputStream2 = r3;
                r0 = r0;
                inputStream3 = r3;
            } catch (IOException e2) {
                e = e2;
                inputStream4 = inputStream;
                aQc.error("Error fetching info from " + this.aQs.url, (Throwable) e);
                xs.c(inputStream4);
                httpURLConnection = r0;
                inputStream2 = inputStream4;
                r0 = r0;
                inputStream3 = inputStream4;
            } catch (Throwable th2) {
                th = th2;
                xs.c(inputStream);
                if (r0 != 0) {
                    r0.disconnect();
                }
                throw th;
            }
        } catch (IOException e3) {
            e = e3;
            r0 = 0;
        } catch (Throwable th3) {
            th = th3;
            r0 = 0;
            inputStream = null;
        }
    }

    private HttpURLConnection g(long j, int i) throws IOException, xr {
        String str;
        HttpURLConnection httpURLConnection;
        boolean z;
        String str2 = this.aQs.url;
        int i2 = 0;
        do {
            ckk ckkVar = aQc;
            StringBuilder sb = new StringBuilder();
            sb.append("Open connection ");
            if (j > 0) {
                str = " with offset " + j;
            } else {
                str = "";
            }
            sb.append(str);
            sb.append(" to ");
            sb.append(str2);
            ckkVar.debug(sb.toString());
            httpURLConnection = (HttpURLConnection) new URL(str2).openConnection();
            a(httpURLConnection, str2);
            if (j > 0) {
                httpURLConnection.setRequestProperty(HttpHeaders.RANGE, "bytes=" + j + "-");
            }
            if (i > 0) {
                httpURLConnection.setConnectTimeout(i);
                httpURLConnection.setReadTimeout(i);
            }
            int responseCode = httpURLConnection.getResponseCode();
            z = responseCode == 301 || responseCode == 302 || responseCode == 303;
            if (z) {
                str2 = httpURLConnection.getHeaderField(HttpHeaders.LOCATION);
                i2++;
                httpURLConnection.disconnect();
            }
            if (i2 > 5) {
                throw new ProxyCacheException("Too many redirects: " + i2);
            }
        } while (z);
        return httpURLConnection;
    }

    private void a(HttpURLConnection httpURLConnection, String str) {
        for (Map.Entry<String, String> entry : this.aPS.bV(str).entrySet()) {
            httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
        }
    }

    public synchronized String Gq() throws ProxyCacheException {
        if (TextUtils.isEmpty(this.aQs.aQQ)) {
            Gp();
        }
        return this.aQs.aQQ;
    }

    public String getUrl() {
        return this.aQs.url;
    }

    public String toString() {
        return "HttpUrlSource{sourceInfo='" + this.aQs + com.alipay.sdk.util.i.d;
    }
}
