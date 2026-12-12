/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.atc
 * 原始类名 : Log
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/atc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import def.LogProcessor;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.RejectedExecutionException;

/* compiled from: Log.java */
/* loaded from: classes3.dex */
public final class Log {
    public static final String a = "e";
    public static final String b = "f";
    private static String c = "/a/";
    private static String d = "b";
    private static String e = "c";
    private static String f = "d";

    public static String a(Context context, String str) {
        return context.getFilesDir().getAbsolutePath() + c + str;
    }

    static void a(Context context) {
        try {
            apl jc = jc(2);
            if (jc == null) {
                return;
            }
            jc.b(context);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    static void a(final Context context, final ast astVar, final String str, final String str2) {
        ExecutorService VI;
        try {
            if (astVar.e() && (VI = aph.VI()) != null && !VI.isShutdown()) {
                VI.submit(new Runnable() { // from class: def.atc.1
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            Context context2 = context;
                            apl jc = atc.jc(1);
                            if (TextUtils.isEmpty(str2)) {
                                jc.a(astVar, context, new Throwable("gpsstatistics"), str, (String) null, (String) null);
                            } else {
                                jc.a(astVar, context, str2, str, (String) null, (String) null);
                            }
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
            }
        } catch (RejectedExecutionException unused) {
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    static void a(final Context context, final Throwable th, final int i, final String str, final String str2) {
        try {
            ExecutorService VI = aph.VI();
            if (VI != null && !VI.isShutdown()) {
                VI.submit(new Runnable() { // from class: def.atc.2
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            Context context2 = context;
                            apl jc = atc.jc(i);
                            if (jc == null) {
                                return;
                            }
                            jc.a(context, th, str, str2);
                        } catch (Throwable th2) {
                            th2.printStackTrace();
                        }
                    }
                });
            }
        } catch (RejectedExecutionException unused) {
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    static void b(final Context context) {
        try {
            ExecutorService VI = aph.VI();
            if (VI != null && !VI.isShutdown()) {
                VI.submit(new Runnable() { // from class: def.atc.3
                    @Override // java.lang.Runnable
                    public final void run() {
                        apl aplVar;
                        apl aplVar2;
                        Throwable th;
                        apl aplVar3;
                        apl aplVar4;
                        Throwable th2;
                        apl aplVar5 = null;
                        try {
                            try {
                                Context context2 = context;
                                aplVar3 = atc.jc(0);
                                try {
                                    Context context3 = context;
                                    aplVar = atc.jc(1);
                                    try {
                                        Context context4 = context;
                                        aplVar2 = atc.jc(2);
                                        try {
                                            try {
                                                aplVar3.c(context);
                                                aplVar.c(context);
                                                aplVar2.c(context);
                                                ara.a(context);
                                                aqy.a(context);
                                                List<apl.b> a2 = apl.a();
                                                if (a2.size() > 0) {
                                                    Iterator<apl.b> it = a2.iterator();
                                                    while (it.hasNext()) {
                                                        it.next();
                                                        try {
                                                            Context context5 = context;
                                                        } catch (Throwable unused) {
                                                        }
                                                    }
                                                }
                                                if (aplVar3 != null) {
                                                    aplVar3.c();
                                                }
                                                if (aplVar != null) {
                                                    aplVar.c();
                                                }
                                                if (aplVar2 != null) {
                                                    aplVar2.c();
                                                }
                                            } catch (RejectedExecutionException unused2) {
                                                aplVar5 = aplVar;
                                                if (aplVar3 != null) {
                                                    aplVar3.c();
                                                }
                                                if (aplVar5 != null) {
                                                    aplVar5.c();
                                                }
                                                if (aplVar2 != null) {
                                                    aplVar2.c();
                                                }
                                            }
                                        } catch (Throwable th3) {
                                            th = th3;
                                            atb.b(th, "Log", "processLog");
                                            if (aplVar3 != null) {
                                                aplVar3.c();
                                            }
                                            if (aplVar != null) {
                                                aplVar.c();
                                            }
                                            if (aplVar2 != null) {
                                                aplVar2.c();
                                            }
                                        }
                                    } catch (RejectedExecutionException unused3) {
                                        aplVar2 = null;
                                    } catch (Throwable th4) {
                                        aplVar2 = null;
                                        th = th4;
                                    }
                                } catch (RejectedExecutionException unused4) {
                                    aplVar2 = null;
                                } catch (Throwable th5) {
                                    aplVar2 = null;
                                    th = th5;
                                    aplVar = null;
                                }
                            } catch (Throwable th6) {
                                th2 = th6;
                            }
                        } catch (RejectedExecutionException unused5) {
                            aplVar3 = null;
                            aplVar2 = null;
                        } catch (Throwable th7) {
                            aplVar = null;
                            aplVar2 = null;
                            th = th7;
                            aplVar3 = null;
                        }
                    }
                });
            }
        } catch (Throwable th) {
            atb.b(th, "Log", "processLog");
        }
    }

    public static String iV(int i) {
        switch (i) {
            case 0:
                return e;
            case 1:
                return d;
            case 2:
                return f;
            default:
                return "";
        }
    }

    public static Class<? extends LogInfo> ja(int i) {
        switch (i) {
            case 0:
                return apr.class;
            case 1:
                return apt.class;
            case 2:
                return apq.class;
            default:
                return null;
        }
    }

    public static apw jb(int i) {
        switch (i) {
            case 0:
                return new CrashLogInfo();
            case 1:
                return new ExceptionLogInfo();
            case 2:
                return new ANRLogInfo();
            default:
                return null;
        }
    }

    static apl jc(int i) {
        switch (i) {
            case 0:
                return new CrashLogProcessor(i);
            case 1:
                return new ExceptionLogProcessor(i);
            case 2:
                return new AnrLogProcessor(i);
            default:
                return null;
        }
    }
}
