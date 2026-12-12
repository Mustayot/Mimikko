package com.alipay.android.phone.mrpc.core;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Proxy;
import android.text.TextUtils;
import android.webkit.CookieManager;
import android.webkit.CookieSyncManager;
import com.tencent.sonic.sdk.SonicSession;
import def.bkm;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.SocketTimeoutException;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Callable;
import javax.net.ssl.SSLException;
import javax.net.ssl.SSLHandshakeException;
import javax.net.ssl.SSLPeerUnverifiedException;
import org.apache.http.Header;
import org.apache.http.HttpEntity;
import org.apache.http.HttpHost;
import org.apache.http.HttpRequest;
import org.apache.http.HttpResponse;
import org.apache.http.NoHttpResponseException;
import org.apache.http.client.CookieStore;
import org.apache.http.client.HttpRequestRetryHandler;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.client.methods.HttpUriRequest;
import org.apache.http.conn.ConnectTimeoutException;
import org.apache.http.conn.ConnectionPoolTimeoutException;
import org.apache.http.conn.HttpHostConnectException;
import org.apache.http.cookie.Cookie;
import org.apache.http.entity.AbstractHttpEntity;
import org.apache.http.entity.ByteArrayEntity;
import org.apache.http.impl.client.BasicCookieStore;
import org.apache.http.params.HttpParams;
import org.apache.http.protocol.BasicHttpContext;
import org.apache.http.protocol.HttpContext;

/* loaded from: classes.dex */
public final class q implements Callable<u> {
    private static final HttpRequestRetryHandler e = new ad();
    protected l a;
    protected Context b;
    protected o c;
    String d;
    private HttpUriRequest f;
    private CookieManager i;
    private AbstractHttpEntity j;
    private HttpHost k;
    private URL l;
    private String q;
    private HttpContext g = new BasicHttpContext();
    private CookieStore h = new BasicCookieStore();
    private int m = 0;
    private boolean n = false;
    private boolean o = false;
    private String p = null;

    public q(l lVar, o oVar) {
        this.a = lVar;
        this.b = this.a.a;
        this.c = oVar;
    }

    private static long a(String[] strArr) {
        for (int i = 0; i < strArr.length; i++) {
            if ("max-age".equalsIgnoreCase(strArr[i])) {
                int i2 = i + 1;
                if (strArr[i2] != null) {
                    try {
                        return Long.parseLong(strArr[i2]);
                    } catch (Exception unused) {
                        continue;
                    }
                } else {
                    continue;
                }
            }
        }
        return 0L;
    }

    private static HttpUrlHeader a(HttpResponse httpResponse) {
        HttpUrlHeader httpUrlHeader = new HttpUrlHeader();
        for (Header header : httpResponse.getAllHeaders()) {
            httpUrlHeader.setHead(header.getName(), header.getValue());
        }
        return httpUrlHeader;
    }

