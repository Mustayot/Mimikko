/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqt
 * 原始类名 : HttpUrlUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Build;
import def.LogProcessor;
import def.DownloadManager;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.io.PushbackInputStream;
import java.net.ConnectException;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.Proxy;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.net.UnknownHostException;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.zip.GZIPInputStream;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSession;

/* compiled from: HttpUrlUtil.java */
/* loaded from: classes3.dex */
public final class HttpUrlUtil {
    private static aqu bDm;
    private int b;
    private SSLContext bDn;
    private Proxy bDo;
    private apl.b bDp;
    private HostnameVerifier bDq;
    private int c;
    private boolean d;
    private volatile boolean g;
    private long h;
    private long i;
    private String j;

    aqt(int i, int i2, Proxy proxy) {
        this(i, i2, proxy, false);
    }

    aqt(int i, int i2, Proxy proxy, boolean z) {
        this(i, i2, proxy, z, null);
    }

    private aqt(int i, int i2, Proxy proxy, boolean z, apl.b bVar) {
        this.g = false;
        this.h = -1L;
        this.i = 0L;
        this.bDq = new HostnameVerifier(this) { // from class: def.aqt.1
            @Override // javax.net.ssl.HostnameVerifier
            public final boolean verify(String str, SSLSession sSLSession) {
                HostnameVerifier defaultHostnameVerifier = HttpsURLConnection.getDefaultHostnameVerifier();
                return defaultHostnameVerifier.verify("*.amap.com", sSLSession) || defaultHostnameVerifier.verify("*.apilocate.amap.com", sSLSession);
            }
        };
        this.b = i;
        this.c = i2;
        this.bDo = proxy;
        this.d = z;
        this.bDp = null;
        try {
            this.j = UUID.randomUUID().toString().replaceAll("-", "").toLowerCase();
        } catch (Throwable th) {
            atb.b(th, "HttpUrlUtil", "initCSID");
        }
        if (z) {
            try {
                SSLContext sSLContext = SSLContext.getInstance("TLS");
                sSLContext.init(null, null, null);
                this.bDn = sSLContext;
            } catch (Throwable th2) {
                atb.b(th2, "HttpUtil", "HttpUtil");
            }
        }
    }

    static String a(Map<String, String> map) {
        if (map == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            String key = entry.getKey();
            String value = entry.getValue();
            if (value == null) {
                value = "";
            }
            if (sb.length() > 0) {
                sb.append(com.alipay.sdk.sys.a.b);
            }
            sb.append(URLEncoder.encode(key));
            sb.append("=");
            sb.append(URLEncoder.encode(value));
        }
        return sb.toString();
    }

    private HttpURLConnection a(String str, Map<String, String> map, boolean z) throws IOException {
        URLConnection uRLConnection;
        HttpURLConnection httpURLConnection;
        asv.a();
        URL url = new URL(str);
        if (this.bDp != null) {
            apl.b bVar = this.bDp;
            Proxy proxy = this.bDo;
            uRLConnection = bVar.VJ();
        } else {
            uRLConnection = null;
        }
        if (uRLConnection == null) {
            uRLConnection = this.bDo != null ? url.openConnection(this.bDo) : url.openConnection();
        }
        if (this.d) {
            httpURLConnection = (HttpsURLConnection) uRLConnection;
            HttpsURLConnection httpsURLConnection = (HttpsURLConnection) httpURLConnection;
            httpsURLConnection.setSSLSocketFactory(this.bDn.getSocketFactory());
            httpsURLConnection.setHostnameVerifier(this.bDq);
        } else {
            httpURLConnection = (HttpURLConnection) uRLConnection;
        }
        if (Build.VERSION.SDK != null && Build.VERSION.SDK_INT > 13) {
            httpURLConnection.setRequestProperty("Connection", "close");
        }
        a(map, httpURLConnection);
        if (z) {
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setUseCaches(false);
            httpURLConnection.setDoInput(true);
            httpURLConnection.setDoOutput(true);
        } else {
            httpURLConnection.setRequestMethod("GET");
            httpURLConnection.setDoInput(true);
        }
        return httpURLConnection;
    }

    public static void a(aqu aquVar) {
        bDm = aquVar;
    }

    private void a(Map<String, String> map, HttpURLConnection httpURLConnection) {
        if (map != null) {
            for (String str : map.keySet()) {
                httpURLConnection.addRequestProperty(str, map.get(str));
            }
        }
        try {
            httpURLConnection.addRequestProperty("csid", this.j);
        } catch (Throwable th) {
            atb.b(th, "HttpUrlUtil", "addHeaders");
        }
        httpURLConnection.setConnectTimeout(this.b);
        httpURLConnection.setReadTimeout(this.c);
    }

