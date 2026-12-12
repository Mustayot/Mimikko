/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqy
 * 原始类名 : OfflineLocManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import def.DiskLruCache;
import def.AuthConfigManager;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;

/* compiled from: OfflineLocManager.java */
/* loaded from: classes3.dex */
public class OfflineLocManager {
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v11, types: [int] */
    /* JADX WARN: Type inference failed for: r1v12 */
    /* JADX WARN: Type inference failed for: r1v13 */
    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v15 */
    /* JADX WARN: Type inference failed for: r1v16 */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v3, types: [def.aqm] */
    /* JADX WARN: Type inference failed for: r1v4, types: [def.aqm] */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r1v7 */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference failed for: r1v9, types: [java.io.File] */
    private static String a(String str) {
        aqm aqmVar;
        boolean z;
        StringBuilder sb = new StringBuilder();
        ?? r1 = 0;
        r1 = 0;
        r1 = 0;
        r1 = 0;
        try {
            try {
                try {
                    z = true;
                    aqmVar = aqm.b(new File(str), 1, 1, 204800L);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            } catch (IOException e) {
                e = e;
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
            aqmVar = r1;
        }
        try {
            r1 = new File(str);
            if (r1.exists()) {
                for (String str2 : r1.list()) {
                    if (str2.contains(".0")) {
                        String a = asy.a(arb.a(aqmVar, str2.split("\\.")[0]));
                        if (z) {
                            z = false;
                        } else {
                            sb.append(",");
                        }
                        sb.append("{\"log\":\"");
                        sb.append(a);
                        sb.append("\"}");
                    }
                }
            }
        } catch (IOException e2) {
            e = e2;
            r1 = aqmVar;
            atb.b(e, "StatisticsManager", "getContent");
            if (r1 != 0) {
                r1.close();
                r1 = r1;
            }
            return sb.toString();
        } catch (Throwable th4) {
            th = th4;
            if (aqmVar != null) {
                try {
                    aqmVar.close();
                } catch (Throwable th5) {
                    th5.printStackTrace();
                }
            }
            throw th;
        }
        if (aqmVar != null) {
            aqmVar.close();
            r1 = r1;
        }
        return sb.toString();
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x0066  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x0097 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:23:0x0098 A[Catch: Throwable -> 0x00bc, TRY_LEAVE, TryCatch #2 {Throwable -> 0x00bc, blocks: (B:2:0x0000, B:6:0x0007, B:17:0x0056, B:20:0x0091, B:23:0x0098, B:25:0x0067, B:28:0x003d, B:41:0x00bb, B:46:0x00b8, B:43:0x00b3), top: B:1:0x0000, inners: #6 }] */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0067 A[Catch: Throwable -> 0x00bc, TryCatch #2 {Throwable -> 0x00bc, blocks: (B:2:0x0000, B:6:0x0007, B:17:0x0056, B:20:0x0091, B:23:0x0098, B:25:0x0067, B:28:0x003d, B:41:0x00bb, B:46:0x00b8, B:43:0x00b3), top: B:1:0x0000, inners: #6 }] */
    /* JADX WARN: Removed duplicated region for block: B:42:0x00b3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void a(Context context) {
        FileOutputStream fileOutputStream;
        String a;
        try {
            if (bR(context)) {
                long currentTimeMillis = System.currentTimeMillis();
                FileOutputStream fileOutputStream2 = null;
                String str = null;
                try {
                    File file = new File(atc.a(context, "f.log"));
                    if (!file.getParentFile().exists()) {
                        file.getParentFile().mkdirs();
                    }
                    fileOutputStream = new FileOutputStream(file);
                    try {
                        try {
                            fileOutputStream.write(asy.a(String.valueOf(currentTimeMillis)));
                            try {
                                fileOutputStream.close();
                            } catch (Throwable th) {
                                th = th;
                                th.printStackTrace();
                                a = a(atc.a(context, atc.b));
                                if (TextUtils.isEmpty(a)) {
                                }
                                if (TextUtils.isEmpty(str)) {
                                }
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            atb.b(th, "OfflineLocManager", "updateLogUpdateTime");
                            if (fileOutputStream != null) {
                                try {
                                    fileOutputStream.close();
                                } catch (Throwable th3) {
                                    th = th3;
                                    th.printStackTrace();
                                    a = a(atc.a(context, atc.b));
                                    if (TextUtils.isEmpty(a)) {
                                    }
                                    if (TextUtils.isEmpty(str)) {
                                    }
                                }
                            }
                            a = a(atc.a(context, atc.b));
                            if (TextUtils.isEmpty(a)) {
                            }
                            if (TextUtils.isEmpty(str)) {
                            }
                        }
                    } catch (Throwable th4) {
                        th = th4;
                        fileOutputStream2 = fileOutputStream;
                        if (fileOutputStream2 != null) {
                            try {
                                fileOutputStream2.close();
                            } catch (Throwable th5) {
                                th5.printStackTrace();
                            }
                        }
                        throw th;
                    }
                } catch (Throwable th6) {
                    th = th6;
                    fileOutputStream = null;
                }
                a = a(atc.a(context, atc.b));
                if (TextUtils.isEmpty(a)) {
                    str = "{\"pinfo\":\"" + ass.b.c(context, asy.a(e(context))) + "\",\"els\":[" + a + "]}";
                }
                if (TextUtils.isEmpty(str)) {
                    aqq.VQ().a(new LogUpdateRequest(asy.R(asy.a(str)), "6"));
                }
            }
        } catch (Throwable th7) {
            atb.b(th7, "OfflineLocManager", "updateOfflineLocData");
        }
    }

    public static synchronized void a(final aqx aqxVar, final Context context) {
        synchronized (aqy.class) {
            aph.VI().submit(new Runnable() { // from class: def.aqy.1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.lang.Runnable
                public final void run() {
                    aqm aqmVar;
                    byte[] a;
                    aqm.a eg;
                    OutputStream iW;
                    synchronized (aqy.class) {
                        OutputStream outputStream = null;
                        outputStream = null;
                        outputStream = null;
                        r1 = null;
                        OutputStream outputStream2 = null;
                        outputStream = null;
                        try {
                            try {
                                a = aqx.this.a();
                                aqmVar = aqm.b(new File(atc.a(context, atc.b)), 1, 1, 204800L);
                                try {
                                    eg = aqmVar.eg(Long.toString(System.currentTimeMillis()));
                                    iW = eg.iW(0);
                                } catch (Throwable th) {
                                    th = th;
                                }
                            } catch (Throwable th2) {
                                th = th2;
                            }
                        } catch (Throwable th3) {
                            th = th3;
                            aqmVar = null;
                        }
                        try {
                            iW.write(a);
                            eg.a();
                            aqmVar.b();
                            if (iW != null) {
                                try {
                                    iW.close();
                                } catch (Throwable th4) {
                                    th4.printStackTrace();
                                    outputStream = th4;
                                }
                            }
                            if (aqmVar != null) {
                                try {
                                    aqmVar.close();
                                } catch (Throwable th5) {
                                    th = th5;
                                    th.printStackTrace();
                                }
                            }
                        } catch (Throwable th6) {
                            th = th6;
                            outputStream2 = iW;
                            atb.b(th, "OfflineLocManager", "applyOfflineLocEntity");
                            outputStream = outputStream2;
                            if (outputStream2 != null) {
                                try {
                                    outputStream2.close();
                                    outputStream = outputStream2;
                                } catch (Throwable th7) {
                                    th7.printStackTrace();
                                    outputStream = th7;
                                }
                            }
                            if (aqmVar != null) {
                                try {
                                    aqmVar.close();
                                } catch (Throwable th8) {
                                    th = th8;
                                    th.printStackTrace();
                                }
                            }
                        }
                    }
                }
            });
        }
    }

    private static int bP(Context context) {
        try {
            File file = new File(atc.a(context, atc.b));
            if (file.exists()) {
                return file.list().length;
            }
            return 0;
        } catch (Throwable th) {
            atb.b(th, "OfflineLocManager", "getFileNum");
            return 0;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:38:0x0065 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static long bQ(Context context) {
        FileInputStream fileInputStream;
        Throwable th;
        Throwable th2;
        File file = new File(atc.a(context, "f.log"));
        if (!file.exists()) {
            return 0L;
        }
        try {
            try {
                fileInputStream = new FileInputStream(file);
                try {
                    byte[] bArr = new byte[fileInputStream.available()];
                    fileInputStream.read(bArr);
                    long parseLong = Long.parseLong(asy.a(bArr));
                    try {
                        fileInputStream.close();
                    } catch (Throwable th3) {
                        th3.printStackTrace();
                    }
                    return parseLong;
                } catch (Throwable th4) {
                    th2 = th4;
                    atb.b(th2, "OfflineLocManager", "getUpdateTime");
                    try {
                        if (file.exists()) {
                            file.delete();
                        }
                    } catch (Throwable th5) {
                        th5.printStackTrace();
                    }
                    if (fileInputStream != null) {
                        try {
                            fileInputStream.close();
                        } catch (Throwable th6) {
                            th6.printStackTrace();
                        }
                    }
                    return System.currentTimeMillis();
                }
            } catch (Throwable th7) {
                th = th7;
                if (fileInputStream != null) {
                    try {
                        fileInputStream.close();
                    } catch (Throwable th8) {
                        th8.printStackTrace();
                    }
                }
                throw th;
            }
        } catch (Throwable th9) {
            fileInputStream = null;
            th = th9;
            if (fileInputStream != null) {
            }
            throw th;
        }
    }

    private static boolean bR(Context context) {
        try {
            if (asv.cd(context) == 1) {
                if (System.currentTimeMillis() - bQ(context) > 604800000) {
                    return true;
                }
                return bP(context) >= 100;
            }
        } catch (Throwable th) {
            atb.b(th, "StatisticsManager", "isUpdate");
        }
        return false;
    }

    private static String e(Context context) {
        StringBuilder sb = new StringBuilder();
        try {
            sb.append("\"key\":\"");
            sb.append(asr.f(context));
            sb.append("\",\"platform\":\"android\",\"diu\":\"");
            sb.append(asv.q(context));
            sb.append("\",\"mac\":\"");
            sb.append(asv.i(context));
            sb.append("\",\"tid\":\"");
            sb.append(asv.f(context));
            sb.append("\",\"manufacture\":\"");
            sb.append(Build.MANUFACTURER);
            sb.append("\",\"device\":\"");
            sb.append(Build.DEVICE);
            sb.append("\",\"sim\":\"");
            sb.append(asv.r(context));
            sb.append("\",\"pkg\":\"");
            sb.append(asr.c(context));
            sb.append("\",\"model\":\"");
            sb.append(Build.MODEL);
            sb.append("\",\"appversion\":\"");
            sb.append(asr.d(context));
            sb.append("\"");
        } catch (Throwable th) {
            atb.b(th, "CInfo", "getPublicJSONInfo");
        }
        return sb.toString();
    }
}
