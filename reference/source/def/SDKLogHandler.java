/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aph
 * 原始类名 : SDKLogHandler
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aph.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Looper;
import java.lang.Thread;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;

/* compiled from: SDKLogHandler.java */
/* loaded from: classes3.dex */
public final class SDKLogHandler extends BasicLogHandler implements Thread.UncaughtExceptionHandler {
    private static ExecutorService bCo;
    private static Set<Integer> bCp = Collections.synchronizedSet(new HashSet());
    private static final ThreadFactory bCq = new ThreadFactory() { // from class: def.aph.2
        private final AtomicInteger a = new AtomicInteger(1);

        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return new Thread(runnable, "pama#" + this.a.getAndIncrement());
        }
    };
    private Context d;

    /* compiled from: SDKLogHandler.java */
    static class R implements NetCompleteListener {
        private Context a;

        a(Context context) {
            this.a = context;
        }

        @Override // def.aqu
        public final void a() {
            try {
                atc.b(this.a);
            } catch (Throwable th) {
                atb.b(th, "LogNetListener", "onNetCompleted");
            }
        }
    }

    private aph(Context context) {
        this.d = context;
        aqt.a(new R(context));
        try {
            this.bCO = Thread.getDefaultUncaughtExceptionHandler();
            if (this.bCO == null) {
                Thread.setDefaultUncaughtExceptionHandler(this);
                this.c = true;
                return;
            }
            String obj = this.bCO.toString();
            if (obj.indexOf("com.amap.api") == -1 && obj.indexOf("com.loc") == -1) {
                Thread.setDefaultUncaughtExceptionHandler(this);
                this.c = true;
                return;
            }
            this.c = false;
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public static synchronized ExecutorService VI() {
        ExecutorService executorService;
        synchronized (aph.class) {
            try {
                if (bCo == null || bCo.isShutdown()) {
                    bCo = Executors.newSingleThreadExecutor(bCq);
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
            executorService = bCo;
        }
        return executorService;
    }

    public static synchronized aph a(Context context, ast astVar) throws AMapCoreException {
        synchronized (aph.class) {
            if (astVar == null) {
                throw new AMapCoreException("sdk info is null");
            }
            if (astVar.a() == null || "".equals(astVar.a())) {
                throw new AMapCoreException("sdk name is invalid");
            }
            try {
            } catch (Throwable th) {
                th.printStackTrace();
            }
            if (!bCp.add(Integer.valueOf(astVar.hashCode()))) {
                return (aph) atb.bGM;
            }
            if (atb.bGM == null) {
                atb.bGM = new SDKLogHandler(context);
            } else {
                atb.bGM.c = false;
            }
            atb.bGM.a(context, astVar, atb.bGM.c);
            return (aph) atb.bGM;
        }
    }

    public static synchronized void a() {
        synchronized (aph.class) {
            try {
                if (bCo != null) {
                    bCo.shutdown();
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
            try {
                if (atb.bGM != null && Thread.getDefaultUncaughtExceptionHandler() == atb.bGM && atb.bGM.bCO != null) {
                    Thread.setDefaultUncaughtExceptionHandler(atb.bGM.bCO);
                }
                atb.bGM = null;
            } catch (Throwable th2) {
                th2.printStackTrace();
            }
        }
    }

    public static void a(ast astVar, String str, String str2) {
        if (atb.bGM != null) {
            atb.bGM.b(astVar, str, str2);
        }
    }

    public static void a(Throwable th, String str, String str2) {
        if (atb.bGM != null) {
            atb.bGM.a(th, 1, str, str2);
        }
    }

    @Override // def.atb
    protected final void a(final Context context, final ast astVar, final boolean z) {
        try {
            ExecutorService VI = VI();
            if (VI != null && !VI.isShutdown()) {
                VI.submit(new Runnable() { // from class: def.aph.1
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            synchronized (Looper.getMainLooper()) {
                                new SDKDBOperation(context, true).a(astVar);
                            }
                            if (z) {
                                synchronized (Looper.getMainLooper()) {
                                    apy apyVar = new UpdateLogDBOperation(context);
                                    apz apzVar = new UpdateLogInfo();
                                    apzVar.c(true);
                                    apzVar.a(true);
                                    apzVar.b(true);
                                    apyVar.a(apzVar);
                                }
                                atc.a(aph.this.d);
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

    @Override // def.atb
    protected final void a(Throwable th, int i, String str, String str2) {
        atc.a(this.d, th, i, str, str2);
    }

    @Override // def.atb
    protected final void b(ast astVar, String str, String str2) {
        atc.a(this.d, astVar, str, str2);
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public final void uncaughtException(Thread thread, Throwable th) {
        if (th == null) {
            return;
        }
        a(th, 0, null, null);
        if (this.bCO != null) {
            try {
                Thread.setDefaultUncaughtExceptionHandler(this.bCO);
            } catch (Throwable unused) {
            }
            this.bCO.uncaughtException(thread, th);
        }
    }
}
