/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.asx
 * 原始类名 : SDKCoordinatorDownload
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/asx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import def.DownloadManager;
import def.AuthConfigManager;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.Map;

/* compiled from: SDKCoordinatorDownload.java */
/* loaded from: classes3.dex */
public final class SDKCoordinatorDownload extends Thread implements DownloadManager.a {
    private aqs bGJ;
    private a bGK;
    private RandomAccessFile bGL;
    private String d;
    private String e;
    private String f;
    private Context g;

    /* compiled from: SDKCoordinatorDownload.java */
    static class R extends Request {
        private String a;

        a(String str) {
            this.a = str;
        }

        @Override // def.aqv
        public final Map<String, String> a() {
            return null;
        }

        @Override // def.aqv
        public final String b() {
            return this.a;
        }

        @Override // def.aqv
        public final Map<String, String> c() {
            return null;
        }
    }

    public asx(Context context, String str, String str2, String str3) {
        this.g = context;
        this.f = str3;
        this.d = a(context, str + "temp.so");
        this.e = a(context, "libwgs2gcj.so");
        this.bGK = new R(str2);
        this.bGJ = new DownloadManager(this.bGK);
        setName("sodownload");
    }

    public static String a(Context context, String str) {
        return context.getFilesDir().getAbsolutePath() + File.separator + "libso" + File.separator + str;
    }

    private void d() {
        File file = new File(this.d);
        if (file.exists()) {
            file.delete();
        }
    }

    public final void a() {
        if (this.bGK == null || TextUtils.isEmpty(this.bGK.b()) || !this.bGK.b().contains("libJni_wgs2gcj.so") || !this.bGK.b().contains(Build.CPU_ABI) || new File(this.e).exists()) {
            return;
        }
        start();
    }

    @Override // def.aqs.a
    public final void b() {
        try {
            if (this.bGL != null) {
                this.bGL.close();
            }
            String a2 = ass.b.a(this.d);
            if (a2 == null || !a2.equalsIgnoreCase(this.f)) {
                d();
            } else if (new File(this.e).exists()) {
                d();
            } else {
                new File(this.d).renameTo(new File(this.e));
            }
        } catch (Throwable th) {
            d();
            File file = new File(this.e);
            if (file.exists()) {
                file.delete();
            }
            atb.b(th, "SDKCoordinatorDownload", "onFinish");
        }
    }

    @Override // def.aqs.a
    public final void c() {
        try {
            if (this.bGL != null) {
                this.bGL.close();
            }
            d();
            File file = new File(a(this.g, "tempfile"));
            if (file.exists()) {
                return;
            }
            try {
                File parentFile = file.getParentFile();
                if (!parentFile.exists()) {
                    parentFile.mkdir();
                }
                file.createNewFile();
            } catch (Throwable th) {
                atb.b(th, "SDKCoordinatorDownload", "onException");
            }
        } catch (Throwable th2) {
            atb.b(th2, "SDKCoordinatorDownload", "onException");
        }
    }

    @Override // def.aqs.a
    public final void d(byte[] bArr, long j) {
        try {
            if (this.bGL == null) {
                File file = new File(this.d);
                File parentFile = file.getParentFile();
                if (!parentFile.exists()) {
                    parentFile.mkdirs();
                }
                try {
                    this.bGL = new RandomAccessFile(file, "rw");
                } catch (FileNotFoundException e) {
                    atb.b(e, "SDKCoordinatorDownload", "onDownload");
                    d();
                }
            }
            if (this.bGL == null) {
                return;
            }
            try {
                this.bGL.seek(j);
                this.bGL.write(bArr);
            } catch (IOException e2) {
                d();
                atb.b(e2, "SDKCoordinatorDownload", "onDownload");
            }
        } catch (Throwable th) {
            d();
            atb.b(th, "SDKCoordinatorDownload", "onDownload");
        }
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        try {
            File file = new File(a(this.g, "tempfile"));
            if (file.exists()) {
                file.delete();
            }
            this.bGJ.a(this);
        } catch (Throwable th) {
            atb.b(th, "SDKCoordinatorDownload", "run");
            d();
        }
    }
}
