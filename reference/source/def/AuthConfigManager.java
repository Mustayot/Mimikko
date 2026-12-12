/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ass
 * 原始类名 : AuthConfigManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ass.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import com.mimikko.servant.service.filesystem.FileManagerService;
import com.umeng.socialize.common.SocializeConstants;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import com.umeng.socialize.sina.params.ShareRequestParam;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.lang.reflect.Field;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.URI;
import java.net.URLDecoder;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.cert.CertificateException;
import java.security.spec.InvalidKeySpecException;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.KeyGenerator;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import org.json.JSONException;
import org.json.JSONObject;

/* compiled from: AuthConfigManager.java */
/* loaded from: classes3.dex */
public final class AuthConfigManager {
    private static int a = -1;
    private static String b = "";

    /* compiled from: AuthConfigManager.java */
    static class R extends BinaryRequest {
        private String f;
        private Map<String, String> g;

        a(Context context, ast astVar, String str, Map<String, String> map) {
            super(context, astVar);
            this.f = str;
            this.g = map;
        }

        private Map<String, String> WK() {
            String q = asv.q(this.a);
            if (!TextUtils.isEmpty(q)) {
                q = b.b(new StringBuilder(q).reverse().toString());
            }
            HashMap hashMap = new HashMap();
            hashMap.put("authkey", this.f);
            hashMap.put("plattype", "android");
            hashMap.put("product", this.bCr.a());
            hashMap.put(ShareRequestParam.REQ_PARAM_VERSION, this.bCr.b());
            hashMap.put("output", "json");
            StringBuilder sb = new StringBuilder();
            sb.append(Build.VERSION.SDK_INT);
            hashMap.put("androidversion", sb.toString());
            hashMap.put("deviceId", q);
            if (this.g != null && !this.g.isEmpty()) {
                hashMap.putAll(this.g);
            }
            String str = null;
            if (Build.VERSION.SDK_INT >= 21) {
                try {
                    ApplicationInfo applicationInfo = this.a.getApplicationInfo();
                    Field declaredField = Class.forName(ApplicationInfo.class.getName()).getDeclaredField("primaryCpuAbi");
                    declaredField.setAccessible(true);
                    str = (String) declaredField.get(applicationInfo);
                } catch (Throwable th) {
                    atb.b(th, "ConfigManager", "getcpu");
                }
            }
            if (TextUtils.isEmpty(str)) {
                str = Build.CPU_ABI;
            }
            hashMap.put("abitype", str);
            hashMap.put(SocializeProtocolConstants.PROTOCOL_KEY_EXTEND, this.bCr.d());
            return hashMap;
        }

        @Override // def.aqr
        public final byte[] VV() {
            return null;
        }

        @Override // def.aqr
        public final byte[] VW() {
            return asy.a(asy.a(WK()));
        }

        @Override // def.aqv
        public final Map<String, String> a() {
            return null;
        }

        @Override // def.aqv
        public final String b() {
            return "https://restapi.amap.com/v3/iasdkauth";
        }

        @Override // def.aqr
        protected final String e() {
            return SocializeConstants.PROTOCOL_VERSON;
        }
    }

    /* compiled from: SDKInfo.java */
    public static class ArchTaskExecutor {
        public int a = -1;
        public JSONObject auj;
        public JSONObject bGA;
        public JSONObject bGB;
        public JSONObject bGC;
        public a bGD;
        public d bGE;
        public c bGF;
        public C0137b bGG;
        public C0137b bGH;
        public C0137b bGI;
        public JSONObject bGz;
        public JSONObject c;
        public JSONObject f;
        public JSONObject h;
        public JSONObject j;
        public JSONObject k;
        public JSONObject l;

        /* compiled from: AuthConfigManager.java */
        public static class R {
            public boolean a;
        }

        /* compiled from: AuthConfigManager.java */
        /* renamed from: def.ass$b$b, reason: collision with other inner class name */
        public static class C0137b {
            public boolean a;
            public String b;
            public String c;
            public String d;
        }

        /* compiled from: AuthConfigManager.java */
        public static class DefaultTaskExecutor {
            public String a;
            public String b;
        }

        /* compiled from: AuthConfigManager.java */
        public static class TaskExecutor {
            public String a;
            public String b;
            public String c;
        }

