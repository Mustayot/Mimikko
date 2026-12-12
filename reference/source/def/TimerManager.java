/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avx
 * 原始类名 : TimerManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.RunnableScheduledFuture;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* compiled from: TimerManager.java */
/* loaded from: classes3.dex */
public class TimerManager {
    private static avx bUN = new TimerManager();
    private ScheduledThreadPoolExecutor bUK = new ScheduledThreadPoolExecutor(1);
    private ScheduledThreadPoolExecutor bUL = new ScheduledThreadPoolExecutor(1);
    private ConcurrentHashMap<Runnable, RunnableScheduledFuture> bUM = new ConcurrentHashMap<>();

    private avx() {
    }

    public static avx abH() {
        return bUN;
    }

    public void t(Runnable runnable) {
        b(runnable, 0L);
    }

    public void u(Runnable runnable) {
        b(runnable, 0L);
    }

    public void b(Runnable runnable, long j) {
        v(runnable);
        this.bUM.put(runnable, (RunnableScheduledFuture) this.bUK.schedule(runnable, j, TimeUnit.MILLISECONDS));
    }

    public void v(Runnable runnable) {
        RunnableScheduledFuture runnableScheduledFuture = this.bUM.get(runnable);
        if (runnableScheduledFuture != null) {
            this.bUK.remove(runnableScheduledFuture);
        }
    }

    public void c(Runnable runnable, long j) {
        w(runnable);
        this.bUM.put(runnable, (RunnableScheduledFuture) this.bUL.schedule(runnable, j, TimeUnit.MILLISECONDS));
    }

    public void w(Runnable runnable) {
        RunnableScheduledFuture runnableScheduledFuture = this.bUM.get(runnable);
        if (runnableScheduledFuture != null) {
            runnableScheduledFuture.cancel(false);
            this.bUL.remove(runnableScheduledFuture);
        }
    }

    public ConcurrentHashMap<Runnable, RunnableScheduledFuture> abI() {
        return this.bUM;
    }
}
