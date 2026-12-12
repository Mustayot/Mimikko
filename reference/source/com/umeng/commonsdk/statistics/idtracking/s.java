package com.umeng.commonsdk.statistics.idtracking;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.tencent.bugly.BuglyStrategy;
import com.umeng.commonsdk.statistics.internal.PreferenceWrapper;
import java.io.BufferedReader;
import java.io.DataOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.URL;
import java.net.URLEncoder;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSession;
import org.apache.http.conn.ssl.BrowserCompatHostnameVerifier;

/* compiled from: UUIDTracker.java */
/* loaded from: classes2.dex */
public class s extends a {
    private static final String a = "uuid";
    private static final String e = "yosuid";
    private static final String f = "23346339";
    private Context b;
    private String c;
    private String d;

    public s(Context context) {
        super("uuid");
        this.b = null;
        this.c = null;
        this.d = null;
        this.b = context;
        this.c = null;
        this.d = null;
    }

    @Override // com.umeng.commonsdk.statistics.idtracking.a
    public String f() {
        SharedPreferences sharedPreferences;
        SharedPreferences.Editor edit;
        try {
            if (TextUtils.isEmpty(a("ro.yunos.version", "")) || this.b == null || (sharedPreferences = PreferenceWrapper.getDefault(this.b)) == null) {
                return null;
            }
            String string = sharedPreferences.getString(e, "");
            if (!TextUtils.isEmpty(string)) {
                return string;
            }
            this.d = b(f);
            if (!TextUtils.isEmpty(this.d) && this.b != null && sharedPreferences != null && (edit = sharedPreferences.edit()) != null) {
                edit.putString(e, this.d).commit();
            }
            return this.d;
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(9:17|18|19|(13:38|39|41|42|43|44|(2:45|(1:47)(1:48))|49|50|22|23|(2:32|33)|(2:28|29))|21|22|23|(0)|(0)) */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x00f6, code lost:
    
        if (r0 != null) goto L73;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x012d, code lost:
    
        r0.disconnect();
     */
    /* JADX WARN: Code restructure failed: missing block: B:82:0x012b, code lost:
    
        if (r0 == null) goto L74;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:28:0x00f1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00ea A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0121  */
    /* JADX WARN: Removed duplicated region for block: B:61:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:62:0x011a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0113 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:70:0x010c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v18 */
    /* JADX WARN: Type inference failed for: r3v19 */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.io.BufferedReader] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private String b(String str) {
        HttpsURLConnection httpsURLConnection;
        InputStream inputStream;
        Throwable th;
        HttpsURLConnection httpsURLConnection2;
        InputStream inputStream2;
        ?? r3;
        InputStream inputStream3;
        BufferedReader bufferedReader;
        BufferedReader bufferedReader2;
        this.d = a("ro.yunos.openuuid", "");
        if (!TextUtils.isEmpty(this.d)) {
            return this.d;
        }
        this.c = a("ro.aliyun.clouduuid", "");
        if (TextUtils.isEmpty(this.c)) {
            this.c = a("ro.sys.aliyun.clouduuid", "");
        }
        if (!TextUtils.isEmpty(this.c)) {
            DataOutputStream dataOutputStream = null;
            InputStream inputStream4 = null;
            r7 = null;
            dataOutputStream = null;
            DataOutputStream dataOutputStream2 = null;
            try {
                httpsURLConnection2 = (HttpsURLConnection) new URL("https://cmnsguider.yunos.com:443/genDeviceToken").openConnection();
                try {
                    httpsURLConnection2.setConnectTimeout(BuglyStrategy.a.MAX_USERDATA_VALUE_LENGTH);
                    httpsURLConnection2.setReadTimeout(BuglyStrategy.a.MAX_USERDATA_VALUE_LENGTH);
                    httpsURLConnection2.setRequestMethod("POST");
                    httpsURLConnection2.setDoInput(true);
                    httpsURLConnection2.setDoOutput(true);
                    httpsURLConnection2.setUseCaches(false);
                    httpsURLConnection2.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
                    httpsURLConnection2.setHostnameVerifier(new HostnameVerifier() { // from class: com.umeng.commonsdk.statistics.idtracking.s.1
                        @Override // javax.net.ssl.HostnameVerifier
                        public boolean verify(String str2, SSLSession sSLSession) {
                            return new BrowserCompatHostnameVerifier().verify("cmnsguider.yunos.com", sSLSession);
                        }
                    });
                    String str2 = "appKey=" + URLEncoder.encode("23338940", "UTF-8") + "&uuid=" + URLEncoder.encode("FC1FE84794417B1BEF276234F6FB4E63", "UTF-8");
                    DataOutputStream dataOutputStream3 = new DataOutputStream(httpsURLConnection2.getOutputStream());
                    try {
                        try {
                            dataOutputStream3.writeBytes(str2);
                            dataOutputStream3.flush();
                            if (httpsURLConnection2.getResponseCode() == 200) {
                                try {
                                    InputStream inputStream5 = httpsURLConnection2.getInputStream();
                                    try {
                                        bufferedReader = new BufferedReader(new InputStreamReader(inputStream5));
                                        try {
                                            StringBuffer stringBuffer = new StringBuffer();
                                            while (true) {
                                                String readLine = bufferedReader.readLine();
                                                if (readLine == null) {
                                                    break;
                                                }
                                                stringBuffer.append(readLine);
                                            }
                                            this.d = stringBuffer.toString();
                                        } catch (Exception unused) {
                                        } catch (Throwable th2) {
                                            th = th2;
                                            dataOutputStream = dataOutputStream3;
                                            httpsURLConnection = httpsURLConnection2;
                                            inputStream2 = inputStream5;
                                            r3 = bufferedReader;
                                            if (dataOutputStream != null) {
                                            }
                                            if (r3 != 0) {
                                            }
                                            if (inputStream2 != null) {
                                            }
                                            if (httpsURLConnection != null) {
                                            }
                                        }
                                    } catch (Exception unused2) {
                                        bufferedReader = null;
                                    } catch (Throwable th3) {
                                        r3 = 0;
                                        dataOutputStream = dataOutputStream3;
                                        httpsURLConnection = httpsURLConnection2;
                                        inputStream2 = inputStream5;
                                        th = th3;
                                    }
                                    inputStream4 = inputStream5;
                                    bufferedReader2 = bufferedReader;
                                } catch (Exception unused3) {
                                }
                                dataOutputStream3.close();
                                if (bufferedReader2 != null) {
                                    try {
                                        bufferedReader2.close();
                                    } catch (Exception unused4) {
                                    }
                                }
                                if (inputStream4 != null) {
                                    try {
                                        inputStream4.close();
                                    } catch (Exception unused5) {
                                    }
                                }
                            }
                            bufferedReader2 = null;
                            dataOutputStream3.close();
                            if (bufferedReader2 != null) {
                            }
                            if (inputStream4 != null) {
                            }
                        } catch (Exception unused6) {
                            dataOutputStream2 = dataOutputStream3;
                            if (dataOutputStream2 != null) {
                                try {
                                    dataOutputStream2.close();
                                } catch (Exception unused7) {
                                }
                            }
                        }
                    } catch (Throwable th4) {
                        th = th4;
                        inputStream3 = null;
                        dataOutputStream = dataOutputStream3;
                        httpsURLConnection = httpsURLConnection2;
                        inputStream = inputStream3;
                        inputStream2 = inputStream;
                        r3 = inputStream;
                        if (dataOutputStream != null) {
                            try {
                                dataOutputStream.close();
                            } catch (Exception unused8) {
                            }
                        }
                        if (r3 != 0) {
                            try {
                                r3.close();
                            } catch (Exception unused9) {
                            }
                        }
                        if (inputStream2 != null) {
                            try {
                                inputStream2.close();
                            } catch (Exception unused10) {
                            }
                        }
                        if (httpsURLConnection != null) {
                            throw th;
                        }
                        httpsURLConnection.disconnect();
                        throw th;
                    }
                } catch (Exception unused11) {
                } catch (Throwable th5) {
                    th = th5;
                    inputStream3 = null;
                }
            } catch (Exception unused12) {
                httpsURLConnection2 = null;
            } catch (Throwable th6) {
                httpsURLConnection = null;
                inputStream = null;
                th = th6;
            }
        }
        return this.d;
    }

    public static String a(String str, String str2) {
        try {
            return (String) Class.forName("android.os.SystemProperties").getMethod("get", String.class, String.class).invoke(null, str, str2);
        } catch (Exception unused) {
            return str2;
        }
    }
}
