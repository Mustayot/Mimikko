/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apl
 * 原始类名 : LogProcessor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Build;
import android.os.Looper;
import com.mimikko.wallpaper.activity.WallpaperListActivity;
import def.DiskLruCache;
import def.AuthConfigManager;
import def.SDKInfo;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* compiled from: LogProcessor.java */
/* loaded from: classes3.dex */
public abstract class LogProcessor {
    private static List<b> c = Collections.synchronizedList(new ArrayList());
    private int b;
    private ast bCt;
    private aqn bCu;
    private aqm bCv;

    /* compiled from: LogProcessor.java */
    class R implements FileOperationListener {
        private apv bCw;

        a(apv apvVar) {
            this.bCw = apvVar;
        }

        @Override // def.aqn
        public final void a(String str) {
            try {
                this.bCw.h(str, atc.ja(apl.this.b()));
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    /* compiled from: BaseNetManager.java */
    public interface ArchTaskExecutor {
        URLConnection VJ();
    }

    protected apl(int i) {
        this.b = i;
    }

    private aqn a(apv apvVar) {
        try {
            if (this.bCu == null) {
                this.bCu = new R(apvVar);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return this.bCu;
    }

    private static String a(Context context, String str) {
        try {
            return ass.b.e(context, asy.a(str));
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    private static String a(Throwable th) {
        try {
            return asy.a(th);
        } catch (Throwable th2) {
            th2.printStackTrace();
            return null;
        }
    }

    public static List<b> a() {
        return c;
    }

    private static void a(apv apvVar, String str, String str2, int i) {
        apw jb = atc.jb(i);
        jb.a(0);
        asy.b(str);
        jb.a(str2);
        apvVar.a(jb);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void a(List<? extends LogInfo> list, apv apvVar) {
        if (list == null || list.size() <= 0) {
            return;
        }
        for (apw apwVar : list) {
            if (b(apwVar.b())) {
                apvVar.f(apwVar.b(), apwVar.getClass());
            } else {
                apwVar.a(2);
                apvVar.b(apwVar);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v3 */
    /* JADX WARN: Type inference failed for: r7v4, types: [def.aqm] */
    /* JADX WARN: Type inference failed for: r7v5, types: [def.aqm] */
    /* JADX WARN: Type inference failed for: r7v6, types: [def.aqm] */
    /* JADX WARN: Type inference failed for: r7v8, types: [def.aqm] */
    /* JADX WARN: Type inference failed for: r9v0, types: [def.apv] */
    /* JADX WARN: Type inference failed for: r9v1 */
    /* JADX WARN: Type inference failed for: r9v11, types: [def.aqm$b] */
    /* JADX WARN: Type inference failed for: r9v2 */
    /* JADX WARN: Type inference failed for: r9v3 */
    /* JADX WARN: Type inference failed for: r9v4, types: [def.aqm$b] */
    /* JADX WARN: Type inference failed for: r9v5, types: [def.aqm$b] */
    /* JADX WARN: Type inference failed for: r9v6, types: [def.aqm$b] */
    /* JADX WARN: Type inference failed for: r9v7 */
    /* JADX WARN: Type inference failed for: r9v8 */
    /* JADX WARN: Type inference failed for: r9v9 */
    private boolean a(Context context, String str, String str2, String str3, apv apvVar) {
        byte[] a2;
        aqm.a eg;
        OutputStream iW;
        OutputStream outputStream = null;
        try {
            try {
                try {
                    File file = new File(atc.a(context, str2));
                    if (!file.exists() && !file.mkdirs()) {
                        return false;
                    }
                    str2 = aqm.b(file, 1, 1, 20480L);
                    try {
                        str2.a(a((apv) apvVar));
                        apvVar = str2.ef(str);
                        if (apvVar != 0) {
                            if (apvVar != 0) {
                                try {
                                    apvVar.close();
                                } catch (Throwable th) {
                                    th.printStackTrace();
                                }
                            }
                            if (str2 != 0 && !str2.a()) {
                                try {
                                    str2.close();
                                } catch (Throwable th2) {
                                    th2.printStackTrace();
                                }
                            }
                            return false;
                        }
                        try {
                            a2 = asy.a(str3);
                            eg = str2.eg(str);
                            iW = eg.iW(0);
                        } catch (IOException e) {
                            e = e;
                        } catch (Throwable th3) {
                            th = th3;
                        }
                        try {
                            iW.write(a2);
                            eg.a();
                            str2.b();
                            if (iW != null) {
                                try {
                                    iW.close();
                                } catch (Throwable th4) {
                                    th4.printStackTrace();
                                }
                            }
                            if (apvVar != 0) {
                                try {
                                    apvVar.close();
                                } catch (Throwable th5) {
                                    th5.printStackTrace();
                                }
                            }
                            if (str2 != 0 && !str2.a()) {
                                try {
                                    str2.close();
                                } catch (Throwable th6) {
                                    th6.printStackTrace();
                                }
                            }
                            return true;
                        } catch (IOException e2) {
                            e = e2;
                            outputStream = iW;
                            e.printStackTrace();
                            if (outputStream != null) {
                                try {
                                    outputStream.close();
                                } catch (Throwable th7) {
                                    th7.printStackTrace();
                                }
                            }
                            if (apvVar != 0) {
                                try {
                                    apvVar.close();
                                } catch (Throwable th8) {
                                    th8.printStackTrace();
                                }
                            }
                            if (str2 != 0 && !str2.a()) {
                                str2.close();
                            }
                            return false;
                        } catch (Throwable th9) {
                            th = th9;
                            outputStream = iW;
                            if (outputStream != null) {
                                try {
                                    outputStream.close();
                                } catch (Throwable th10) {
                                    th10.printStackTrace();
                                }
                            }
                            if (apvVar != 0) {
                                try {
                                    apvVar.close();
                                } catch (Throwable th11) {
                                    th11.printStackTrace();
                                }
                            }
                            if (str2 == 0) {
                                throw th;
                            }
                            if (str2.a()) {
                                throw th;
                            }
                            try {
                                str2.close();
                                throw th;
                            } catch (Throwable th12) {
                                th12.printStackTrace();
                                throw th;
                            }
                        }
                    } catch (IOException e3) {
                        e = e3;
                        apvVar = 0;
                    } catch (Throwable th13) {
                        th = th13;
                        apvVar = 0;
                    }
                } catch (Throwable th14) {
                    th = th14;
                }
            } catch (IOException e4) {
                e = e4;
                str2 = 0;
                apvVar = 0;
            } catch (Throwable th15) {
                th = th15;
                str2 = 0;
                apvVar = 0;
            }
        } catch (Throwable th16) {
            th16.printStackTrace();
        }
    }

    private boolean b(String str) {
        if (this.bCv == null) {
            return false;
        }
        try {
            return this.bCv.c(str);
        } catch (Throwable th) {
            atb.b(th, "LogUpdateProcessor", "deleteLogData");
            return false;
        }
    }

    private static boolean b(String[] strArr, String str) {
        if (strArr != null && str != null) {
            try {
                for (String str2 : str.split("\n")) {
                    if (c(strArr, str2.trim())) {
                        return true;
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        return false;
    }

    private static List<ast> bN(Context context) {
        List<ast> list = null;
        try {
            synchronized (Looper.getMainLooper()) {
                try {
                    List<ast> a2 = new SDKDBOperation(context, false).a();
                    try {
                        return a2;
                    } catch (Throwable th) {
                        list = a2;
                        th = th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            }
            throw th;
        } catch (Throwable th3) {
            th3.printStackTrace();
            return list;
        }
    }

    private static int c(String str) {
        try {
            byte[] a2 = aqq.VQ().a(new LogUpdateRequest(asy.R(asy.a(str))));
            if (a2 == null) {
                return 0;
            }
            try {
                JSONObject jSONObject = new JSONObject(asy.a(a2));
                if (jSONObject.has("code")) {
                    return jSONObject.getInt("code");
                }
                return 0;
            } catch (JSONException e) {
                atb.b(e, "LogProcessor", "processUpdate");
                return 1;
            }
        } catch (asq e2) {
            int i = e2.b() == 27 ? 0 : 1;
            atb.b(e2, "LogProcessor", "processUpdate");
            return i;
        }
    }

    public static boolean c(String[] strArr, String str) {
        if (strArr != null && str != null) {
            try {
                String str2 = str;
                for (String str3 : strArr) {
                    str2 = str2.trim();
                    if (str2.startsWith("at ")) {
                        if (str2.contains(str3 + ".") && str2.endsWith(")")) {
                            return true;
                        }
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v3 */
    /* JADX WARN: Type inference failed for: r7v4, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r7v6, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r7v9, types: [java.io.InputStream] */
    private String d(String str) {
        ByteArrayOutputStream byteArrayOutputStream;
        ByteArrayOutputStream byteArrayOutputStream2;
        Throwable th;
        aqm.b ef;
        try {
            try {
                if (this.bCv == null || (ef = this.bCv.ef(str)) == null) {
                    return null;
                }
                str = ef.iX(0);
                try {
                    byteArrayOutputStream = new ByteArrayOutputStream();
                    try {
                        byte[] bArr = new byte[1024];
                        while (true) {
                            int read = str.read(bArr);
                            if (read == -1) {
                                break;
                            }
                            byteArrayOutputStream.write(bArr, 0, read);
                        }
                        String a2 = asy.a(byteArrayOutputStream.toByteArray());
                        try {
                            byteArrayOutputStream.close();
                        } catch (IOException e) {
                            atb.b(e, "LogProcessor", "readLog1");
                        }
                        if (str != 0) {
                            try {
                                str.close();
                            } catch (IOException e2) {
                                atb.b(e2, "LogProcessor", "readLog2");
                            }
                        }
                        return a2;
                    } catch (Throwable th2) {
                        th = th2;
                        atb.b(th, "LogProcessor", "readLog");
                        if (byteArrayOutputStream != null) {
                            try {
                                byteArrayOutputStream.close();
                            } catch (IOException e3) {
                                atb.b(e3, "LogProcessor", "readLog1");
                            }
                        }
                        if (str != 0) {
                            try {
                                str.close();
                            } catch (IOException e4) {
                                atb.b(e4, "LogProcessor", "readLog2");
                            }
                        }
                        return null;
                    }
                } catch (Throwable th3) {
                    byteArrayOutputStream2 = null;
                    th = th3;
                    if (byteArrayOutputStream2 != null) {
                        try {
                            byteArrayOutputStream2.close();
                        } catch (IOException e5) {
                            atb.b(e5, "LogProcessor", "readLog1");
                        }
                    }
                    if (str == 0) {
                        throw th;
                    }
                    try {
                        str.close();
                        throw th;
                    } catch (IOException e6) {
                        atb.b(e6, "LogProcessor", "readLog2");
                        throw th;
                    }
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (Throwable th5) {
            th = th5;
            str = 0;
            byteArrayOutputStream = null;
        }
    }

    private static String e(Context context) {
        StringBuilder sb = new StringBuilder();
        try {
            sb.append("\"key\":\"");
            sb.append(asr.f(context));
            sb.append("\",\"platform\":\"android\",\"diu\":\"");
            sb.append(asv.q(context));
            sb.append("\",\"pkg\":\"");
            sb.append(asr.c(context));
            sb.append("\",\"model\":\"");
            sb.append(Build.MODEL);
            sb.append("\",\"appname\":\"");
            sb.append(asr.b(context));
            sb.append("\",\"appversion\":\"");
            sb.append(asr.d(context));
            sb.append("\",\"sysversion\":\"");
            sb.append(Build.VERSION.RELEASE);
            sb.append("\",");
        } catch (Throwable th) {
            atb.b(th, "CInfo", "getPublicJSONInfo");
        }
        return sb.toString();
    }

    private static String f(Context context) {
        try {
            String e = e(context);
            if ("".equals(e)) {
                return null;
            }
            return ass.b.c(context, asy.a(e));
        } catch (Throwable th) {
            atb.b(th, "LogProcessor", "getPublicInfo");
            return null;
        }
    }

    private static aqm u(Context context, String str) {
        try {
            File file = new File(atc.a(context, str));
            if (file.exists() || file.mkdirs()) {
                return aqm.b(file, 1, 1, 20480L);
            }
            return null;
        } catch (Throwable th) {
            atb.b(th, "LogProcessor", "initDiskLru");
            return null;
        }
    }

    protected String a(String str) {
        return ass.b.c(str);
    }

    protected abstract String a(List<ast> list);

    final void a(Context context, Throwable th, String str, String str2) {
        String a2;
        List<ast> bN = bN(context);
        if (bN == null || bN.size() == 0 || (a2 = a(th)) == null || "".equals(a2)) {
            return;
        }
        for (ast astVar : bN) {
            if (b(astVar.WL(), a2)) {
                a(astVar, context, th, a2.replaceAll("\n", "<br/>"), str, str2);
                return;
            }
        }
        if (a2.contains("com.amap.api.col")) {
            try {
                a(new SDKInfo.a(WallpaperListActivity.dws, "1.0", "AMap_collection_1.0").d(new String[]{"com.amap.api.collection"}).WM(), context, th, a2, str, str2);
            } catch (asq e) {
                e.printStackTrace();
            }
        }
    }

    protected final void a(ast astVar) {
        this.bCt = astVar;
    }

    final void a(ast astVar, Context context, String str, String str2, String str3, String str4) {
        this.bCt = astVar;
        String a2 = arb.a();
        String g = arb.g(context, astVar);
        asr.a(context);
        if (str == null || "".equals(str)) {
            return;
        }
        int i = this.b;
        StringBuilder sb = new StringBuilder();
        if (str3 != null) {
            sb.append("class:");
            sb.append(str3);
        }
        if (str4 != null) {
            sb.append(" method:");
            sb.append(str4);
            sb.append("$<br/>");
        }
        sb.append(str2);
        String a3 = a(str2);
        String a4 = arb.a(g, a2, i, str, sb.toString());
        if (a4 == null || "".equals(a4)) {
            return;
        }
        String a5 = a(context, a4);
        String iV = atc.iV(this.b);
        synchronized (Looper.getMainLooper()) {
            apv apvVar = new LogDBOperation(context);
            a(context, a3, iV, a5, apvVar);
            a(apvVar, astVar.a(), a3, i);
        }
    }

    final void a(ast astVar, Context context, Throwable th, String str, String str2, String str3) {
        a(astVar, context, th.toString(), str, str2, str3);
    }

    protected abstract boolean a(Context context);

    protected final int b() {
        return this.b;
    }

    final void b(Context context) {
        String a2;
        List<ast> bN = bN(context);
        if (bN == null || bN.size() == 0 || (a2 = a(bN)) == null || "".equals(a2)) {
            return;
        }
        String a3 = arb.a();
        String g = arb.g(context, this.bCt);
        asr.a(context);
        int i = this.b;
        String a4 = arb.a(g, a3, i, "ANR", a2);
        if (a4 == null || "".equals(a4)) {
            return;
        }
        String a5 = a(a2);
        String a6 = a(context, a4);
        String iV = atc.iV(this.b);
        synchronized (Looper.getMainLooper()) {
            apv apvVar = new LogDBOperation(context);
            a(context, a5, iV, a6, apvVar);
            a(apvVar, this.bCt.a(), a5, i);
        }
    }

    final void c() {
        try {
            if (this.bCv == null || this.bCv.a()) {
                return;
            }
            this.bCv.close();
        } catch (Throwable th) {
            atb.b(th, "LogProcessor", "closeDiskLru");
        }
    }

    final void c(Context context) {
        String sb;
        try {
            if (a(context)) {
                synchronized (Looper.getMainLooper()) {
                    try {
                        this.bCv = u(context, atc.iV(this.b));
                    } catch (Throwable th) {
                        atb.b(th, "LogProcessor", "LogUpDateProcessor");
                    }
                    apv apvVar = new LogDBOperation(context);
                    try {
                        a(apvVar.g(2, atc.ja(this.b)), apvVar);
                    } catch (Throwable th2) {
                        atb.b(th2, "LogProcessor", "processDeleteFail");
                    }
                    List<? extends LogInfo> g = apvVar.g(0, atc.ja(this.b));
                    if (g != null && g.size() != 0) {
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append("{\"pinfo\":\"");
                        sb2.append(f(context));
                        sb2.append("\",\"els\":[");
                        boolean z = true;
                        for (apw apwVar : g) {
                            String d = d(apwVar.b());
                            if (d != null && !"".equals(d)) {
                                if (z) {
                                    z = false;
                                } else {
                                    sb2.append(",");
                                }
                                sb2.append("{\"log\":\"");
                                sb2.append(d);
                                sb2.append("||");
                                sb2.append(apwVar.c());
                                sb2.append("\"}");
                            }
                        }
                        if (z) {
                            sb = null;
                        } else {
                            sb2.append("]}");
                            sb = sb2.toString();
                        }
                        if (sb == null) {
                            return;
                        }
                        if (c(sb) == 1) {
                            int i = this.b;
                            a(g, apvVar);
                        }
                    }
                }
            }
        } catch (Throwable th3) {
            atb.b(th3, "LogProcessor", "processUpdateLog");
        }
    }
}