    /* JADX WARN: Removed duplicated region for block: B:100:0x011d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:77:0x0155 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:84:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:85:0x0147 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:90:0x0139 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:95:0x012b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private aqw e(HttpURLConnection httpURLConnection) throws AMapCoreException, IOException {
        InputStream inputStream;
        InputStream inputStream2;
        PushbackInputStream pushbackInputStream;
        List<String> list;
        ByteArrayOutputStream byteArrayOutputStream = null;
        r0 = null;
        InputStream inputStream3 = null;
        byteArrayOutputStream = null;
        try {
            httpURLConnection.connect();
            Map<String, List<String>> headerFields = httpURLConnection.getHeaderFields();
            int responseCode = httpURLConnection.getResponseCode();
            if (responseCode != 200) {
                String str = "";
                if (headerFields != null && (list = headerFields.get("gsid")) != null && list.size() > 0) {
                    str = list.get(0);
                }
                throw new AMapCoreException("网络异常原因：" + httpURLConnection.getResponseMessage() + " 网络异常状态码：" + responseCode + "  " + str + " " + this.j);
            }
            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
            try {
                inputStream2 = httpURLConnection.getInputStream();
            } catch (IOException e) {
                e = e;
                inputStream2 = null;
                pushbackInputStream = null;
            } catch (Throwable th) {
                th = th;
                inputStream2 = null;
                pushbackInputStream = null;
            }
            try {
                pushbackInputStream = new PushbackInputStream(inputStream2, 2);
                try {
                    byte[] bArr = new byte[2];
                    pushbackInputStream.read(bArr);
                    pushbackInputStream.unread(bArr);
                    inputStream3 = (bArr[0] == 31 && bArr[1] == -117) ? new GZIPInputStream(pushbackInputStream) : pushbackInputStream;
                    byte[] bArr2 = new byte[1024];
                    while (true) {
                        int read = inputStream3.read(bArr2);
                        if (read == -1) {
                            break;
                        }
                        byteArrayOutputStream2.write(bArr2, 0, read);
                    }
                    if (bDm != null) {
                        bDm.a();
                    }
                    aqw aqwVar = new ResponseEntity();
                    aqwVar.a = byteArrayOutputStream2.toByteArray();
                    aqwVar.b = headerFields;
                    aqwVar.c = this.j;
                    try {
                        byteArrayOutputStream2.close();
                    } catch (Throwable th2) {
                        atb.b(th2, "HttpUrlUtil", "parseResult");
                    }
                    if (inputStream2 != null) {
                        try {
                            inputStream2.close();
                        } catch (Throwable th3) {
                            atb.b(th3, "HttpUrlUtil", "parseResult");
                        }
                    }
                    try {
                        pushbackInputStream.close();
                    } catch (Throwable th4) {
                        atb.b(th4, "HttpUrlUtil", "parseResult");
                    }
                    try {
                        inputStream3.close();
                    } catch (Throwable th5) {
                        atb.b(th5, "HttpUrlUtil", "parseResult");
                    }
                    if (httpURLConnection != null) {
                        try {
                            httpURLConnection.disconnect();
                        } catch (Throwable th6) {
                            atb.b(th6, "HttpUrlUtil", "parseResult");
                        }
                    }
                    return aqwVar;
                } catch (IOException e2) {
                    e = e2;
                    inputStream = inputStream3;
                    byteArrayOutputStream = byteArrayOutputStream2;
                    try {
                        throw e;
                    } catch (Throwable th7) {
                        th = th7;
                        if (byteArrayOutputStream != null) {
                            try {
                                byteArrayOutputStream.close();
                            } catch (Throwable th8) {
                                atb.b(th8, "HttpUrlUtil", "parseResult");
                            }
                        }
                        if (inputStream2 != null) {
                            try {
                                inputStream2.close();
                            } catch (Throwable th9) {
                                atb.b(th9, "HttpUrlUtil", "parseResult");
                            }
                        }
                        if (pushbackInputStream != null) {
                            try {
                                pushbackInputStream.close();
                            } catch (Throwable th10) {
                                atb.b(th10, "HttpUrlUtil", "parseResult");
                            }
                        }
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (Throwable th11) {
                                atb.b(th11, "HttpUrlUtil", "parseResult");
                            }
                        }
                        if (httpURLConnection == null) {
                            throw th;
                        }
                        try {
                            httpURLConnection.disconnect();
                            throw th;
                        } catch (Throwable th12) {
                            atb.b(th12, "HttpUrlUtil", "parseResult");
                            throw th;
                        }
                    }
                } catch (Throwable th13) {
                    th = th13;
                    inputStream = inputStream3;
                    byteArrayOutputStream = byteArrayOutputStream2;
                    if (byteArrayOutputStream != null) {
                    }
                    if (inputStream2 != null) {
                    }
                    if (pushbackInputStream != null) {
                    }
                    if (inputStream != null) {
                    }
                    if (httpURLConnection == null) {
                    }
                }
            } catch (IOException e3) {
                e = e3;
                pushbackInputStream = null;
                byteArrayOutputStream = byteArrayOutputStream2;
                inputStream = pushbackInputStream;
                throw e;
            } catch (Throwable th14) {
                th = th14;
                pushbackInputStream = null;
                byteArrayOutputStream = byteArrayOutputStream2;
                inputStream = pushbackInputStream;
                if (byteArrayOutputStream != null) {
                }
                if (inputStream2 != null) {
                }
                if (pushbackInputStream != null) {
                }
                if (inputStream != null) {
                }
                if (httpURLConnection == null) {
                }
            }
        } catch (IOException e4) {
            e = e4;
            inputStream = null;
            inputStream2 = null;
            pushbackInputStream = null;
        } catch (Throwable th15) {
            th = th15;
            inputStream = null;
            inputStream2 = null;
            pushbackInputStream = null;
        }
    }

    final aqw a(String str, Map<String, String> map, byte[] bArr) throws AMapCoreException {
        try {
            HttpURLConnection a = a(str, map, true);
            if (bArr != null && bArr.length > 0) {
                DataOutputStream dataOutputStream = new DataOutputStream(a.getOutputStream());
                dataOutputStream.write(bArr);
                dataOutputStream.close();
            }
            return e(a);
        } catch (asq e) {
            atb.b(e, "HttpUrlUtil", "makePostReqeust");
            throw e;
        } catch (InterruptedIOException unused) {
            throw new AMapCoreException("未知的错误");
        } catch (ConnectException e2) {
            e2.printStackTrace();
            throw new AMapCoreException("http连接失败 - ConnectionException");
        } catch (MalformedURLException e3) {
            e3.printStackTrace();
            throw new AMapCoreException("url异常 - MalformedURLException");
        } catch (SocketException e4) {
            e4.printStackTrace();
            throw new AMapCoreException("socket 连接异常 - SocketException");
        } catch (SocketTimeoutException e5) {
            e5.printStackTrace();
            throw new AMapCoreException("socket 连接超时 - SocketTimeoutException");
        } catch (UnknownHostException e6) {
            e6.printStackTrace();
            throw new AMapCoreException("未知主机 - UnKnowHostException");
        } catch (IOException e7) {
            e7.printStackTrace();
            throw new AMapCoreException("IO 操作异常 - IOException");
        } catch (Throwable th) {
            atb.b(th, "HttpUrlUtil", "makePostReqeust");
            throw new AMapCoreException("未知的错误");
        }
    }

    final void a(long j) {
        this.i = j;
    }

    final void a(String str, Map<String, String> map, Map<String, String> map2, aqs.a aVar) {
        Throwable th;
        HttpURLConnection httpURLConnection;
        InputStream inputStream;
        int read;
        if (aVar == null) {
            return;
        }
        InputStream inputStream2 = null;
        try {
            try {
                String a = a(map2);
                StringBuffer stringBuffer = new StringBuffer();
                stringBuffer.append(str);
                if (a != null) {
                    stringBuffer.append("?");
                    stringBuffer.append(a);
                }
                httpURLConnection = a(stringBuffer.toString(), map, false);
                try {
                    try {
                        httpURLConnection.setRequestProperty("RANGE", "bytes=" + this.i + "-");
                        httpURLConnection.connect();
                        int responseCode = httpURLConnection.getResponseCode();
                        boolean z = true;
                        boolean z2 = responseCode != 200;
                        if (responseCode == 206) {
                            z = false;
                        }
                        if (z2 & z) {
                            new AMapCoreException("网络异常原因：" + httpURLConnection.getResponseMessage() + " 网络异常状态码：" + responseCode);
                            aVar.c();
                        }
                        inputStream = httpURLConnection.getInputStream();
                    } catch (Throwable unused) {
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
                try {
                    byte[] bArr = new byte[1024];
                    while (!Thread.interrupted() && (read = inputStream.read(bArr, 0, 1024)) > 0 && (this.h == -1 || this.i < this.h)) {
                        if (read == 1024) {
                            aVar.d(bArr, this.i);
                        } else {
                            byte[] bArr2 = new byte[read];
                            System.arraycopy(bArr, 0, bArr2, 0, read);
                            aVar.d(bArr2, this.i);
                        }
                        this.i += read;
                    }
                    aVar.b();
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th3) {
                            atb.b(th3, "HttpUrlUtil", "makeDownloadGetRequest");
                        }
                    }
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                } catch (Throwable unused2) {
                    inputStream2 = inputStream;
                    aVar.c();
                    if (inputStream2 != null) {
                        try {
                            inputStream2.close();
                        } catch (Throwable th4) {
                            atb.b(th4, "HttpUrlUtil", "makeDownloadGetRequest");
                        }
                    }
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                }
            } catch (Throwable th5) {
                atb.b(th5, "HttpUrlUtil", "makeDownloadGetRequest");
            }
        } catch (Throwable th6) {
            th = th6;
            httpURLConnection = null;
        }
    }

    final void b(long j) {
        this.h = j;
    }
}
