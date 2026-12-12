/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.asd
 * 原始类名 : RollBackDynamic
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/asd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import def.AuthUtil;

/* compiled from: RollBackDynamic.java */
/* loaded from: classes3.dex */
public final class RollBackDynamic {
    private static boolean a = false;
    private static boolean b = false;
    private static boolean c = false;
    private static boolean d = false;
    private static int e = 0;
    private static int f = 0;
    private static boolean g = true;
    private static boolean h = false;

    public static void a(Context context) {
        try {
            if (c && !a) {
                arz.a.a(context, "loc", "startMark", arz.a.b(context, "loc", "startMark", 0) + 1);
                a = true;
            }
        } catch (Throwable th) {
            asj.b(th, "RollBackDynamic", "AddStartMark");
        }
    }

    private static void a(Context context, int i) {
        try {
            if (c) {
                arz.a.a(context, "loc", "endMark", i);
                arz.a.a(context, "loc", "startMark", i);
            }
        } catch (Throwable th) {
            asj.b(th, "RollBackDynamic", "resetMark");
        }
    }

    public static void a(Context context, String str, String str2) {
        try {
            aqb.a(context, str);
            asc.a("dexrollbackstatistics", "RollBack because of " + str2);
        } catch (Throwable th) {
            asj.b(th, "RollBackDynamic", "rollBackDynamicFile");
        }
    }

    public static void b(Context context) {
        try {
            if (!d) {
                h(context, asj.ej("loc"));
                d = true;
            }
            if (c && !b) {
                arz.a.a(context, "loc", "endMark", arz.a.b(context, "loc", "endMark", 0) + 1);
                b = true;
            }
        } catch (Throwable th) {
            asj.b(th, "RollBackDynamic", "AddEndMark");
        }
    }

    public static boolean bR(Context context) {
        try {
            if (c) {
                return arz.a.d(context, "loc", "isload", true);
            }
            return false;
        } catch (Throwable th) {
            asj.b(th, "RollBackDynamic", "isLoad");
            return true;
        }
    }

    public static synchronized boolean c(Context context) {
        synchronized (asd.class) {
            try {
            } catch (Throwable th) {
                asj.b(th, "RollBackDynamic", "checkMark");
            }
            if (!c) {
                return false;
            }
            if (h) {
                return g;
            }
            if (e == 0) {
                e = arz.a.b(context, "loc", "startMark", 0);
            }
            if (f == 0) {
                f = arz.a.b(context, "loc", "endMark", 0);
            }
            if (!a && !b) {
                if (e < f) {
                    a(context, 0);
                    g = true;
                }
                if (e - f > 0 && e > 99) {
                    a(context, 0);
                    g = true;
                }
                if (e - f > 0 && e < 99) {
                    a(context, -2);
                    g = false;
                }
                if (e - f > 0 && f < 0) {
                    a(context, "loc", "checkMark");
                    g = false;
                }
            }
            arz.a.c(context, "loc", "isload", g);
            h = true;
            return g;
        }
    }

    public static void h(Context context, ast astVar) {
        if (d) {
            return;
        }
        c = aqb.b(context, astVar);
        d = true;
        if (c || !asj.c()) {
            return;
        }
        aqb.a(context, "loc");
        asc.a("dexrollbackstatistics", "RollBack because of version error");
    }
}
