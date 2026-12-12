package com.tencent.mm.opensdk.diffdev.a;

import com.tencent.mm.opensdk.utils.Log;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.URL;

/* loaded from: classes2.dex */
public final class e {
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:100:0x00f1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:104:0x00ea A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:108:0x00e3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:117:0x0164 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:123:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:124:0x015d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:128:0x0156 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:62:0x014f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0148 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:70:0x0141 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:81:0x0120 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:85:0x0119 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:89:0x0112 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r2v0, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r2v10, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r2v11, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r2v18 */
    /* JADX WARN: Type inference failed for: r2v20 */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v24 */
    /* JADX WARN: Type inference failed for: r2v26 */
    /* JADX WARN: Type inference failed for: r2v27 */
    /* JADX WARN: Type inference failed for: r2v28 */
    /* JADX WARN: Type inference failed for: r2v29 */
    /* JADX WARN: Type inference failed for: r2v30 */
    /* JADX WARN: Type inference failed for: r2v31 */
    /* JADX WARN: Type inference failed for: r2v32 */
    /* JADX WARN: Type inference failed for: r2v33 */
    /* JADX WARN: Type inference failed for: r2v9, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r8v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r8v15, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r8v2, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r8v28 */
    /* JADX WARN: Type inference failed for: r8v3 */
    /* JADX WARN: Type inference failed for: r8v7 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static byte[] a(String str) {
        ByteArrayOutputStream byteArrayOutputStream;
        ?? r2;
        ByteArrayOutputStream byteArrayOutputStream2;
        HttpURLConnection httpURLConnection;
        ByteArrayOutputStream byteArrayOutputStream3;
        HttpURLConnection httpURLConnection2;
        ByteArrayOutputStream byteArrayOutputStream4;
        HttpURLConnection httpURLConnection3;
        ByteArrayOutputStream byteArrayOutputStream5;
        ByteArrayOutputStream byteArrayOutputStream6;
        ByteArrayOutputStream byteArrayOutputStream7;
        ByteArrayOutputStream byteArrayOutputStream8;
        HttpURLConnection httpURLConnection4;
        ?? r22;
        HttpURLConnection httpURLConnection5;
        ?? r23;
        HttpURLConnection httpURLConnection6;
        ?? r24;
        ByteArrayOutputStream byteArrayOutputStream9;
        if (str != 0) {
            try {
                if (str.length() != 0) {
                    try {
                        str = (HttpURLConnection) new URL(str).openConnection();
                    } catch (MalformedURLException e) {
                        e = e;
                        httpURLConnection3 = null;
                        byteArrayOutputStream5 = null;
                    } catch (IOException e2) {
                        e = e2;
                        httpURLConnection2 = null;
                        byteArrayOutputStream4 = null;
                    } catch (Exception e3) {
                        e = e3;
                        httpURLConnection = null;
                        byteArrayOutputStream3 = null;
                    } catch (Throwable th) {
                        th = th;
                        str = 0;
                        byteArrayOutputStream2 = null;
                    }
                    try {
                        if (str == 0) {
                            Log.e("MicroMsg.SDK.NetUtil", "open connection failed.");
                            if (str != 0) {
                                try {
                                    str.disconnect();
                                } catch (Throwable unused) {
                                }
                            }
                            return null;
                        }
                        str.setRequestMethod("GET");
                        str.setConnectTimeout(60000);
                        str.setReadTimeout(60000);
                        if (str.getResponseCode() >= 300) {
                            Log.e("MicroMsg.SDK.NetUtil", "httpURLConnectionGet 300");
                            if (str != 0) {
                                try {
                                    str.disconnect();
                                } catch (Throwable unused2) {
                                }
                            }
                            return null;
                        }
                        InputStream inputStream = str.getInputStream();
                        try {
                            byteArrayOutputStream9 = new ByteArrayOutputStream();
                        } catch (MalformedURLException e4) {
                            byteArrayOutputStream8 = null;
                            r24 = inputStream;
                            e = e4;
                            httpURLConnection6 = str;
                        } catch (IOException e5) {
                            byteArrayOutputStream7 = null;
                            r23 = inputStream;
                            e = e5;
                            httpURLConnection5 = str;
                        } catch (Exception e6) {
                            byteArrayOutputStream6 = null;
                            r22 = inputStream;
                            e = e6;
                            httpURLConnection4 = str;
                        } catch (Throwable th2) {
                            byteArrayOutputStream = null;
                            r2 = inputStream;
                            th = th2;
                        }
                        try {
                            byte[] bArr = new byte[1024];
                            while (true) {
                                int read = inputStream.read(bArr);
                                if (read == -1) {
                                    break;
                                }
                                byteArrayOutputStream9.write(bArr, 0, read);
                            }
                            byte[] byteArray = byteArrayOutputStream9.toByteArray();
                            Log.d("MicroMsg.SDK.NetUtil", "httpGet end");
                            if (str != 0) {
                                try {
                                    str.disconnect();
                                } catch (Throwable unused3) {
                                }
                            }
                            if (inputStream != null) {
                                try {
                                    inputStream.close();
                                } catch (Throwable unused4) {
                                }
                            }
                            try {
                                byteArrayOutputStream9.close();
                            } catch (Throwable unused5) {
                            }
                            return byteArray;
                        } catch (MalformedURLException e7) {
                            r24 = inputStream;
                            e = e7;
                            byteArrayOutputStream8 = byteArrayOutputStream9;
                            httpURLConnection6 = str;
                            Log.e("MicroMsg.SDK.NetUtil", "httpGet ex:" + e.getMessage());
                            if (httpURLConnection6 != null) {
                            }
                            if (r24 != 0) {
                            }
                            if (byteArrayOutputStream8 != null) {
                            }
                            return null;
                        } catch (IOException e8) {
                            r23 = inputStream;
                            e = e8;
                            byteArrayOutputStream7 = byteArrayOutputStream9;
                            httpURLConnection5 = str;
                            Log.e("MicroMsg.SDK.NetUtil", "httpGet ex:" + e.getMessage());
                            if (httpURLConnection5 != null) {
                            }
                            if (r23 != 0) {
                            }
                            if (byteArrayOutputStream7 != null) {
                            }
                            return null;
                        } catch (Exception e9) {
                            r22 = inputStream;
                            e = e9;
                            byteArrayOutputStream6 = byteArrayOutputStream9;
                            httpURLConnection4 = str;
                            Log.e("MicroMsg.SDK.NetUtil", "httpGet ex:" + e.getMessage());
                            if (httpURLConnection4 != null) {
                            }
                            if (r22 != 0) {
                            }
                            if (byteArrayOutputStream6 != null) {
                            }
                            return null;
                        } catch (Throwable th3) {
                            byteArrayOutputStream = byteArrayOutputStream9;
                            r2 = inputStream;
                            th = th3;
                            if (str != 0) {
                            }
                            if (r2 != 0) {
                            }
                            if (byteArrayOutputStream != null) {
                            }
                        }
                    } catch (MalformedURLException e10) {
                        e = e10;
                        byteArrayOutputStream5 = null;
                        httpURLConnection3 = str;
                        byteArrayOutputStream8 = byteArrayOutputStream5;
                        r24 = byteArrayOutputStream5;
                        httpURLConnection6 = httpURLConnection3;
                        Log.e("MicroMsg.SDK.NetUtil", "httpGet ex:" + e.getMessage());
                        if (httpURLConnection6 != null) {
                            try {
                                httpURLConnection6.disconnect();
                            } catch (Throwable unused6) {
                            }
                        }
                        if (r24 != 0) {
                            try {
                                r24.close();
                            } catch (Throwable unused7) {
                            }
                        }
                        if (byteArrayOutputStream8 != null) {
                            try {
                                byteArrayOutputStream8.close();
                            } catch (Throwable unused8) {
                            }
                        }
                        return null;
                    } catch (IOException e11) {
                        e = e11;
                        byteArrayOutputStream4 = null;
                        httpURLConnection2 = str;
                        byteArrayOutputStream7 = byteArrayOutputStream4;
                        r23 = byteArrayOutputStream4;
                        httpURLConnection5 = httpURLConnection2;
                        Log.e("MicroMsg.SDK.NetUtil", "httpGet ex:" + e.getMessage());
                        if (httpURLConnection5 != null) {
                            try {
                                httpURLConnection5.disconnect();
                            } catch (Throwable unused9) {
                            }
                        }
                        if (r23 != 0) {
                            try {
                                r23.close();
                            } catch (Throwable unused10) {
                            }
                        }
                        if (byteArrayOutputStream7 != null) {
                            try {
                                byteArrayOutputStream7.close();
                            } catch (Throwable unused11) {
                            }
                        }
                        return null;
                    } catch (Exception e12) {
                        e = e12;
                        byteArrayOutputStream3 = null;
                        httpURLConnection = str;
                        byteArrayOutputStream6 = byteArrayOutputStream3;
                        r22 = byteArrayOutputStream3;
                        httpURLConnection4 = httpURLConnection;
                        Log.e("MicroMsg.SDK.NetUtil", "httpGet ex:" + e.getMessage());
                        if (httpURLConnection4 != null) {
                            try {
                                httpURLConnection4.disconnect();
                            } catch (Throwable unused12) {
                            }
                        }
                        if (r22 != 0) {
                            try {
                                r22.close();
                            } catch (Throwable unused13) {
                            }
                        }
                        if (byteArrayOutputStream6 != null) {
                            try {
                                byteArrayOutputStream6.close();
                            } catch (Throwable unused14) {
                            }
                        }
                        return null;
                    } catch (Throwable th4) {
                        th = th4;
                        byteArrayOutputStream2 = null;
                        str = str;
                        byteArrayOutputStream = byteArrayOutputStream2;
                        r2 = byteArrayOutputStream2;
                        if (str != 0) {
                            try {
                                str.disconnect();
                            } catch (Throwable unused15) {
                            }
                        }
                        if (r2 != 0) {
                            try {
                                r2.close();
                            } catch (Throwable unused16) {
                            }
                        }
                        if (byteArrayOutputStream != null) {
                            throw th;
                        }
                        try {
                            byteArrayOutputStream.close();
                            throw th;
                        } catch (Throwable unused17) {
                            throw th;
                        }
                    }
                }
            } catch (Throwable th5) {
                th = th5;
            }
        }
        Log.e("MicroMsg.SDK.NetUtil", "httpGet, url is null");
        return null;
    }
}
