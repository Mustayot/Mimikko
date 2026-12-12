/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqb
 * 原始类名 : Utils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import dalvik.system.DexFile;
import def.DynamicPlugin;
import def.AuthConfigManager;
import java.io.ByteArrayInputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.RandomAccessFile;
import java.lang.reflect.Constructor;
import java.security.PublicKey;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.List;

/* compiled from: Utils.java */
/* loaded from: classes3.dex */
public class Utils {
    String a;
    String b;
    String c;
    String d;
    int e;
    int f;
    private String g;
    private String h;

    public aqb(String str, String str2) {
        this.g = str;
        this.h = str2;
        try {
            String[] split = str.split(atp.bKk);
            int length = split.length;
            if (length <= 1) {
                return;
            }
            this.a = split[length - 1];
            String[] split2 = this.a.split("_");
            this.b = split2[0];
            this.c = split2[2];
            this.d = split2[1];
            this.e = Integer.parseInt(split2[3]);
            this.f = Integer.parseInt(split2[4].split("\\.")[0]);
        } catch (Throwable th) {
            atb.b(th, "DexDownloadItem", "DexDownloadItem");
        }
    }

    static PublicKey VL() {
        ByteArrayInputStream byteArrayInputStream;
        Throwable th;
        try {
            CertificateFactory certificateFactory = CertificateFactory.getInstance("X.509");
            byteArrayInputStream = new ByteArrayInputStream(asw.b("MIIDRzCCAi+gAwIBAgIEeuDbsDANBgkqhkiG9w0BAQsFADBTMQswCQYDVQQGEwJjbjELMAkGA1UECBMCYmoxCzAJBgNVBAcTAmJqMQ0wCwYDVQQKEwRvcGVuMQ4wDAYDVQQLEwVnYW9kZTELMAkGA1UEAxMCUWkwIBcNMTYwODAxMDE0ODMwWhgPMjA3MTA1MDUwMTQ4MzBaMFMxCzAJBgNVBAYTAmNuMQswCQYDVQQIEwJiajELMAkGA1UEBxMCYmoxDTALBgNVBAoTBG9wZW4xDjAMBgNVBAsTBWdhb2RlMQswCQYDVQQDEwJRaTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBAKpL13mZm4q6AFP5csQE7130Lwq8m+HICy3rBARd9vbw5Cb1wFF96KdhC5P/aASlrPb+6MSyP1nE97p3ygKJWsgxExyvVuOvh1KUqOFuK15oY7JKTk6L4eLCbkBJZV2DLffpW0HGiRpmFG8LJR0sjNOoubSd5R/6XoBwyRglsyVHprjrK2qDRvT3Edgtfvxp4HnUzMsDD3CJRtgsaDw6ECyF7fhYKEz9I6OEEVsPlpbgzRmhSeFDL77/k1mhPve1ZyKGlPcxvSSdLSAlV0hzr5NKlujHll7BbouwDnr6l/0O44AzZ0V/ieft1iBkSLirnlm56uI/8jdh8ANrD1fW4ZUCAwEAAaMhMB8wHQYDVR0OBBYEFBzudtI5UKRvHGDV+VQRzItIj3PqMA0GCSqGSIb3DQEBCwUAA4IBAQBS2EGndgvIBnf7Ce4IhDbm7F5h4L+6TYGmT9acnQbEFY8oUoFblMDgg+cETT44jU/elwbJJVmKhj/WRQl+AdSALBAgDvxq1AcjlGg+c8H3pa2BWlrxNJP9MFLIEI5bA8m5og/Epjut50uemZ9ggoNmJeW0N/a6D8euhYJKOYngUQqDu6cwLj1Ec0ptwrNRbvRXXgzjfJMPE/ii4K/b8JZ+QN2d/bl7QEvKWBSzVueZifV659qAbMh6C9TCVstWWfV53Z3Vyt+duDNU5ed7aWao42Ppw4VHslrJW0V6BXDUhhzgXx28UWY78W7LmYGCtC8PfDId2+k4tPoTNPM6HHP5"));
            try {
                try {
                    PublicKey publicKey = ((X509Certificate) certificateFactory.generateCertificate(byteArrayInputStream)).getPublicKey();
                    try {
                        a(byteArrayInputStream);
                    } catch (Throwable th2) {
                        th2.printStackTrace();
                    }
                    return publicKey;
                } catch (Throwable th3) {
                    th = th3;
                    atb.b(th, "DyLoader", "init");
                    try {
                        a(byteArrayInputStream);
                    } catch (Throwable th4) {
                        th4.printStackTrace();
                    }
                    return null;
                }
            } catch (Throwable th5) {
                th = th5;
                try {
                    a(byteArrayInputStream);
                } catch (Throwable th6) {
                    th6.printStackTrace();
                }
                throw th;
            }
        } catch (Throwable th7) {
            byteArrayInputStream = null;
            th = th7;
            a(byteArrayInputStream);
            throw th;
        }
    }

