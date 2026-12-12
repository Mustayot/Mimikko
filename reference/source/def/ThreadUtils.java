/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhp
 * 原始类名 : ThreadUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.Looper;
import android.support.annotation.NonNull;
import java.util.concurrent.Executor;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* compiled from: ThreadUtils.java */
/* loaded from: classes3.dex */
public class ThreadUtils {
    private static final int KEEP_ALIVE = 1;
    private static Handler aK;
    private static final int ni = Runtime.getRuntime().availableProcessors();
    private static final int CORE_POOL_SIZE = ni + 1;
    private static final int MAXIMUM_POOL_SIZE = (ni * 2) + 1;
    public static final Executor THREAD_POOL_EXECUTOR = new ThreadPoolExecutor(CORE_POOL_SIZE, MAXIMUM_POOL_SIZE, 1, TimeUnit.SECONDS, new LinkedBlockingQueue());

    public static void execute(Runnable runnable) {
        if (runnable == null) {
            return;
        }
        THREAD_POOL_EXECUTOR.execute(runnable);
    }

    public static void b(@NonNull final Runnable runnable, int i) {
        d(new Runnable() { // from class: def.-$$Lambda$bhp$DRLHW0s6Cfw4YOGQ7-ToabTSW2s
            @Override // java.lang.Runnable
            public final void run() {
                bhp.execute(runnable);
            }
        }, i);
    }

    public static void F(Runnable runnable) {
        d(runnable, 0L);
    }

    public static void d(Runnable runnable, long j) {
        if (runnable == null) {
            return;
        }
        vQ().postDelayed(runnable, j);
    }

    public static void G(Runnable runnable) {
        if (runnable == null) {
            return;
        }
        vQ().removeCallbacks(runnable);
    }

    public static Handler vQ() {
        if (aK == null) {
            aK = new Handler(Looper.getMainLooper());
        }
        return aK;
    }
}
