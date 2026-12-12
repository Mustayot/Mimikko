package com.tencent.bugly.proguard;

import android.content.Context;
import android.os.Process;
import android.os.SystemClock;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.mimikko.servant.utils.ResumeUtils;
import com.tencent.bugly.BuglyStrategy;
import com.umeng.socialize.common.SocializeConstants;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URL;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Random;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class ai {
    private static ai c;
    protected Context a;
    public Map<String, String> b = null;

    protected boolean a(int i) {
        return i == 301 || i == 302 || i == 303 || i == 307;
    }

    private ai(Context context) {
        this.a = context;
    }

    public static ai a(Context context) {
        if (c == null) {
            c = new ai(context);
        }
        return c;
    }

    /* JADX WARN: Code restructure failed: missing block: B:54:0x015a, code lost:
    
        if (com.tencent.bugly.proguard.an.a(r4) != false) goto L92;
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x015c, code lost:
    
        r4.printStackTrace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x017a, code lost:
    
        if (com.tencent.bugly.proguard.an.a(r4) != false) goto L92;
     */
    /* JADX WARN: Removed duplicated region for block: B:60:0x016d A[Catch: all -> 0x0162, TRY_LEAVE, TryCatch #2 {all -> 0x0162, blocks: (B:24:0x009d, B:26:0x00a5, B:29:0x00b6, B:39:0x00b4, B:40:0x00c9, B:68:0x00cf, B:85:0x00d7, B:72:0x0104, B:75:0x0111, B:44:0x0129, B:47:0x014d, B:58:0x0167, B:60:0x016d), top: B:23:0x009d }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public byte[] a(String str, byte[] bArr, al alVar, Map<String, String> map) {
        int i;
        int i2;
        Throwable th;
        int responseCode;
        byte[] bArr2 = null;
        int i3 = 0;
        if (str == null) {
            an.e("Failed for no URL.", new Object[0]);
            return null;
        }
        long length = bArr == null ? 0L : bArr.length;
        an.c("request: %s, send: %d (pid=%d | tid=%d)", str, Long.valueOf(length), Integer.valueOf(Process.myPid()), Integer.valueOf(Process.myTid()));
        String str2 = str;
        int i4 = 0;
        int i5 = 0;
        boolean z = false;
        for (int i6 = 1; i4 < i6 && i5 < i6; i6 = 1) {
            if (z) {
                i = i4;
                z = false;
            } else {
                int i7 = i4 + 1;
                if (i7 > i6) {
                    an.c("try time: " + i7, new Object[i3]);
                    SystemClock.sleep(((long) new Random(System.currentTimeMillis()).nextInt(10000)) + ResumeUtils.dka);
                }
                i = i7;
            }
            String f = com.tencent.bugly.crashreport.common.info.b.f(this.a);
            if (f == null) {
                an.d("Failed to request for network not avail", new Object[i3]);
                i4 = i;
            } else {
                alVar.a(str2, length, f);
                HttpURLConnection a = a(str2, bArr, f, map);
                if (a != null) {
                    try {
                        try {
                            responseCode = a.getResponseCode();
                        } finally {
                        }
                    } catch (IOException e) {
                        e = e;
                        i2 = i;
                    }
                    if (responseCode == 200) {
                        this.b = b(a);
                        byte[] a2 = a(a);
                        alVar.a(a2 == null ? 0L : a2.length);
                        try {
                            a.disconnect();
                        } catch (Throwable th2) {
                            if (!an.a(th2)) {
                                th2.printStackTrace();
                            }
                        }
                        return a2;
                    }
                    if (a(responseCode)) {
                        try {
                            String headerField = a.getHeaderField(HttpHeaders.LOCATION);
                            if (headerField == null) {
                                try {
                                    an.e("Failed to redirect: %d" + responseCode, new Object[0]);
                                    try {
                                        a.disconnect();
                                        return null;
                                    } catch (Throwable th3) {
                                        if (an.a(th3)) {
                                            return null;
                                        }
                                        th3.printStackTrace();
                                        return null;
                                    }
                                } catch (IOException e2) {
                                    e = e2;
                                    i2 = i;
                                    z = true;
                                    if (!an.a(e)) {
                                    }
                                    try {
                                        a.disconnect();
                                    } catch (Throwable th4) {
                                        th = th4;
                                    }
                                    i4 = i2;
                                    bArr2 = null;
                                    i3 = 0;
                                }
                            } else {
                                i5++;
                                try {
                                    Object[] objArr = new Object[2];
                                    objArr[0] = Integer.valueOf(responseCode);
                                    try {
                                        objArr[1] = headerField;
                                        an.c("redirect code: %d ,to:%s", objArr);
                                        str2 = headerField;
                                        i2 = 0;
                                        z = true;
                                    } catch (IOException e3) {
                                        e = e3;
                                        str2 = headerField;
                                        i2 = 0;
                                        z = true;
                                        if (!an.a(e)) {
                                            e.printStackTrace();
                                        }
                                        a.disconnect();
                                        i4 = i2;
                                        bArr2 = null;
                                        i3 = 0;
                                    }
                                } catch (IOException e4) {
                                    e = e4;
                                }
                            }
                        } catch (IOException e5) {
                            e = e5;
                        }
                    } else {
                        i2 = i;
                    }
                    try {
                        an.d("response code " + responseCode, new Object[0]);
                        long contentLength = (long) a.getContentLength();
                        if (contentLength < 0) {
                            contentLength = 0;
                        }
                        alVar.a(contentLength);
                        try {
                            a.disconnect();
                        } catch (Throwable th5) {
                            th = th5;
                        }
                    } catch (IOException e6) {
                        e = e6;
                        if (!an.a(e)) {
                        }
                        a.disconnect();
                        i4 = i2;
                        bArr2 = null;
                        i3 = 0;
                    }
                    i4 = i2;
                } else {
                    an.c("Failed to execute post.", new Object[0]);
                    alVar.a(0L);
                    i4 = i;
                }
                bArr2 = null;
                i3 = 0;
            }
        }
        return bArr2;
    }

    private Map<String, String> b(HttpURLConnection httpURLConnection) {
        HashMap hashMap = new HashMap();
        Map<String, List<String>> headerFields = httpURLConnection.getHeaderFields();
        if (headerFields == null || headerFields.size() == 0) {
            return null;
        }
        for (String str : headerFields.keySet()) {
            List<String> list = headerFields.get(str);
            if (list.size() >= 1) {
                hashMap.put(str, list.get(0));
            }
        }
        return hashMap;
    }

    /* JADX WARN: Removed duplicated region for block: B:36:0x004f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected byte[] a(HttpURLConnection httpURLConnection) {
        BufferedInputStream bufferedInputStream;
        if (httpURLConnection == null) {
            return null;
        }
        try {
            bufferedInputStream = new BufferedInputStream(httpURLConnection.getInputStream());
            try {
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    byte[] bArr = new byte[1024];
                    while (true) {
                        int read = bufferedInputStream.read(bArr);
                        if (read <= 0) {
                            break;
                        }
                        byteArrayOutputStream.write(bArr, 0, read);
                    }
                    byteArrayOutputStream.flush();
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    try {
                        bufferedInputStream.close();
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                    return byteArray;
                } catch (Throwable th2) {
                    th = th2;
                    if (!an.a(th)) {
                        th.printStackTrace();
                    }
                    if (bufferedInputStream != null) {
                        try {
                            bufferedInputStream.close();
                        } catch (Throwable th3) {
                            th3.printStackTrace();
                        }
                    }
                    return null;
                }
            } catch (Throwable th4) {
                th = th4;
                if (bufferedInputStream != null) {
                    try {
                        bufferedInputStream.close();
                    } catch (Throwable th5) {
                        th5.printStackTrace();
                    }
                }
                throw th;
            }
        } catch (Throwable th6) {
            th = th6;
            bufferedInputStream = null;
        }
    }

    protected HttpURLConnection a(String str, byte[] bArr, String str2, Map<String, String> map) {
        if (str == null) {
            an.e("destUrl is null.", new Object[0]);
            return null;
        }
        HttpURLConnection a = a(str2, str);
        if (a == null) {
            an.e("Failed to get HttpURLConnection object.", new Object[0]);
            return null;
        }
        try {
            a.setRequestProperty("wup_version", SocializeConstants.PROTOCOL_VERSON);
            if (map != null && map.size() > 0) {
                for (Map.Entry<String, String> entry : map.entrySet()) {
                    a.setRequestProperty(entry.getKey(), URLEncoder.encode(entry.getValue(), "utf-8"));
                }
            }
            a.setRequestProperty("A37", URLEncoder.encode(str2, "utf-8"));
            a.setRequestProperty("A38", URLEncoder.encode(str2, "utf-8"));
            OutputStream outputStream = a.getOutputStream();
            if (bArr == null) {
                outputStream.write(0);
            } else {
                outputStream.write(bArr);
            }
            return a;
        } catch (Throwable th) {
            if (!an.a(th)) {
                th.printStackTrace();
            }
            an.e("Failed to upload, please check your network.", new Object[0]);
            return null;
        }
    }

    protected HttpURLConnection a(String str, String str2) {
        HttpURLConnection httpURLConnection;
        try {
            URL url = new URL(str2);
            if (str != null && str.toLowerCase(Locale.US).contains("wap")) {
                httpURLConnection = (HttpURLConnection) url.openConnection(new Proxy(Proxy.Type.HTTP, new InetSocketAddress(System.getProperty("http.proxyHost"), Integer.parseInt(System.getProperty("http.proxyPort")))));
            } else {
                httpURLConnection = (HttpURLConnection) url.openConnection();
            }
            httpURLConnection.setConnectTimeout(BuglyStrategy.a.MAX_USERDATA_VALUE_LENGTH);
            httpURLConnection.setReadTimeout(10000);
            httpURLConnection.setDoOutput(true);
            httpURLConnection.setDoInput(true);
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setUseCaches(false);
            httpURLConnection.setInstanceFollowRedirects(false);
            return httpURLConnection;
        } catch (Throwable th) {
            if (an.a(th)) {
                return null;
            }
            th.printStackTrace();
            return null;
        }
    }
}