    public static int a(String str, String str2) {
        try {
            String[] split = str.split("\\.");
            String[] split2 = str2.split("\\.");
            int min = Math.min(split.length, split2.length);
            int i = 0;
            for (int i2 = 0; i2 < min; i2++) {
                i = split[i2].length() - split2[i2].length();
                if (i != 0 || (i = split[i2].compareTo(split2[i2])) != 0) {
                    break;
                }
            }
            return i != 0 ? i : split.length - split2.length;
        } catch (Exception e) {
            atb.b(e, "Utils", "compareVersion");
            return -1;
        }
    }

    public static <T> T a(Context context, ast astVar, String str, Class cls, Class[] clsArr, Object[] objArr) throws AMapCoreException {
        T t = (T) a(c(context, astVar), str, clsArr, objArr);
        if (t != null) {
            return t;
        }
        T t2 = (T) a(cls, clsArr, objArr);
        if (t2 != null) {
            return t2;
        }
        throw new AMapCoreException("获取对象错误");
    }

    private static <T> T a(aqd aqdVar, String str, Class[] clsArr, Object[] objArr) {
        boolean z;
        Class<?> loadClass;
        if (aqdVar != null) {
            try {
                if (aqdVar.a() && aqdVar.d) {
                    z = true;
                    if (!z && (loadClass = aqdVar.loadClass(str)) != null) {
                        Constructor<?> declaredConstructor = loadClass.getDeclaredConstructor(clsArr);
                        declaredConstructor.setAccessible(true);
                        return (T) declaredConstructor.newInstance(objArr);
                    }
                }
            } catch (Throwable th) {
                atb.b(th, "IFactory", "getWrap");
                return null;
            }
        }
        z = false;
        return !z ? null : null;
    }

    private static <T> T a(Class cls, Class[] clsArr, Object[] objArr) {
        if (cls == null) {
            return null;
        }
        try {
            Constructor<T> declaredConstructor = cls.getDeclaredConstructor(clsArr);
            declaredConstructor.setAccessible(true);
            return declaredConstructor.newInstance(objArr);
        } catch (Throwable th) {
            atb.b(th, "IFactory", "gIns2()");
            return null;
        }
    }

    static String a(Context context) {
        return context.getFilesDir().getAbsolutePath() + File.separator + "pngex";
    }

    static String a(Context context, apn apnVar, ast astVar) {
        List g = apnVar.g(aql.b(astVar.a(), "copy"), aql.class);
        if (g == null || g.size() == 0) {
            return null;
        }
        a((List<aql>) g);
        for (int i = 0; i < g.size(); i++) {
            aql aqlVar = (aql) g.get(i);
            String a = aqlVar.a();
            if (a(apnVar, a, b(context, a), astVar)) {
                try {
                    a(context, apnVar, astVar, b(context, aqlVar.a()), aqlVar.e());
                    return aqlVar.e();
                } catch (Throwable th) {
                    atb.b(th, "FileManager", "loadAvailableD");
                }
            } else {
                b(context, apnVar, aqlVar.a());
            }
        }
        return null;
    }