    private u a(HttpResponse httpResponse, int i, String str) {
        ByteArrayOutputStream byteArrayOutputStream;
        String str2;
        new StringBuilder("开始handle，handleResponse-1,").append(Thread.currentThread().getId());
        HttpEntity entity = httpResponse.getEntity();
        String str3 = null;
        if (entity == null || httpResponse.getStatusLine().getStatusCode() != 200) {
            if (entity != null) {
                return null;
            }
            httpResponse.getStatusLine().getStatusCode();
            return null;
        }
        new StringBuilder("200，开始处理，handleResponse-2,threadid = ").append(Thread.currentThread().getId());
        try {
            byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                long currentTimeMillis = System.currentTimeMillis();
                a(entity, byteArrayOutputStream);
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                this.o = false;
                this.a.c(System.currentTimeMillis() - currentTimeMillis);
                this.a.a(byteArray.length);
                new StringBuilder("res:").append(byteArray.length);
                p pVar = new p(a(httpResponse), i, str, byteArray);
                long b = b(httpResponse);
                Header contentType = httpResponse.getEntity().getContentType();
                if (contentType != null) {
                    HashMap<String, String> a = a(contentType.getValue());
                    str3 = a.get("charset");
                    str2 = a.get("Content-Type");
                } else {
                    str2 = null;
                }
                pVar.b(str2);
                pVar.a(str3);
                pVar.a(System.currentTimeMillis());
                pVar.b(b);
                try {
                    byteArrayOutputStream.close();
                    return pVar;
                } catch (IOException e2) {
                    throw new RuntimeException("ArrayOutputStream close error!", e2.getCause());
                }
            } catch (Throwable th) {
                th = th;
                if (byteArrayOutputStream != null) {
                    try {
                        byteArrayOutputStream.close();
                    } catch (IOException e3) {
                        throw new RuntimeException("ArrayOutputStream close error!", e3.getCause());
                    }
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            byteArrayOutputStream = null;
        }
    }

    private static HashMap<String, String> a(String str) {
        HashMap<String, String> hashMap = new HashMap<>();
        for (String str2 : str.split(";")) {
            String[] split = str2.indexOf(61) == -1 ? new String[]{"Content-Type", str2} : str2.split("=");
            hashMap.put(split[0], split[1]);
        }
        return hashMap;
    }

    private void a(HttpEntity httpEntity, OutputStream outputStream) {
        InputStream a = b.a(httpEntity);
        long contentLength = httpEntity.getContentLength();
        try {
            try {
                byte[] bArr = new byte[2048];
                while (true) {
                    int read = a.read(bArr);
                    if (read == -1 || this.c.h()) {
                        break;
                    }
                    outputStream.write(bArr, 0, read);
                    if (this.c.f() != null) {
                        int i = (contentLength > 0L ? 1 : (contentLength == 0L ? 0 : -1));
                    }
                }
                outputStream.flush();
            } catch (Exception e2) {
                e2.getCause();
                throw new IOException("HttpWorker Request Error!" + e2.getLocalizedMessage());
            }
        } finally {
            r.a(a);
        }
    }

    private static long b(HttpResponse httpResponse) {
        Header firstHeader = httpResponse.getFirstHeader("Cache-Control");
        if (firstHeader != null) {
            String[] split = firstHeader.getValue().split("=");
            if (split.length >= 2) {
                try {
                    return a(split);
                } catch (NumberFormatException unused) {
                }
            }
        }
        Header firstHeader2 = httpResponse.getFirstHeader("Expires");
        if (firstHeader2 != null) {
            return b.b(firstHeader2.getValue()) - System.currentTimeMillis();
        }
        return 0L;
    }

    private URI b() {
        String a = this.c.a();
        if (this.d != null) {
            a = this.d;
        }
        if (a != null) {
            return new URI(a);
        }
        throw new RuntimeException("url should not be null");
    }

    private HttpUriRequest c() {
        if (this.f != null) {
            return this.f;
        }
        if (this.j == null) {
            byte[] b = this.c.b();
            String b2 = this.c.b("gzip");
            if (b != null) {
                if (TextUtils.equals(b2, SonicSession.OFFLINE_MODE_TRUE)) {
                    this.j = b.a(b);
                } else {
                    this.j = new ByteArrayEntity(b);
                }
                this.j.setContentType(this.c.c());
            }
        }
        AbstractHttpEntity abstractHttpEntity = this.j;
        if (abstractHttpEntity != null) {
            HttpPost httpPost = new HttpPost(b());
            httpPost.setEntity(abstractHttpEntity);
            this.f = httpPost;
        } else {
            this.f = new HttpGet(b());
        }
        return this.f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:34:0x012b A[Catch: Exception -> 0x0266, NullPointerException -> 0x0288, IOException -> 0x02ad, UnknownHostException -> 0x02d7, HttpHostConnectException -> 0x0303, NoHttpResponseException -> 0x0327, SocketTimeoutException -> 0x0352, ConnectTimeoutException -> 0x037d, ConnectionPoolTimeoutException -> 0x03a7, SSLException -> 0x03d1, SSLPeerUnverifiedException -> 0x03fb, SSLHandshakeException -> 0x0425, URISyntaxException -> 0x044f, HttpException -> 0x045c, TryCatch #12 {Exception -> 0x0266, blocks: (B:3:0x0005, B:7:0x0032, B:9:0x003a, B:11:0x0040, B:12:0x0044, B:14:0x004a, B:16:0x0058, B:18:0x00d2, B:20:0x00d8, B:22:0x00e2, B:24:0x00eb, B:26:0x00f7, B:29:0x0101, B:31:0x0108, B:32:0x0123, B:34:0x012b, B:35:0x0138, B:37:0x015f, B:38:0x0166, B:40:0x016c, B:41:0x0170, B:43:0x0176, B:46:0x0182, B:49:0x01b1, B:55:0x01cd, B:62:0x01eb, B:63:0x0204, B:66:0x0205, B:68:0x020d, B:70:0x0213, B:73:0x021f, B:75:0x0223, B:80:0x0233, B:82:0x023b, B:84:0x0245, B:87:0x010b, B:90:0x025a, B:91:0x0265, B:92:0x0017, B:94:0x001b, B:96:0x001f, B:98:0x0025, B:103:0x002d), top: B:2:0x0005 }] */
    /* JADX WARN: Removed duplicated region for block: B:37:0x015f A[Catch: Exception -> 0x0266, NullPointerException -> 0x0288, IOException -> 0x02ad, UnknownHostException -> 0x02d7, HttpHostConnectException -> 0x0303, NoHttpResponseException -> 0x0327, SocketTimeoutException -> 0x0352, ConnectTimeoutException -> 0x037d, ConnectionPoolTimeoutException -> 0x03a7, SSLException -> 0x03d1, SSLPeerUnverifiedException -> 0x03fb, SSLHandshakeException -> 0x0425, URISyntaxException -> 0x044f, HttpException -> 0x045c, TryCatch #12 {Exception -> 0x0266, blocks: (B:3:0x0005, B:7:0x0032, B:9:0x003a, B:11:0x0040, B:12:0x0044, B:14:0x004a, B:16:0x0058, B:18:0x00d2, B:20:0x00d8, B:22:0x00e2, B:24:0x00eb, B:26:0x00f7, B:29:0x0101, B:31:0x0108, B:32:0x0123, B:34:0x012b, B:35:0x0138, B:37:0x015f, B:38:0x0166, B:40:0x016c, B:41:0x0170, B:43:0x0176, B:46:0x0182, B:49:0x01b1, B:55:0x01cd, B:62:0x01eb, B:63:0x0204, B:66:0x0205, B:68:0x020d, B:70:0x0213, B:73:0x021f, B:75:0x0223, B:80:0x0233, B:82:0x023b, B:84:0x0245, B:87:0x010b, B:90:0x025a, B:91:0x0265, B:92:0x0017, B:94:0x001b, B:96:0x001f, B:98:0x0025, B:103:0x002d), top: B:2:0x0005 }] */
    /* JADX WARN: Removed duplicated region for block: B:40:0x016c A[Catch: Exception -> 0x0266, NullPointerException -> 0x0288, IOException -> 0x02ad, UnknownHostException -> 0x02d7, HttpHostConnectException -> 0x0303, NoHttpResponseException -> 0x0327, SocketTimeoutException -> 0x0352, ConnectTimeoutException -> 0x037d, ConnectionPoolTimeoutException -> 0x03a7, SSLException -> 0x03d1, SSLPeerUnverifiedException -> 0x03fb, SSLHandshakeException -> 0x0425, URISyntaxException -> 0x044f, HttpException -> 0x045c, TryCatch #12 {Exception -> 0x0266, blocks: (B:3:0x0005, B:7:0x0032, B:9:0x003a, B:11:0x0040, B:12:0x0044, B:14:0x004a, B:16:0x0058, B:18:0x00d2, B:20:0x00d8, B:22:0x00e2, B:24:0x00eb, B:26:0x00f7, B:29:0x0101, B:31:0x0108, B:32:0x0123, B:34:0x012b, B:35:0x0138, B:37:0x015f, B:38:0x0166, B:40:0x016c, B:41:0x0170, B:43:0x0176, B:46:0x0182, B:49:0x01b1, B:55:0x01cd, B:62:0x01eb, B:63:0x0204, B:66:0x0205, B:68:0x020d, B:70:0x0213, B:73:0x021f, B:75:0x0223, B:80:0x0233, B:82:0x023b, B:84:0x0245, B:87:0x010b, B:90:0x025a, B:91:0x0265, B:92:0x0017, B:94:0x001b, B:96:0x001f, B:98:0x0025, B:103:0x002d), top: B:2:0x0005 }] */
    /* JADX WARN: Removed duplicated region for block: B:57:0x01e1  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x010b A[Catch: Exception -> 0x0266, NullPointerException -> 0x0288, IOException -> 0x02ad, UnknownHostException -> 0x02d7, HttpHostConnectException -> 0x0303, NoHttpResponseException -> 0x0327, SocketTimeoutException -> 0x0352, ConnectTimeoutException -> 0x037d, ConnectionPoolTimeoutException -> 0x03a7, SSLException -> 0x03d1, SSLPeerUnverifiedException -> 0x03fb, SSLHandshakeException -> 0x0425, URISyntaxException -> 0x044f, HttpException -> 0x045c, TryCatch #12 {Exception -> 0x0266, blocks: (B:3:0x0005, B:7:0x0032, B:9:0x003a, B:11:0x0040, B:12:0x0044, B:14:0x004a, B:16:0x0058, B:18:0x00d2, B:20:0x00d8, B:22:0x00e2, B:24:0x00eb, B:26:0x00f7, B:29:0x0101, B:31:0x0108, B:32:0x0123, B:34:0x012b, B:35:0x0138, B:37:0x015f, B:38:0x0166, B:40:0x016c, B:41:0x0170, B:43:0x0176, B:46:0x0182, B:49:0x01b1, B:55:0x01cd, B:62:0x01eb, B:63:0x0204, B:66:0x0205, B:68:0x020d, B:70:0x0213, B:73:0x021f, B:75:0x0223, B:80:0x0233, B:82:0x023b, B:84:0x0245, B:87:0x010b, B:90:0x025a, B:91:0x0265, B:92:0x0017, B:94:0x001b, B:96:0x001f, B:98:0x0025, B:103:0x002d), top: B:2:0x0005 }] */
    @Override // java.util.concurrent.Callable
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public u call() {
        boolean z;
        HttpHost httpHost;
        List<Cookie> cookies;
        int statusCode;
        u a;
        String a2;
        while (true) {
            try {
                try {
                    NetworkInfo[] allNetworkInfo = ((ConnectivityManager) this.b.getSystemService("connectivity")).getAllNetworkInfo();
                    if (allNetworkInfo != null) {
                        for (NetworkInfo networkInfo : allNetworkInfo) {
                            if (networkInfo != null && networkInfo.isAvailable() && networkInfo.isConnectedOrConnecting()) {
                                z = true;
                                break;
                            }
                        }
                    }
                    z = false;
                    if (!z) {
                        throw new HttpException(1, "The network is not available");
                    }
                    ArrayList<Header> d = this.c.d();
                    if (d != null && !d.isEmpty()) {
                        Iterator<Header> it = d.iterator();
                        while (it.hasNext()) {
                            c().addHeader(it.next());
                        }
                    }
                    b.a((HttpRequest) c());
                    b.b((HttpRequest) c());
                    c().addHeader("cookie", i().getCookie(this.c.a()));
                    this.g.setAttribute("http.cookie-store", this.h);
                    this.a.a().a(e);
                    long currentTimeMillis = System.currentTimeMillis();
                    StringBuilder sb = new StringBuilder("By Http/Https to request. operationType=");
                    sb.append(f());
                    sb.append(" url=");
                    sb.append(this.f.getURI().toString());
                    HttpParams params = this.a.a().getParams();
                    NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.b.getSystemService("connectivity")).getActiveNetworkInfo();
                    HttpHost httpHost2 = null;
                    if (activeNetworkInfo != null && activeNetworkInfo.isAvailable()) {
                        String defaultHost = Proxy.getDefaultHost();
                        int defaultPort = Proxy.getDefaultPort();
                        if (defaultHost != null) {
                            httpHost = new HttpHost(defaultHost, defaultPort);
                            if (httpHost != null || !TextUtils.equals(httpHost.getHostName(), "127.0.0.1") || httpHost.getPort() != 8087) {
                                httpHost2 = httpHost;
                            }
                            params.setParameter("http.route.default-proxy", httpHost2);
                            if (this.k == null) {
                                URL h = h();
                                this.k = new HttpHost(h.getHost(), g(), h.getProtocol());
                            }
                            HttpHost httpHost3 = this.k;
                            if (g() == 80) {
                                httpHost3 = new HttpHost(h().getHost());
                            }
                            HttpResponse execute = this.a.a().execute(httpHost3, this.f, this.g);
                            this.a.b(System.currentTimeMillis() - currentTimeMillis);
                            cookies = this.h.getCookies();
                            if (this.c.e()) {
                                i().removeAllCookie();
                            }
                            if (!cookies.isEmpty()) {
                                for (Cookie cookie : cookies) {
                                    if (cookie.getDomain() != null) {
                                        StringBuilder sb2 = new StringBuilder();
                                        sb2.append(cookie.getName());
                                        sb2.append("=");
                                        sb2.append(cookie.getValue());
                                        sb2.append("; domain=");
                                        sb2.append(cookie.getDomain());
                                        sb2.append(cookie.isSecure() ? "; Secure" : "");
                                        i().setCookie(this.c.a(), sb2.toString());
                                        CookieSyncManager.getInstance().sync();
                                    }
                                }
                            }
                            statusCode = execute.getStatusLine().getStatusCode();
                            String reasonPhrase = execute.getStatusLine().getReasonPhrase();
                            if (statusCode != 200) {
                                if (!(statusCode == 304)) {
                                    throw new HttpException(Integer.valueOf(execute.getStatusLine().getStatusCode()), execute.getStatusLine().getReasonPhrase());
                                }
                            }
                            a = a(execute, statusCode, reasonPhrase);
                            if (((a != null || a.b() == null) ? -1L : a.b().length) == -1 && (a instanceof p)) {
                                try {
                                    Long.parseLong(((p) a).a().getHead("Content-Length"));
                                } catch (Exception unused) {
                                }
                            }
                            a2 = this.c.a();
                            if (a2 != null && !TextUtils.isEmpty(f())) {
                                StringBuilder sb3 = new StringBuilder();
                                sb3.append(a2);
                                sb3.append(bkm.dbu);
                                sb3.append(f());
                            }
                            return a;
                        }
                    }
                    httpHost = null;
                    if (httpHost != null) {
                    }
                    httpHost2 = httpHost;
                    params.setParameter("http.route.default-proxy", httpHost2);
                    if (this.k == null) {
                    }
                    HttpHost httpHost32 = this.k;
                    if (g() == 80) {
                    }
                    HttpResponse execute2 = this.a.a().execute(httpHost32, this.f, this.g);
                    this.a.b(System.currentTimeMillis() - currentTimeMillis);
                    cookies = this.h.getCookies();
                    if (this.c.e()) {
                    }
                    if (!cookies.isEmpty()) {
                    }
                    statusCode = execute2.getStatusLine().getStatusCode();
                    String reasonPhrase2 = execute2.getStatusLine().getReasonPhrase();
                    if (statusCode != 200) {
                    }
                    a = a(execute2, statusCode, reasonPhrase2);
                    if (((a != null || a.b() == null) ? -1L : a.b().length) == -1) {
                        Long.parseLong(((p) a).a().getHead("Content-Length"));
                    }
                    a2 = this.c.a();
                    if (a2 != null) {
                        StringBuilder sb32 = new StringBuilder();
                        sb32.append(a2);
                        sb32.append(bkm.dbu);
                        sb32.append(f());
                    }
                    return a;
                } catch (Exception e2) {
                    e();
                    if (this.c.f() != null) {
                        new StringBuilder().append(e2);
                    }
                    throw new HttpException(0, String.valueOf(e2));
                }
            } catch (HttpException e3) {
                e();
                if (this.c.f() != null) {
                    e3.getCode();
                    e3.getMsg();
                }
                new StringBuilder().append(e3);
                throw e3;
            } catch (NullPointerException e4) {
                e();
                if (this.m > 0) {
                    new StringBuilder().append(e4);
                    throw new HttpException(0, String.valueOf(e4));
                }
                this.m++;
            } catch (SocketTimeoutException e5) {
                e();
                if (this.c.f() != null) {
                    new StringBuilder().append(e5);
                }
                new StringBuilder().append(e5);
                throw new HttpException(4, String.valueOf(e5));
            } catch (URISyntaxException e6) {
                throw new RuntimeException("Url parser error!", e6.getCause());
            } catch (UnknownHostException e7) {
                e();
                if (this.c.f() != null) {
                    new StringBuilder().append(e7);
                }
                new StringBuilder().append(e7);
                throw new HttpException(9, String.valueOf(e7));
            } catch (SSLHandshakeException e8) {
                e();
                if (this.c.f() != null) {
                    new StringBuilder().append(e8);
                }
                new StringBuilder().append(e8);
                throw new HttpException(2, String.valueOf(e8));
            } catch (SSLPeerUnverifiedException e9) {
                e();
                if (this.c.f() != null) {
                    new StringBuilder().append(e9);
                }
                new StringBuilder().append(e9);
                throw new HttpException(2, String.valueOf(e9));
            } catch (SSLException e10) {
                e();
                if (this.c.f() != null) {
                    new StringBuilder().append(e10);
                }
                new StringBuilder().append(e10);
                throw new HttpException(6, String.valueOf(e10));
            } catch (NoHttpResponseException e11) {
                e();
                if (this.c.f() != null) {
                    new StringBuilder().append(e11);
                }
                new StringBuilder().append(e11);
                throw new HttpException(5, String.valueOf(e11));
            } catch (ConnectionPoolTimeoutException e12) {
                e();
                if (this.c.f() != null) {
                    new StringBuilder().append(e12);
                }
                new StringBuilder().append(e12);
                throw new HttpException(3, String.valueOf(e12));
            } catch (ConnectTimeoutException e13) {
                e();
                if (this.c.f() != null) {
                    new StringBuilder().append(e13);
                }
                new StringBuilder().append(e13);
                throw new HttpException(3, String.valueOf(e13));
            } catch (HttpHostConnectException e14) {
                e();
                if (this.c.f() != null) {
                    new StringBuilder().append(e14);
                }
                throw new HttpException(8, String.valueOf(e14));
            } catch (IOException e15) {
                e();
                if (this.c.f() != null) {
                    new StringBuilder().append(e15);
                }
                new StringBuilder().append(e15);
                throw new HttpException(6, String.valueOf(e15));
            }
        }
    }

    private void e() {
        if (this.f != null) {
            this.f.abort();
        }
    }

    private String f() {
        if (!TextUtils.isEmpty(this.q)) {
            return this.q;
        }
        this.q = this.c.b("operationType");
        return this.q;
    }

    private int g() {
        URL h = h();
        return h.getPort() == -1 ? h.getDefaultPort() : h.getPort();
    }

    private URL h() {
        if (this.l != null) {
            return this.l;
        }
        this.l = new URL(this.c.a());
        return this.l;
    }

    private CookieManager i() {
        if (this.i != null) {
            return this.i;
        }
        this.i = CookieManager.getInstance();
        return this.i;
    }

    public final o a() {
        return this.c;
    }
}
