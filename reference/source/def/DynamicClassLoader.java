/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqi
 * 原始类名 : DynamicClassLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqi.smali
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
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.security.PublicKey;
import java.security.cert.Certificate;
import java.util.Date;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;

/* compiled from: DynamicClassLoader.java */
/* loaded from: classes3.dex */
final class DynamicClassLoader extends BaseClassLoader {
    private PublicKey bCL;

    aqi(final Context context, ast astVar, boolean z) throws Exception {
        super(context, astVar);
        this.bCL = null;
        final String b = aqb.b(context, astVar.a(), astVar.b());
        final String a = aqb.a(context);
        if (TextUtils.isEmpty(b) || TextUtils.isEmpty(a)) {
            throw new Exception("dexPath or dexOutputDir is null.");
        }
        String str = a + File.separator + aqb.a(new File(b).getName());
        try {
            if (this.bCH == null) {
                b();
                this.bCH = DexFile.loadDex(b, str, 0);
            }
            aph.VI().submit(new Runnable() { // from class: def.aqi.1
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        aqi.this.a(context, b, a);
                    } catch (Throwable th) {
                        atb.b(th, "dLoader", "run()");
                    }
                }
            });
        } catch (Throwable th) {
            atb.b(th, "dLoader", "loadFile");
            throw new Exception("load file fail");
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x0013, code lost:
    
        r2 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0014, code lost:
    
        r2.printStackTrace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0017, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void a(JarFile jarFile, JarEntry jarEntry) throws IOException {
        InputStream inputStream;
        InputStream inputStream2 = null;
        try {
            try {
                inputStream = jarFile.getInputStream(jarEntry);
            } catch (Throwable th) {
                th = th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            do {
            } while (inputStream.read(new byte[8192]) > 0);
            aqb.a(inputStream);
        } catch (Throwable th3) {
            th = th3;
            inputStream2 = inputStream;
            try {
                aqb.a(inputStream2);
            } catch (Throwable th4) {
                th4.printStackTrace();
            }
            throw th;
        }
    }

    private boolean a(File file) {
        JarFile jarFile;
        JarFile jarFile2 = null;
        try {
            try {
                if (this.bCL == null) {
                    this.bCL = aqb.VL();
                }
                jarFile = new JarFile(file);
            } catch (Throwable th) {
                th = th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            JarEntry jarEntry = jarFile.getJarEntry("classes.dex");
            if (jarEntry == null) {
                try {
                    jarFile.close();
                } catch (Throwable unused) {
                }
                return false;
            }
            a(jarFile, jarEntry);
            Certificate[] certificates = jarEntry.getCertificates();
            if (certificates == null) {
                try {
                    jarFile.close();
                } catch (Throwable unused2) {
                }
                return false;
            }
            boolean a = a(certificates);
            try {
                jarFile.close();
            } catch (Throwable unused3) {
            }
            return a;
        } catch (Throwable th3) {
            th = th3;
            jarFile2 = jarFile;
            atb.b(th, "DyLoader", "verify");
            if (jarFile2 != null) {
                try {
                    jarFile2.close();
                } catch (Throwable unused4) {
                }
            }
            return false;
        }
    }

    private boolean a(Certificate[] certificateArr) {
        int length;
        try {
            if (certificateArr.length <= 0 || (length = certificateArr.length - 1) < 0) {
                return false;
            }
            certificateArr[length].verify(this.bCL);
            return true;
        } catch (Exception e) {
            atb.b(e, "DyLoader", "check");
            return false;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x00f0 A[Catch: Throwable -> 0x00f8, TRY_LEAVE, TryCatch #0 {Throwable -> 0x00f8, blocks: (B:3:0x0008, B:5:0x0020, B:6:0x0026, B:8:0x0038, B:10:0x004e, B:12:0x0067, B:13:0x0070, B:17:0x0077, B:19:0x009e, B:21:0x00b6, B:25:0x00f0, B:27:0x00bd, B:29:0x00c5), top: B:2:0x0008 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    final void a(Context context, String str, String str2) throws Exception {
        apn apnVar;
        File file;
        boolean z;
        new Date().getTime();
        try {
            apnVar = new DBOperation(context, aqk.VN());
            file = new File(str);
            aql a = aqh.a(apnVar, file.getName());
            if (a != null) {
                this.f = a.e();
            }
            ast astVar = this.bCI;
            String absolutePath = file.getAbsolutePath();
            z = false;
            if (!(a(new File(absolutePath)) ? aqb.a(apnVar, aqb.a(this.a, astVar.a(), astVar.b()), absolutePath, astVar) : false)) {
                this.d = false;
                aqb.a(this.a, apnVar, file.getName());
                String a2 = aqb.a(this.a, apnVar, this.bCI);
                if (!TextUtils.isEmpty(a2)) {
                    this.f = a2;
                    aqb.d(this.a, this.bCI);
                }
            }
        } catch (Throwable th) {
            atb.b(th, "dLoader", "verifyD()");
        }
        if (file.exists()) {
            if (new File(str2 + File.separator + aqb.a(file.getName())).exists()) {
                String a3 = aqb.a(file.getName());
                String str3 = this.f;
                String b = aqb.b(this.a, a3);
                if (!aqb.a(apnVar, a3, b, this.bCI)) {
                    if (aqh.a(apnVar, a3) == null) {
                        if (!TextUtils.isEmpty(this.f)) {
                            apnVar.a(new DynamicPlugin.a(a3, ass.b.a(b), this.bCI.a(), this.bCI.b(), str3).ee("useod").VO(), aql.b(a3));
                        }
                    } else if (!z) {
                        aqb.d(this.a, this.bCI);
                    }
                }
                z = true;
                if (!z) {
                }
            }
            new Date().getTime();
        }
    }

    @Override // java.lang.ClassLoader
    protected final Class<?> findClass(String str) throws ClassNotFoundException {
        Class<?> cls;
        try {
            if (this.bCH == null) {
                throw new ClassNotFoundException(str);
            }
            Class<?> cls2 = null;
            try {
            } catch (Throwable th) {
                cls = cls2;
                atb.b(th, "dLoader", "findCl");
            }
            synchronized (this.b) {
                try {
                    cls = this.b.get(str);
                    try {
                        if (cls != null) {
                            return cls;
                        }
                        Class<?> loadClass = this.bCH.loadClass(str, this);
                        if (loadClass == null) {
                            throw new ClassNotFoundException(str);
                        }
                        try {
                            synchronized (this.b) {
                                this.b.put(str, loadClass);
                            }
                        } catch (Throwable th2) {
                            atb.b(th2, "dLoader", "findCl");
                        }
                        return loadClass;
                    } catch (Throwable th3) {
                        th = th3;
                        cls2 = cls;
                        throw th;
                    }
                } catch (Throwable th4) {
                    th = th4;
                }
            }
        } catch (Throwable th5) {
            atb.b(th5, "dLoader", "findCl");
            throw new ClassNotFoundException(str);
        }
    }
}