        public static String a() {
            String str;
            Throwable th;
            try {
                str = String.valueOf(System.currentTimeMillis());
                try {
                    int length = str.length();
                    return str.substring(0, length - 2) + "1" + str.substring(length - 1);
                } catch (Throwable th2) {
                    th = th2;
                    atb.b(th, "CInfo", "getTS");
                    return str;
                }
            } catch (Throwable th3) {
                str = null;
                th = th3;
            }
        }

        public static String a(Context context, String str, String str2) {
            try {
                return b(asr.e(context) + ":" + str.substring(0, str.length() - 3) + ":" + str2);
            } catch (Throwable th) {
                atb.b(th, "CInfo", "Scode");
                return null;
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:40:0x006b A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public static String a(String str) {
            FileInputStream fileInputStream;
            FileInputStream fileInputStream2 = null;
            try {
                if (TextUtils.isEmpty(str)) {
                    return null;
                }
                File file = new File(str);
                if (file.isFile() && file.exists()) {
                    byte[] bArr = new byte[2048];
                    MessageDigest messageDigest = MessageDigest.getInstance("MD5");
                    fileInputStream = new FileInputStream(file);
                    while (true) {
                        try {
                            try {
                                int read = fileInputStream.read(bArr);
                                if (read == -1) {
                                    break;
                                }
                                messageDigest.update(bArr, 0, read);
                            } catch (Throwable th) {
                                th = th;
                                atb.b(th, "MD5", "getMd5FromFile");
                                if (fileInputStream != null) {
                                    try {
                                        fileInputStream.close();
                                    } catch (IOException e) {
                                        atb.b(e, "MD5", "getMd5FromFile");
                                    }
                                }
                                return null;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            fileInputStream2 = fileInputStream;
                            if (fileInputStream2 != null) {
                                try {
                                    fileInputStream2.close();
                                } catch (IOException e2) {
                                    atb.b(e2, "MD5", "getMd5FromFile");
                                }
                            }
                            throw th;
                        }
                    }
                    String S = asy.S(messageDigest.digest());
                    try {
                        fileInputStream.close();
                    } catch (IOException e3) {
                        atb.b(e3, "MD5", "getMd5FromFile");
                    }
                    return S;
                }
                return null;
            } catch (Throwable th3) {
                th = th3;
                if (fileInputStream2 != null) {
                }
                throw th;
            }
        }

        public static String a(byte[] bArr) {
            return asy.S(a(bArr, "MD5"));
        }

        public static Proxy a(Context context) {
            try {
                return Build.VERSION.SDK_INT >= 11 ? a(context, new URI("http://restapi.amap.com")) : bZ(context);
            } catch (Throwable th) {
                atb.b(th, "ProxyUtil", "getProxy");
                return null;
            }
        }

        private static Proxy a(Context context, URI uri) {
            Proxy proxy;
            if (c(context)) {
                try {
                    List<Proxy> select = ProxySelector.getDefault().select(uri);
                    if (select == null || select.isEmpty() || (proxy = select.get(0)) == null) {
                        return null;
                    }
                    if (proxy.type() == Proxy.Type.DIRECT) {
                        return null;
                    }
                    return proxy;
                } catch (Throwable th) {
                    atb.b(th, "ProxyUtil", "getProxySelectorCfg");
                }
            }
            return null;
        }

        public static void a(ByteArrayOutputStream byteArrayOutputStream, String str) {
            if (TextUtils.isEmpty(str)) {
                asy.a(byteArrayOutputStream, (byte) 0, new byte[0]);
            } else {
                asy.a(byteArrayOutputStream, str.getBytes().length > 255 ? (byte) -1 : (byte) str.getBytes().length, asy.a(str));
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:29:0x00bf A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        private static byte[] a(Context context, asu asuVar) {
            ByteArrayOutputStream byteArrayOutputStream;
            Throwable th;
            byte[] a2;
            ByteArrayOutputStream byteArrayOutputStream2 = null;
            try {
                try {
                    byteArrayOutputStream = new ByteArrayOutputStream();
                    try {
                        a(byteArrayOutputStream, asuVar.a);
                        a(byteArrayOutputStream, asuVar.b);
                        a(byteArrayOutputStream, asuVar.c);
                        a(byteArrayOutputStream, asuVar.d);
                        a(byteArrayOutputStream, asuVar.e);
                        a(byteArrayOutputStream, asuVar.f);
                        a(byteArrayOutputStream, asuVar.g);
                        a(byteArrayOutputStream, asuVar.h);
                        a(byteArrayOutputStream, asuVar.i);
                        a(byteArrayOutputStream, asuVar.j);
                        a(byteArrayOutputStream, asuVar.k);
                        a(byteArrayOutputStream, asuVar.l);
                        a(byteArrayOutputStream, asuVar.m);
                        a(byteArrayOutputStream, asuVar.n);
                        a(byteArrayOutputStream, asuVar.o);
                        a(byteArrayOutputStream, asuVar.p);
                        a(byteArrayOutputStream, asuVar.q);
                        a(byteArrayOutputStream, asuVar.r);
                        a(byteArrayOutputStream, asuVar.s);
                        a(byteArrayOutputStream, asuVar.t);
                        byte[] b = asy.b(byteArrayOutputStream.toByteArray());
                        PublicKey WN = asy.WN();
                        if (b.length > 117) {
                            byte[] bArr = new byte[117];
                            System.arraycopy(b, 0, bArr, 0, 117);
                            byte[] a3 = asw.a(bArr, WN);
                            a2 = new byte[(b.length + 128) - 117];
                            System.arraycopy(a3, 0, a2, 0, 128);
                            System.arraycopy(b, 117, a2, 128, b.length - 117);
                        } else {
                            a2 = asw.a(b, WN);
                        }
                        try {
                            byteArrayOutputStream.close();
                        } catch (Throwable th2) {
                            th2.printStackTrace();
                        }
                        return a2;
                    } catch (Throwable th3) {
                        th = th3;
                        atb.b(th, "CInfo", "InitXInfo");
                        if (byteArrayOutputStream != null) {
                            try {
                                byteArrayOutputStream.close();
                            } catch (Throwable th4) {
                                th4.printStackTrace();
                            }
                        }
                        return null;
                    }
                } catch (Throwable th5) {
                    th = th5;
                    if (0 != 0) {
                        try {
                            byteArrayOutputStream2.close();
                        } catch (Throwable th6) {
                            th6.printStackTrace();
                        }
                    }
                    throw th;
                }
            } catch (Throwable th7) {
                th = th7;
                byteArrayOutputStream = null;
            }
        }

        public static byte[] a(byte[] bArr, String str) {
            try {
                MessageDigest messageDigest = MessageDigest.getInstance(str);
                messageDigest.update(bArr);
                return messageDigest.digest();
            } catch (Throwable th) {
                atb.b(th, "MD5", "getMd5Bytes1");
                return null;
            }
        }

        private static String b() {
            String str;
            try {
                str = android.net.Proxy.getDefaultHost();
            } catch (Throwable th) {
                atb.b(th, "ProxyUtil", "getDefHost");
                str = null;
            }
            return str == null ? "null" : str;
        }

        public static String b(String str) {
            if (str == null) {
                return null;
            }
            return asy.S(el(str));
        }

        public static byte[] b(Context context, byte[] bArr) throws CertificateException, InvalidKeySpecException, NoSuchAlgorithmException, NullPointerException, IOException, InvalidKeyException, NoSuchPaddingException, IllegalBlockSizeException, BadPaddingException {
            KeyGenerator keyGenerator = KeyGenerator.getInstance("AES");
            if (keyGenerator == null) {
                return null;
            }
            keyGenerator.init(256);
            byte[] encoded = keyGenerator.generateKey().getEncoded();
            PublicKey WN = asy.WN();
            if (WN == null) {
                return null;
            }
            byte[] a2 = asw.a(encoded, WN);
            byte[] a3 = asw.a(encoded, bArr);
            byte[] bArr2 = new byte[a2.length + a3.length];
            System.arraycopy(a2, 0, bArr2, 0, a2.length);
            System.arraycopy(a3, 0, bArr2, a2.length, a3.length);
            return bArr2;
        }

        /* JADX WARN: Code restructure failed: missing block: B:45:0x006f, code lost:
        
            if (r4 == (-1)) goto L58;
         */
        /* JADX WARN: Code restructure failed: missing block: B:46:0x00ad, code lost:
        
            r0 = r4;
         */
        /* JADX WARN: Code restructure failed: missing block: B:60:0x00aa, code lost:
        
            if (r4 == (-1)) goto L58;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Removed duplicated region for block: B:15:0x0164 A[Catch: Throwable -> 0x0160, TRY_LEAVE, TryCatch #6 {Throwable -> 0x0160, blocks: (B:23:0x0156, B:15:0x0164), top: B:22:0x0156 }] */
        /* JADX WARN: Removed duplicated region for block: B:22:0x0156 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:67:0x00f5 A[Catch: all -> 0x017b, TryCatch #10 {all -> 0x017b, blocks: (B:28:0x0020, B:30:0x0026, B:32:0x0032, B:35:0x003a, B:37:0x0042, B:38:0x004a, B:40:0x0050, B:44:0x005f, B:95:0x00d3, B:65:0x00e8, B:67:0x00f5, B:69:0x010b, B:71:0x0111, B:75:0x011f, B:82:0x012a, B:84:0x0132, B:86:0x0138, B:90:0x0146, B:50:0x007d, B:52:0x0085, B:53:0x008d, B:55:0x0093, B:59:0x00a2), top: B:4:0x001a }] */
        /* JADX WARN: Removed duplicated region for block: B:79:0x0151 A[Catch: Throwable -> 0x00be, TRY_ENTER, TRY_LEAVE, TryCatch #4 {Throwable -> 0x00be, blocks: (B:10:0x00b9, B:97:0x00df, B:79:0x0151), top: B:5:0x001a }] */
        /* JADX WARN: Removed duplicated region for block: B:97:0x00df A[Catch: Throwable -> 0x00be, TRY_ENTER, TRY_LEAVE, TryCatch #4 {Throwable -> 0x00be, blocks: (B:10:0x00b9, B:97:0x00df, B:79:0x0151), top: B:5:0x001a }] */
        /* JADX WARN: Type inference failed for: r2v0, types: [android.content.ContentResolver] */
        /* JADX WARN: Type inference failed for: r2v1, types: [android.database.Cursor] */
        /* JADX WARN: Type inference failed for: r2v4 */
        /* JADX WARN: Type inference failed for: r3v0, types: [android.net.Uri] */
        /* JADX WARN: Type inference failed for: r3v12 */
        /* JADX WARN: Type inference failed for: r3v13 */
        /* JADX WARN: Type inference failed for: r3v14, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r3v15 */
        /* JADX WARN: Type inference failed for: r3v16 */
        /* JADX WARN: Type inference failed for: r3v17 */
        /* JADX WARN: Type inference failed for: r3v18, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r3v19, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r3v20 */
        /* JADX WARN: Type inference failed for: r3v26, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r3v28 */
        /* JADX WARN: Type inference failed for: r3v3 */
        /* JADX WARN: Type inference failed for: r3v30 */
        /* JADX WARN: Type inference failed for: r3v36 */
        /* JADX WARN: Type inference failed for: r3v37 */
        /* JADX WARN: Type inference failed for: r3v41 */
        /* JADX WARN: Type inference failed for: r3v45 */
        /* JADX WARN: Type inference failed for: r3v46 */
        /* JADX WARN: Type inference failed for: r3v51 */
        /* JADX WARN: Type inference failed for: r3v52 */
        /* JADX WARN: Type inference failed for: r3v53 */
        /* JADX WARN: Type inference failed for: r3v54 */
        /* JADX WARN: Type inference failed for: r3v55 */
        /* JADX WARN: Type inference failed for: r3v58 */
        /* JADX WARN: Type inference failed for: r3v59 */
        /* JADX WARN: Type inference failed for: r3v6 */
        /* JADX WARN: Type inference failed for: r3v60 */
        /* JADX WARN: Type inference failed for: r3v61 */
        /* JADX WARN: Type inference failed for: r3v62 */
        /* JADX WARN: Type inference failed for: r3v8 */
        /* JADX WARN: Type inference failed for: r3v9 */
        /* JADX WARN: Type inference failed for: r4v14, types: [java.util.Locale] */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        private static Proxy bZ(Context context) {
            Cursor cursor;
            Object obj;
            String o;
            boolean z;
            boolean z2;
            int c2;
            String str;
            boolean z3;
            String str2;
            boolean z4;
            if (c(context)) {
                ?? parse = Uri.parse("content://telephony/carriers/preferapn");
                ?? contentResolver = context.getContentResolver();
                int i = 0;
                Object obj2 = null;
                int i2 = 80;
                boolean z5 = false;
                try {
                } catch (Throwable th) {
                    th = th;
                }
                try {
                    try {
                        cursor = contentResolver.query(parse, null, null, null, null);
                    } catch (Throwable th2) {
                        atb.b(th2, "ProxyUtil", "getHostProxy2");
                        th2.printStackTrace();
                    }
                } catch (SecurityException e) {
                    e = e;
                    cursor = null;
                    obj2 = null;
                } catch (Throwable th3) {
                    th = th3;
                    cursor = null;
                    obj = null;
                }
                if (cursor != null) {
                    try {
                    } catch (SecurityException e2) {
                        e = e2;
                        obj2 = null;
                        i = -1;
                        atb.b(e, "ProxyUtil", "getHostProxy");
                        o = asv.o(context);
                        int i3 = i;
                        if (o != null) {
                            String lowerCase = o.toLowerCase(Locale.US);
                            String b = b();
                            int c3 = c();
                            if (lowerCase.indexOf("ctwap") != -1) {
                                if (TextUtils.isEmpty(b) || b.equals("null")) {
                                    parse = obj2;
                                    z2 = false;
                                } else {
                                    z2 = true;
                                    parse = b;
                                }
                                if (!z2) {
                                    parse = asy.c("QMTAuMC4wLjIwMA==");
                                }
                                if (c3 != -1) {
                                    i2 = c3;
                                }
                            } else {
                                i3 = c3;
                                if (lowerCase.indexOf("wap") != -1) {
                                    if (TextUtils.isEmpty(b) || b.equals("null")) {
                                        parse = obj2;
                                        z = false;
                                    } else {
                                        z = true;
                                        parse = b;
                                    }
                                    if (!z) {
                                        parse = asy.c("QMTAuMC4wLjE3Mg==");
                                    }
                                }
                            }
                            if (cursor != null) {
                                cursor.close();
                                parse = parse;
                            }
                            if (parse != 0) {
                            }
                            if (z5) {
                            }
                            return null;
                        }
                        i2 = i3;
                        parse = obj2;
                        if (cursor != null) {
                        }
                        if (parse != 0) {
                        }
                        if (z5) {
                        }
                        return null;
                    } catch (Throwable th4) {
                        th = th4;
                        obj = null;
                        i2 = -1;
                        parse = obj;
                        atb.b(th, "ProxyUtil", "getHostProxy1");
                        th.printStackTrace();
                        if (cursor != null) {
                            cursor.close();
                            parse = parse;
                        }
                        if (parse != 0) {
                        }
                        if (z5) {
                        }
                        return null;
                    }
                    if (cursor.moveToFirst()) {
                        ?? string = cursor.getString(cursor.getColumnIndex("apn"));
                        String str3 = string;
                        if (string != 0) {
                            ?? r4 = Locale.US;
                            str3 = string.toLowerCase(r4);
                            i = r4;
                        }
                        try {
                            try {
                                if (str3 != null && str3.contains("ctwap")) {
                                    String b2 = b();
                                    c2 = c();
                                    if (TextUtils.isEmpty(b2) || b2.equals("null")) {
                                        str2 = null;
                                        z4 = false;
                                    } else {
                                        str2 = b2;
                                        z4 = true;
                                    }
                                    parse = !z4 ? asy.c("QMTAuMC4wLjIwMA==") : str2;
                                } else if (str3 != null && str3.contains("wap")) {
                                    String b3 = b();
                                    c2 = c();
                                    if (TextUtils.isEmpty(b3) || b3.equals("null")) {
                                        str = null;
                                        z3 = false;
                                    } else {
                                        str = b3;
                                        z3 = true;
                                    }
                                    parse = !z3 ? asy.c("QMTAuMC4wLjE3Mg==") : str;
                                }
                            } catch (SecurityException e3) {
                                e = e3;
                                obj2 = null;
                                atb.b(e, "ProxyUtil", "getHostProxy");
                                o = asv.o(context);
                                int i32 = i;
                                if (o != null) {
                                }
                                i2 = i32;
                                parse = obj2;
                                if (cursor != null) {
                                }
                                if (parse != 0) {
                                }
                                if (z5) {
                                }
                                return null;
                            } catch (Throwable th5) {
                                th = th5;
                                parse = 0;
                                i2 = i;
                                atb.b(th, "ProxyUtil", "getHostProxy1");
                                th.printStackTrace();
                                if (cursor != null) {
                                }
                                if (parse != 0) {
                                }
                                if (z5) {
                                }
                                return null;
                            }
                        } catch (SecurityException e4) {
                            e = e4;
                            atb.b(e, "ProxyUtil", "getHostProxy");
                            o = asv.o(context);
                            int i322 = i;
                            if (o != null) {
                            }
                            i2 = i322;
                            parse = obj2;
                            if (cursor != null) {
                            }
                            if (parse != 0) {
                            }
                            if (z5) {
                            }
                            return null;
                        } catch (Throwable th6) {
                            th = th6;
                            i2 = i;
                            parse = 0;
                            atb.b(th, "ProxyUtil", "getHostProxy1");
                            th.printStackTrace();
                            if (cursor != null) {
                            }
                            if (parse != 0) {
                            }
                            if (z5) {
                            }
                            return null;
                        }
                        atb.b(th2, "ProxyUtil", "getHostProxy2");
                        th2.printStackTrace();
                        if (parse != 0) {
                            try {
                                if (parse.length() > 0 && i2 != -1) {
                                    z5 = true;
                                }
                            } catch (Throwable th7) {
                                atb.b(th7, "ProxyUtil", "getHostProxy2");
                                th7.printStackTrace();
                            }
                        }
                        if (z5) {
                            return new Proxy(Proxy.Type.HTTP, InetSocketAddress.createUnresolved(parse, i2));
                        }
                    }
                }
                parse = 0;
                i2 = -1;
                if (cursor != null) {
                    cursor.close();
                    parse = parse;
                }
                if (parse != 0) {
                }
                if (z5) {
                }
            }
            return null;
        }

        private static int c() {
            try {
                return android.net.Proxy.getDefaultPort();
            } catch (Throwable th) {
                atb.b(th, "ProxyUtil", "getDefPort");
                return -1;
            }
        }

        public static String c(Context context, byte[] bArr) {
            try {
                return d(context, bArr);
            } catch (Throwable th) {
                atb.b(th, "CInfo", "AESData");
                return "";
            }
        }

        public static String c(String str) {
            return asy.e(em(str));
        }

        private static boolean c(Context context) {
            return asv.cd(context) == 0;
        }

        static String d(Context context, byte[] bArr) throws InvalidKeyException, IOException, InvalidKeySpecException, NoSuchPaddingException, NoSuchAlgorithmException, IllegalBlockSizeException, BadPaddingException, CertificateException {
            byte[] b = asy.b(b(context, bArr));
            return b != null ? asw.a(b) : "";
        }

        public static String e(Context context, byte[] bArr) {
            try {
                return d(context, bArr);
            } catch (Throwable th) {
                th.printStackTrace();
                return "";
            }
        }

        public static byte[] el(String str) {
            try {
                return en(str);
            } catch (Throwable th) {
                atb.b(th, "MD5", "getMd5Bytes");
                return new byte[0];
            }
        }

        private static byte[] em(String str) {
            try {
                return en(str);
            } catch (Throwable th) {
                th.printStackTrace();
                return new byte[0];
            }
        }

        private static byte[] en(String str) throws NoSuchAlgorithmException, UnsupportedEncodingException {
            if (str == null) {
                return null;
            }
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.update(asy.a(str));
            return messageDigest.digest();
        }

        public static byte[] f(Context context, boolean z) {
            try {
                asu asuVar = new ClientInfo((byte) 0);
                asuVar.a = asv.q(context);
                asuVar.b = asv.i(context);
                String f = asv.f(context);
                if (f == null) {
                    f = "";
                }
                asuVar.c = f;
                asuVar.d = asr.c(context);
                asuVar.e = Build.MODEL;
                asuVar.f = Build.MANUFACTURER;
                asuVar.g = Build.DEVICE;
                asuVar.h = asr.b(context);
                asuVar.i = asr.d(context);
                asuVar.j = String.valueOf(Build.VERSION.SDK_INT);
                asuVar.k = asv.r(context);
                asuVar.l = asv.p(context);
                StringBuilder sb = new StringBuilder();
                sb.append(asv.cd(context));
                asuVar.m = sb.toString();
                StringBuilder sb2 = new StringBuilder();
                sb2.append(asv.cc(context));
                asuVar.n = sb2.toString();
                asuVar.o = asv.s(context);
                asuVar.p = asv.k(context);
                asuVar.q = asv.h(context);
                asuVar.r = asv.g(context);
                String[] cb = asv.cb(context);
                asuVar.s = cb[0];
                asuVar.t = cb[1];
                return a(context, asuVar);
            } catch (Throwable th) {
                atb.b(th, "CInfo", "getGZipXInfo");
                return null;
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0083 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:15:0x0084  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static b a(Context context, ast astVar, String str, Map<String, String> map) {
        Throwable th;
        aqw aqwVar;
        byte[] bArr;
        asq e;
        List<String> list;
        b bVar = new ArchTaskExecutor();
        String str2 = null;
        try {
            try {
                try {
                    aqwVar = new BaseNetManager().a(new R(context, astVar, str, null), true);
                    if (aqwVar != null) {
                        try {
                            bArr = aqwVar.a;
                        } catch (asq e2) {
                            e = e2;
                            bArr = null;
                            e.a();
                            if (bArr == null) {
                            }
                        } catch (IllegalBlockSizeException unused) {
                            bArr = null;
                        } catch (Throwable th2) {
                            th = th2;
                            bArr = null;
                            atb.b(th, "ConfigManager", "loadConfig");
                            if (bArr == null) {
                            }
                        }
                    } else {
                        bArr = null;
                    }
                    try {
                        byte[] bArr2 = new byte[16];
                        byte[] bArr3 = new byte[bArr.length - 16];
                        System.arraycopy(bArr, 0, bArr2, 0, 16);
                        System.arraycopy(bArr, 16, bArr3, 0, bArr.length - 16);
                        SecretKeySpec secretKeySpec = new SecretKeySpec(bArr2, "AES");
                        Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
                        cipher.init(2, secretKeySpec, new IvParameterSpec(asy.a()));
                        str2 = asy.a(cipher.doFinal(bArr3));
                    } catch (asq e3) {
                        e = e3;
                        e.a();
                    } catch (IllegalBlockSizeException unused2) {
                    } catch (Throwable th3) {
                        th = th3;
                        atb.b(th, "ConfigManager", "loadConfig");
                    }
                } catch (asq e4) {
                    throw e4;
                }
            } catch (IllegalBlockSizeException unused3) {
                aqwVar = null;
                bArr = null;
            }
        } catch (asq e5) {
            e = e5;
            aqwVar = null;
            bArr = null;
        } catch (Throwable th4) {
            th = th4;
            aqwVar = null;
            bArr = null;
        }
        if (bArr == null) {
            return bVar;
        }
        if (TextUtils.isEmpty(str2)) {
            str2 = asy.a(bArr);
        }
        try {
            JSONObject jSONObject = new JSONObject(str2);
            if (jSONObject.has("status")) {
                int i = jSONObject.getInt("status");
                if (i == 1) {
                    a = 1;
                } else if (i == 0) {
                    String str3 = "authcsid";
                    String str4 = "authgsid";
                    if (aqwVar != null) {
                        str3 = aqwVar.c;
                        if (aqwVar.b != null && (list = aqwVar.b.get("gsid")) != null && list.size() > 0) {
                            str4 = list.get(0);
                        }
                    }
                    asy.a(context, str3, str4, jSONObject.toString());
                    a = 0;
                    if (jSONObject.has(FileManagerService.djj)) {
                        b = jSONObject.getString(FileManagerService.djj);
                    }
                    if (a == 0) {
                        String str5 = b;
                        return bVar;
                    }
                }
                try {
                    if (jSONObject.has("ver")) {
                        bVar.a = jSONObject.getInt("ver");
                    }
                } catch (Throwable th5) {
                    atb.b(th5, "AuthConfigManager", "loadConfigVer");
                }
                if (asy.f(jSONObject, "result")) {
                    b.a aVar = new ArchTaskExecutor.a();
                    aVar.a = false;
                    bVar.bGD = aVar;
                    JSONObject jSONObject2 = jSONObject.getJSONObject("result");
                    if (asy.f(jSONObject2, "11K")) {
                        try {
                            aVar.a = a(jSONObject2.getJSONObject("11K").getString("able"), false);
                        } catch (Throwable th6) {
                            atb.b(th6, "AuthConfigManager", "loadException");
                        }
                    }
                    if (asy.f(jSONObject2, "11B")) {
                        bVar.c = jSONObject2.getJSONObject("11B");
                    }
                    if (asy.f(jSONObject2, "11C")) {
                        bVar.f = jSONObject2.getJSONObject("11C");
                    }
                    if (asy.f(jSONObject2, "11I")) {
                        bVar.bGC = jSONObject2.getJSONObject("11I");
                    }
                    if (asy.f(jSONObject2, "11H")) {
                        bVar.h = jSONObject2.getJSONObject("11H");
                    }
                    if (asy.f(jSONObject2, "11E")) {
                        bVar.auj = jSONObject2.getJSONObject("11E");
                    }
                    if (asy.f(jSONObject2, "11F")) {
                        bVar.j = jSONObject2.getJSONObject("11F");
                    }
                    if (asy.f(jSONObject2, "13A")) {
                        bVar.l = jSONObject2.getJSONObject("13A");
                    }
                    if (asy.f(jSONObject2, "13J")) {
                        bVar.bGA = jSONObject2.getJSONObject("13J");
                    }
                    if (asy.f(jSONObject2, "11G")) {
                        bVar.k = jSONObject2.getJSONObject("11G");
                    }
                    if (asy.f(jSONObject2, "001")) {
                        JSONObject jSONObject3 = jSONObject2.getJSONObject("001");
                        b.d dVar = new ArchTaskExecutor.d();
                        if (jSONObject3 != null) {
                            try {
                                String g = g(jSONObject3, "md5");
                                String g2 = g(jSONObject3, "url");
                                String g3 = g(jSONObject3, "sdkversion");
                                if (!TextUtils.isEmpty(g) && !TextUtils.isEmpty(g2) && !TextUtils.isEmpty(g3)) {
                                    dVar.a = g2;
                                    dVar.b = g;
                                    dVar.c = g3;
                                }
                            } catch (Throwable th7) {
                                atb.b(th7, "ConfigManager", "parseSDKUpdate");
                            }
                        }
                        bVar.bGE = dVar;
                    }
                    if (asy.f(jSONObject2, "002")) {
                        JSONObject jSONObject4 = jSONObject2.getJSONObject("002");
                        b.c cVar = new ArchTaskExecutor.c();
                        if (jSONObject4 != null) {
                            try {
                                String g4 = g(jSONObject4, "md5");
                                String g5 = g(jSONObject4, "url");
                                cVar.b = g4;
                                cVar.a = g5;
                            } catch (Throwable th8) {
                                atb.b(th8, "ConfigManager", "parseSDKCoordinate");
                            }
                        }
                        bVar.bGF = cVar;
                    }
                    if (asy.f(jSONObject2, "006")) {
                        jSONObject2.getJSONObject("006");
                    }
                    if (asy.f(jSONObject2, "010")) {
                        jSONObject2.getJSONObject("010");
                    }
                    if (asy.f(jSONObject2, "11Z")) {
                        JSONObject jSONObject5 = jSONObject2.getJSONObject("11Z");
                        b.C0137b c0137b = new ArchTaskExecutor.C0137b();
                        a(jSONObject5, c0137b);
                        bVar.bGG = c0137b;
                    }
                    if (asy.f(jSONObject2, "135")) {
                        bVar.bGB = jSONObject2.getJSONObject("135");
                    }
                    if (asy.f(jSONObject2, "13S")) {
                        bVar.bGz = jSONObject2.getJSONObject("13S");
                    }
                    if (asy.f(jSONObject2, "121")) {
                        JSONObject jSONObject6 = jSONObject2.getJSONObject("121");
                        b.C0137b c0137b2 = new ArchTaskExecutor.C0137b();
                        a(jSONObject6, c0137b2);
                        bVar.bGH = c0137b2;
                    }
                    if (asy.f(jSONObject2, "122")) {
                        JSONObject jSONObject7 = jSONObject2.getJSONObject("122");
                        b.C0137b c0137b3 = new ArchTaskExecutor.C0137b();
                        a(jSONObject7, c0137b3);
                        bVar.bGI = c0137b3;
                    }
                    if (asy.f(jSONObject2, "123")) {
                        a(jSONObject2.getJSONObject("123"), new ArchTaskExecutor.C0137b());
                    }
                }
                return bVar;
            }
        } catch (Throwable th9) {
            atb.b(th9, "AuthConfigManager", "loadConfig");
        }
        return bVar;
    }

    public static void a(String str) {
        asr.b(str);
    }

    private static void a(JSONObject jSONObject, b.C0137b c0137b) {
        if (c0137b != null) {
            try {
                String g = g(jSONObject, "m");
                String g2 = g(jSONObject, "u");
                String g3 = g(jSONObject, "v");
                String g4 = g(jSONObject, "able");
                c0137b.c = g;
                c0137b.b = g2;
                c0137b.d = g3;
                c0137b.a = a(g4, false);
            } catch (Throwable th) {
                atb.b(th, "ConfigManager", "parsePluginEntity");
            }
        }
    }

    public static boolean a(String str, boolean z) {
        try {
            String[] split = URLDecoder.decode(str).split(atp.bKk);
            return split[split.length - 1].charAt(4) % 2 == 1;
        } catch (Throwable unused) {
            return z;
        }
    }

    private static String g(JSONObject jSONObject, String str) throws JSONException {
        return (jSONObject == null || !jSONObject.has(str) || jSONObject.getString(str).equals("[]")) ? "" : jSONObject.optString(str);
    }
}
