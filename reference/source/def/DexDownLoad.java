/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqa
 * 原始类名 : DexDownLoad
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.text.TextUtils;
import def.DynamicPlugin;
import def.DownloadManager;
import java.io.File;
import java.io.RandomAccessFile;
import java.util.List;

/* compiled from: DexDownLoad.java */
/* loaded from: classes3.dex */
public final class DexDownLoad extends Thread implements DownloadManager.a {
    private aqb bCD;
    private aqs bCE;
    private ast bCF;
    private RandomAccessFile bCG;
    private String d;
    private Context f;

    public aqa(Context context, aqb aqbVar, ast astVar) {
        try {
            this.f = context.getApplicationContext();
            this.bCF = astVar;
            if (aqbVar == null) {
                return;
            }
            this.bCD = aqbVar;
            this.bCE = new DownloadManager(new DexDownLoadRequest(this.bCD));
            this.d = aqb.b(context, this.bCD.a);
        } catch (Throwable th) {
            atb.b(th, "dDownLoad", "DexDownLoad()");
        }
    }

    private static void a(Context context, String str) {
        try {
            SharedPreferences.Editor edit = context.getSharedPreferences(str, 0).edit();
            edit.clear();
            edit.commit();
        } catch (Throwable th) {
            atb.b(th, "dDownLoad", "clearMarker()");
        }
    }

    private boolean a(apn apnVar) {
        try {
            List<aql> a = aqh.a(apnVar, this.bCD.b, "used");
            if (a != null && a.size() > 0) {
                if (aqb.a(a.get(0).e(), this.bCD.d) > 0) {
                    return true;
                }
            }
        } catch (Throwable th) {
            atb.b(th, "dDownLoad", "isUsed()");
        }
        return false;
    }

    private boolean a(apn apnVar, aql aqlVar, aqb aqbVar) {
        String str = aqbVar.b;
        String str2 = aqbVar.c;
        String str3 = aqbVar.d;
        if ("errorstatus".equals(aqlVar.f())) {
            if (!new File(aqb.b(this.f, this.bCF.a(), this.bCF.b())).exists() && !TextUtils.isEmpty(aqb.a(this.f, apnVar, this.bCF))) {
                try {
                    aqb.d(this.f, this.bCF);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
            return true;
        }
        if (!new File(this.d).exists()) {
            return false;
        }
        List g = apnVar.g(aql.a(aqb.a(this.f, str, str2), str, str2, str3), aql.class);
        if (g != null && g.size() > 0) {
            return true;
        }
        try {
            aqb.a(this.f, str, this.bCF.b());
            aqb.a(this.f, apnVar, this.bCF, this.d, str3);
            aqb.d(this.f, this.bCF);
        } catch (Throwable th2) {
            atb.b(th2, "dDownLoad", "processDownloadedFile()");
        }
        return true;
    }

    private boolean d() {
        boolean a;
        try {
            if (this.bCF != null && this.bCF.a().equals(this.bCD.b) && this.bCF.b().equals(this.bCD.c)) {
                if (Build.VERSION.SDK_INT >= this.bCD.f && Build.VERSION.SDK_INT <= this.bCD.e) {
                    if (asv.cd(this.f) == 1) {
                        apn apnVar = new DBOperation(this.f, aqk.VN());
                        if (a(apnVar)) {
                            a = true;
                        } else {
                            aql a2 = aqh.a(apnVar, this.bCD.a);
                            a = a2 != null ? a(apnVar, a2, this.bCD) : false;
                        }
                        if (!a) {
                            aqb.c(this.f, this.bCF.a());
                            return true;
                        }
                    }
                }
            }
            return false;
        } catch (Throwable th) {
            atb.b(th, "dDownLoad", "isNeedDownload()");
            return false;
        }
    }

    public final void a() {
        try {
            start();
        } catch (Throwable th) {
            atb.b(th, "dDownLoad", "startDownload()");
        }
    }

    @Override // def.aqs.a
    public final void b() {
        try {
        } catch (Throwable th) {
            atb.b(th, "dDownLoad", "onFinish()");
        }
        if (this.bCG == null) {
            return;
        }
        aqb.a(this.bCG);
        String b = this.bCD.b();
        if (!aqb.b(this.d, b)) {
            try {
                new File(this.d).delete();
                return;
            } catch (Throwable th2) {
                atb.b(th2, "dDownLoad", "onFinish");
                return;
            }
        }
        String str = this.bCD.c;
        apn apnVar = new DBOperation(this.f, aqk.VN());
        apnVar.a(new DynamicPlugin.a(this.bCD.a, b, this.bCD.b, str, this.bCD.d).ee("copy").VO(), aql.a(this.bCD.a, this.bCD.b, str, this.bCD.d));
        a(this.f, this.bCD.b);
        try {
            aqb.a(this.f, apnVar, this.bCF, this.d, this.bCD.d);
            aqb.d(this.f, this.bCF);
        } catch (Throwable th3) {
            atb.b(th3, "dDownLoad", "onFinish1");
        }
        aqz aqzVar = new StatisticsEntity(this.f, this.bCF.a(), this.bCF.b(), "O008");
        aqzVar.a("{\"param_int_first\":1}");
        ara.a(aqzVar, this.f);
        return;
        atb.b(th, "dDownLoad", "onFinish()");
    }

    @Override // def.aqs.a
    public final void c() {
        try {
            aqb.a(this.bCG);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // def.aqs.a
    public final void d(byte[] bArr, long j) {
        try {
            if (this.bCG == null) {
                File file = new File(this.d);
                File parentFile = file.getParentFile();
                if (!parentFile.exists()) {
                    parentFile.mkdirs();
                }
                this.bCG = new RandomAccessFile(file, "rw");
            }
            this.bCG.seek(j);
            this.bCG.write(bArr);
        } catch (Throwable th) {
            atb.b(th, "dDownLoad", "onDownload()");
        }
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        try {
            if (d()) {
                aqz aqzVar = new StatisticsEntity(this.f, this.bCF.a(), this.bCF.b(), "O008");
                aqzVar.a("{\"param_int_first\":0}");
                ara.a(aqzVar, this.f);
                this.bCE.a(this);
            }
        } catch (Throwable th) {
            atb.b(th, "dDownLoad", "run()");
        }
    }
}
