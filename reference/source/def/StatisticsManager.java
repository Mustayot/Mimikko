/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ara
 * 原始类名 : StatisticsManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ara.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Build;
import def.AuthConfigManager;
import java.io.ByteArrayOutputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;

/* compiled from: StatisticsManager.java */
/* loaded from: classes3.dex */
public final class StatisticsManager {
    private static boolean a = true;

    public static void a(Context context) {
        try {
            if (c(context)) {
                StringBuffer stringBuffer = new StringBuffer();
                stringBuffer.append(new SimpleDateFormat("yyyyMMdd HHmmss").format(new Date()));
                stringBuffer.append(" ");
                stringBuffer.append(UUID.randomUUID().toString());
                stringBuffer.append(" ");
                if (stringBuffer.length() != 53) {
                    return;
                }
                byte[] a2 = asy.a(stringBuffer.toString());
                byte[] bS = bS(context);
                byte[] b = arb.b(context, atc.a, 102400);
                byte[] bArr = new byte[bS.length + b.length];
                System.arraycopy(bS, 0, bArr, 0, bS.length);
                System.arraycopy(b, 0, bArr, bS.length, b.length);
                byte[] b2 = b(context, bArr);
                byte[] bArr2 = new byte[a2.length + b2.length];
                System.arraycopy(a2, 0, bArr2, 0, a2.length);
                System.arraycopy(b2, 0, bArr2, a2.length, b2.length);
                aqq.VQ().a(new LogUpdateRequest(asy.R(bArr2), "2"));
            }
        } catch (Throwable th) {
            atb.b(th, "StatisticsManager", "updateStaticsData");
        }
    }

    public static synchronized void a(final aqz aqzVar, final Context context) {
        synchronized (ara.class) {
            aph.VI().submit(new Runnable() { // from class: def.ara.1
                @Override // java.lang.Runnable
                public final void run() {
                    arb.a(context, atc.a, 102400, aqzVar.a());
                }
            });
        }
    }

    public static synchronized void b(final List<aqz> list, final Context context) {
        synchronized (ara.class) {
            aph.VI().submit(new Runnable() { // from class: def.ara.2
                /* JADX WARN: Removed duplicated region for block: B:33:0x0059 A[EXC_TOP_SPLITTER, SYNTHETIC] */
                @Override // java.lang.Runnable
                /*
                    Code decompiled incorrectly, please refer to instructions dump.
                */
                public final void run() {
                    ByteArrayOutputStream byteArrayOutputStream;
                    Throwable th;
                    byte[] bArr = new byte[0];
                    ByteArrayOutputStream byteArrayOutputStream2 = null;
                    try {
                        try {
                            byteArrayOutputStream = new ByteArrayOutputStream();
                            try {
                                Iterator it = list.iterator();
                                while (it.hasNext()) {
                                    byteArrayOutputStream.write(((aqz) it.next()).a());
                                }
                                byte[] byteArray = byteArrayOutputStream.toByteArray();
                                try {
                                    byteArrayOutputStream.close();
                                } catch (Throwable th2) {
                                    th2.printStackTrace();
                                }
                                bArr = byteArray;
                            } catch (Throwable th3) {
                                th = th3;
                                atb.b(th, "StatisticsEntity", "applyStaticsBatch");
                                if (byteArrayOutputStream != null) {
                                    try {
                                        byteArrayOutputStream.close();
                                    } catch (Throwable th4) {
                                        th4.printStackTrace();
                                    }
                                }
                                arb.a(context, atc.a, 102400, bArr);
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
                        byteArrayOutputStream = null;
                        th = th7;
                    }
                    arb.a(context, atc.a, 102400, bArr);
                }
            });
        }
    }

    private static byte[] b(Context context, byte[] bArr) {
        try {
            return ass.b.b(context, bArr);
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static byte[] bS(Context context) {
        byte[] bArr;
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr2 = new byte[0];
        try {
            try {
                asy.a(byteArrayOutputStream, "1.2.13.6");
                asy.a(byteArrayOutputStream, "Android");
                asy.a(byteArrayOutputStream, asv.q(context));
                asy.a(byteArrayOutputStream, asv.i(context));
                asy.a(byteArrayOutputStream, asv.f(context));
                asy.a(byteArrayOutputStream, Build.MANUFACTURER);
                asy.a(byteArrayOutputStream, Build.MODEL);
                asy.a(byteArrayOutputStream, Build.DEVICE);
                asy.a(byteArrayOutputStream, asv.r(context));
                asy.a(byteArrayOutputStream, asr.c(context));
                asy.a(byteArrayOutputStream, asr.d(context));
                asy.a(byteArrayOutputStream, asr.f(context));
                byteArrayOutputStream.write(new byte[]{0});
                bArr = byteArrayOutputStream.toByteArray();
            } finally {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        } catch (Throwable th2) {
            atb.b(th2, "StatisticsManager", "getHeader");
            try {
                byteArrayOutputStream.close();
            } catch (Throwable th3) {
                th3.printStackTrace();
            }
            bArr = bArr2;
            byteArrayOutputStream = byteArrayOutputStream;
        }
        return bArr;
    }

    private static boolean c(Context context) {
        try {
            if (asv.cd(context) != 1 || !a || arb.v(context, atc.a) < 100) {
                return false;
            }
            long b = arb.b(context, "c.log");
            long time = new Date().getTime();
            if (time - b < com.mimikko.mimikkoui.analytics.bugly.a.bRh) {
                return false;
            }
            arb.a(context, time, "c.log");
            a = false;
            return true;
        } catch (Throwable th) {
            atb.b(th, "StatisticsManager", "isUpdate");
        }
        return false;
    }
}