    static String a(Context context, String str, String str2) {
        return ass.b.b(str + str2 + asv.q(context)) + ".jar";
    }

    static String a(String str) {
        return str + ".o";
    }

    public static void a(Context context, apn apnVar, ast astVar, String str, String str2) throws Throwable {
        RandomAccessFile randomAccessFile;
        FileInputStream fileInputStream;
        FileInputStream fileInputStream2 = null;
        try {
            String a = astVar.a();
            String a2 = a(context, a, astVar.b());
            a(context, apnVar, a2);
            fileInputStream = new FileInputStream(new File(str));
            try {
                fileInputStream.read(new byte[32]);
                File file = new File(b(context, a, astVar.b()));
                randomAccessFile = new RandomAccessFile(file, "rw");
                try {
                    byte[] bArr = new byte[1024];
                    int i = 0;
                    while (true) {
                        int read = fileInputStream.read(bArr);
                        if (read <= 0) {
                            break;
                        }
                        if (read == 1024) {
                            randomAccessFile.seek(i);
                            randomAccessFile.write(bArr);
                        } else {
                            byte[] bArr2 = new byte[read];
                            System.arraycopy(bArr, 0, bArr2, 0, read);
                            randomAccessFile.seek(i);
                            randomAccessFile.write(bArr2);
                        }
                        i += read;
                    }
                    aql VO = new DynamicPlugin.a(a2, ass.b.a(file.getAbsolutePath()), a, astVar.b(), str2).ee("used").VO();
                    apnVar.a(VO, aql.b(VO.a()));
                    try {
                        a(fileInputStream);
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                    try {
                        a(randomAccessFile);
                    } catch (Throwable th2) {
                        th2.printStackTrace();
                    }
                } catch (Throwable th3) {
                    th = th3;
                    fileInputStream2 = fileInputStream;
                    try {
                        throw th;
                    } catch (Throwable th4) {
                        th = th4;
                        fileInputStream = fileInputStream2;
                        a(fileInputStream);
                        a(randomAccessFile);
                        throw th;
                    }
                }
            } catch (Throwable th5) {
                th = th5;
                randomAccessFile = null;
            }
        } catch (Throwable th6) {
            th = th6;
            randomAccessFile = null;
            fileInputStream = null;
        }
    }

    static void a(Context context, apn apnVar, String str) {
        b(context, apnVar, str);
        b(context, apnVar, a(str));
    }

    public static void a(Context context, aqb aqbVar, ast astVar) {
        if (aqbVar == null) {
            return;
        }
        try {
            if (!TextUtils.isEmpty(aqbVar.g) && !TextUtils.isEmpty(aqbVar.h) && !TextUtils.isEmpty(aqbVar.c)) {
                new DexDownLoad(context, aqbVar, astVar).a();
            }
        } catch (Throwable th) {
            atb.b(th, "IFactory", "dDownload()");
        }
    }

    public static void a(Context context, String str) {
        try {
            aph.VI().submit(new InstanceFactory(context, str));
        } catch (Throwable th) {
            atb.b(th, "InstanceFactory", "rollBack");
        }
    }

    static void a(apn apnVar, Context context, String str) {
        List<aql> a = aqh.a(apnVar, str, "used");
        if (a == null || a.size() <= 0) {
            return;
        }
        for (aql aqlVar : a) {
            if (aqlVar != null && aqlVar.c().equals(str)) {
                a(context, apnVar, aqlVar.a());
                List g = apnVar.g(aql.a(str, aqlVar.e()), aql.class);
                if (g != null && g.size() > 0) {
                    aql aqlVar2 = (aql) g.get(0);
                    aqlVar2.c("errorstatus");
                    apnVar.a(aqlVar2, aql.b(aqlVar2.a()));
                    File file = new File(b(context, aqlVar2.a()));
                    if (file.exists()) {
                        file.delete();
                    }
                }
            }
        }
    }

    static void a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    static void a(List<aql> list) {
        int i = 0;
        while (i < list.size() - 1) {
            int i2 = i + 1;
            for (int i3 = i2; i3 < list.size(); i3++) {
                aql aqlVar = list.get(i);
                aql aqlVar2 = list.get(i3);
                if (a(aqlVar2.e(), aqlVar.e()) > 0) {
                    list.set(i, aqlVar2);
                    list.set(i3, aqlVar);
                }
            }
            i = i2;
        }
    }

    static boolean a(apn apnVar, String str, String str2, ast astVar) {
        aql a = aqh.a(apnVar, str);
        return a != null && astVar.b().equals(a.d()) && b(str2, a.b());
    }

    public static String b(Context context, String str) {
        return a(context) + File.separator + str;
    }

    static String b(Context context, String str, String str2) {
        return b(context, a(context, str, str2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(Context context, apn apnVar, String str) {
        File file = new File(b(context, str));
        if (file.exists()) {
            file.delete();
        }
        apnVar.f(aql.b(str), aql.class);
    }

    public static boolean b(Context context, ast astVar) {
        try {
            File file = new File(b(context, astVar.a(), astVar.b()));
            if (file.exists()) {
                return true;
            }
            File parentFile = file.getParentFile();
            if (!file.exists() && parentFile != null && parentFile.exists()) {
                d(context, astVar.a(), astVar.b());
            }
            return false;
        } catch (Throwable th) {
            atb.b(th, "IFactory", "isdowned");
            return false;
        }
    }

    static boolean b(String str, String str2) {
        String a = ass.b.a(str);
        return a != null && a.equalsIgnoreCase(str2);
    }

    private static aqd c(Context context, ast astVar) {
        try {
            if (b(context, astVar)) {
                return aqe.VM().e(context, astVar);
            }
            return null;
        } catch (Throwable th) {
            atb.b(th, "IFactory", "gIns1");
            return null;
        }
    }

    static void c(Context context, String str) {
        apn apnVar = new DBOperation(context, aqk.VN());
        List<aql> a = aqh.a(apnVar, str, "copy");
        a(a);
        if (a != null) {
            if (a.size() > 1) {
                int size = a.size();
                for (int i = 1; i < size; i++) {
                    b(context, apnVar, a.get(i).a());
                }
            }
        }
    }

    public static void d(Context context, ast astVar) {
        try {
            String b = b(context, astVar.a(), astVar.b());
            if (TextUtils.isEmpty(b)) {
                return;
            }
            File file = new File(b);
            File parentFile = file.getParentFile();
            if (!file.exists()) {
                if (parentFile == null || !parentFile.exists()) {
                    return;
                }
                d(context, astVar.a(), astVar.b());
                return;
            }
            String b2 = b(context, a(file.getName()));
            DexFile loadDex = DexFile.loadDex(b, b2, 0);
            if (loadDex != null) {
                loadDex.close();
                apn apnVar = new DBOperation(context, aqk.VN());
                aql a = aqh.a(apnVar, file.getName());
                String e = a != null ? a.e() : null;
                File file2 = new File(b2);
                if (TextUtils.isEmpty(e) || !file2.exists()) {
                    return;
                }
                String a2 = ass.b.a(b2);
                String name = file2.getName();
                apnVar.a(new DynamicPlugin.a(name, a2, astVar.a(), astVar.b(), e).ee("useod").VO(), aql.b(name));
            }
        } catch (Throwable th) {
            atb.b(th, "BaseClassLoader", "getInstanceByThread()");
        }
    }

    static void d(Context context, String str, String str2) {
        aph.VI().submit(new DexFileManager(context, str, str2));
    }

    final String a() {
        return this.g;
    }

    final String b() {
        return this.h;
    }
}
