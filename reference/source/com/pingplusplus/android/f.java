package com.pingplusplus.android;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.AsyncTask;
import android.os.Build;
import android.provider.Settings;
import android.support.v4.app.ActivityCompat;
import android.telephony.TelephonyManager;
import com.pingplusplus.android.crypto.CryptoUtils;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.URL;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Scanner;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class f {
    private static Context e;
    String a;
    String b;
    String c;
    String d;

    private class b {
        String a;
        Object b;
        String c;
        Map<String, String> d;
        com.pingplusplus.android.c e;

        public b(f fVar, String str, Object obj, String str2, Map<String, String> map, com.pingplusplus.android.c cVar) {
            this.a = str;
            this.b = obj;
            this.c = str2;
            this.d = map;
            this.e = cVar;
        }
    }

    private class c extends AsyncTask<b, Void, e> {
        private c(f fVar) {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public e doInBackground(b... bVarArr) {
            return f.a(bVarArr[0]);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(e eVar) {
            if (eVar == null) {
                PingppLog.d("response is null");
                return;
            }
            PingppLog.a("status code: " + eVar.a);
            PingppLog.a(eVar.b);
            com.pingplusplus.android.c cVar = eVar.c;
            if (cVar != null) {
                cVar.a(eVar);
            }
        }
    }

    private static class d {
        private static final f a = new f(f.e);
    }

    public f(Context context) {
        if (context != null) {
            a(context);
        }
    }

    public static e a(b bVar) {
        URL url;
        HttpURLConnection httpURLConnection;
        OutputStream outputStream;
        String str = bVar.a;
        Object obj = bVar.b;
        String str2 = bVar.c;
        Map<String, String> map = bVar.d;
        try {
            url = new URL(str);
        } catch (MalformedURLException e2) {
            PingppLog.a(e2);
            url = null;
        }
        if (url == null) {
            return null;
        }
        try {
            httpURLConnection = url.getProtocol().equals(com.alipay.sdk.cons.b.a) ? (HttpsURLConnection) url.openConnection() : (HttpURLConnection) url.openConnection();
        } catch (IOException e3) {
            PingppLog.a(e3);
            httpURLConnection = null;
        }
        if (httpURLConnection == null) {
            return null;
        }
        httpURLConnection.setConnectTimeout(5000);
        httpURLConnection.setReadTimeout(5000);
        httpURLConnection.setUseCaches(false);
        for (Map.Entry<String, String> entry : c().entrySet()) {
            httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
        }
        if (map != null) {
            for (Map.Entry<String, String> entry2 : map.entrySet()) {
                httpURLConnection.setRequestProperty(entry2.getKey(), entry2.getValue());
            }
        }
        try {
            httpURLConnection.setRequestMethod(str2);
            if (str2.equals("POST")) {
                httpURLConnection.setDoOutput(true);
                httpURLConnection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
                String jSONObject = obj instanceof String ? (String) obj : obj instanceof Map ? new JSONObject((Map) obj).toString() : obj instanceof List ? new JSONArray((Collection) obj).toString() : "{}";
                try {
                    outputStream = httpURLConnection.getOutputStream();
                    try {
                        outputStream.write(jSONObject.getBytes("UTF-8"));
                        if (outputStream != null) {
                            outputStream.close();
                        }
                    } catch (Throwable th) {
                        th = th;
                        if (outputStream != null) {
                            outputStream.close();
                        }
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    outputStream = null;
                }
            }
            int responseCode = httpURLConnection.getResponseCode();
            return new e(responseCode, a((responseCode < 200 || responseCode >= 300) ? httpURLConnection.getErrorStream() : httpURLConnection.getInputStream()), httpURLConnection.getHeaderFields(), bVar.e);
        } catch (IOException e4) {
            PingppLog.a(e4);
            return null;
        } finally {
            httpURLConnection.disconnect();
        }
    }

    private static String a(InputStream inputStream) {
        String next = new Scanner(inputStream, "UTF-8").useDelimiter("\\A").next();
        inputStream.close();
        return next;
    }

    public static String a(String str) {
        try {
            byte[] digest = MessageDigest.getInstance("MD5").digest(str.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b2 : digest) {
                int i = b2 & com.liulishuo.filedownloader.model.b.bAr;
                if (i < 16) {
                    sb.append("0");
                }
                sb.append(Integer.toHexString(i));
            }
            return sb.toString();
        } catch (UnsupportedEncodingException e2) {
            PingppLog.a(e2);
            return null;
        } catch (NoSuchAlgorithmException e3) {
            PingppLog.a(e3);
            return null;
        }
    }

    public static boolean a(Context context, String str) {
        PackageInfo packageInfo;
        try {
            packageInfo = context.getPackageManager().getPackageInfo(str, 0);
        } catch (PackageManager.NameNotFoundException e2) {
            PingppLog.a(e2);
            packageInfo = null;
        }
        return packageInfo != null;
    }

    public static f b(Context context) {
        f fVar = d.a;
        if (e == null) {
            e = context.getApplicationContext();
            fVar.a(e);
        }
        return fVar;
    }

    private static Map<String, String> c() {
        HashMap hashMap = new HashMap();
        HashMap hashMap2 = new HashMap();
        hashMap2.put("bindings_version", Pingpp.VERSION);
        hashMap2.put("lang", "Java");
        hashMap2.put("os_version", Build.VERSION.RELEASE);
        hashMap2.put("model", Build.MODEL);
        hashMap.put("X-Pingpp-User-Agent", new JSONObject(hashMap2).toString());
        return hashMap;
    }

    public static f d() {
        return d.a;
    }

    public String a() {
        StringBuilder sb = new StringBuilder();
        if (this.a != null) {
            sb.append("6_");
            sb.append(this.a);
        }
        if (this.b != null) {
            if (sb.length() > 0) {
                sb.append("|");
            }
            sb.append("7_");
            sb.append(this.b);
        }
        if (this.c != null) {
            if (sb.length() > 0) {
                sb.append("|");
            }
            sb.append("8_");
            sb.append(this.c);
        }
        if (this.d != null) {
            if (sb.length() > 0) {
                sb.append("|");
            }
            sb.append("9_");
            sb.append(this.d);
        }
        StringBuilder sb2 = new StringBuilder();
        String randomString = CryptoUtils.getRandomString(16);
        String randomString2 = CryptoUtils.getRandomString(16);
        String encryptData = Pingpp.encryptData(randomString, randomString2, sb.toString());
        sb2.append("10_");
        sb2.append("PE_v2");
        sb2.append("$");
        sb2.append(randomString + randomString2);
        sb2.append(encryptData);
        return sb2.toString();
    }

    public void a(Context context) {
        if (ActivityCompat.checkSelfPermission(context, "android.permission.READ_PHONE_STATE") == 0) {
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            try {
                String deviceId = telephonyManager.getDeviceId();
                if (deviceId != null) {
                    this.a = deviceId;
                }
            } catch (Exception e2) {
                PingppLog.a(e2.getMessage());
            }
            try {
                String simSerialNumber = telephonyManager.getSimSerialNumber();
                if (simSerialNumber != null) {
                    this.c = simSerialNumber;
                }
            } catch (Exception e3) {
                PingppLog.a(e3.getMessage());
            }
        }
        try {
            String string = Settings.Secure.getString(context.getContentResolver(), SocializeProtocolConstants.PROTOCOL_KEY_ANDROID_ID);
            if (string != null && !"9774d56d682e549c".equals(string)) {
                this.b = string;
            }
        } catch (Exception e4) {
            PingppLog.a(e4.getMessage());
        }
        try {
            String str = Build.SERIAL;
            if (str != null) {
                this.d = str;
            }
        } catch (Exception e5) {
            PingppLog.a(e5.getMessage());
        }
    }

    public void a(String str, Object obj, Map<String, String> map) {
        a(str, obj, map, null);
    }

    public void a(String str, Object obj, Map<String, String> map, com.pingplusplus.android.c cVar) {
        new c().execute(new b(this, str, obj, "POST", map, cVar));
    }
}
