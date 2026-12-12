/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nk
 * 原始类名 : GlideExecutor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Process;
import android.os.StrictMode;
import android.support.annotation.NonNull;
import android.support.annotation.VisibleForTesting;
import android.util.Log;
import java.util.Collection;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;
import java.util.concurrent.PriorityBlockingQueue;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* compiled from: GlideExecutor.java */
/* loaded from: classes.dex */
public final class GlideExecutor implements ExecutorService {
    private static final String TAG = "GlideExecutor";
    private static final long aCA = TimeUnit.SECONDS.toMillis(10);
    private static final int aCB = 4;
    private static volatile int aCC = 0;
    private static final String aCv = "source";
    private static final String aCw = "disk-cache";
    private static final int aCx = 1;
    private static final String aCy = "source-unlimited";
    private static final String aCz = "animation";
    private final ExecutorService aCD;

    /* compiled from: GlideExecutor.java */
    public interface ArchTaskExecutor {
        public static final b aCJ = new ArchTaskExecutor() { // from class: def.nk.b.1
            @Override // def.nk.b
            public void m(Throwable th) {
            }
        };
        public static final b aCK = new ArchTaskExecutor() { // from class: def.nk.b.2
            @Override // def.nk.b
            public void m(Throwable th) {
                if (th == null || !Log.isLoggable(nk.TAG, 6)) {
                    return;
                }
                Log.e(nk.TAG, "Request threw uncaught throwable", th);
            }
        };
        public static final b aCL = new ArchTaskExecutor() { // from class: def.nk.b.3
            @Override // def.nk.b
            public void m(Throwable th) {
                if (th != null) {
                    throw new RuntimeException("Request threw uncaught throwable", th);
                }
            }
        };
        public static final b aCM = aCK;

        void m(Throwable th);
    }

    public static nk yB() {
        return a(1, aCw, b.aCM);
    }

    public static nk a(b bVar) {
        return a(1, aCw, bVar);
    }

    public static nk a(int i, String str, b bVar) {
        return new GlideExecutor(new ThreadPoolExecutor(i, i, 0L, TimeUnit.MILLISECONDS, new PriorityBlockingQueue(), new R(str, bVar, true)));
    }

    public static nk yC() {
        return b(yF(), "source", b.aCM);
    }

    public static nk b(b bVar) {
        return b(yF(), "source", bVar);
    }

    public static nk b(int i, String str, b bVar) {
        return new GlideExecutor(new ThreadPoolExecutor(i, i, 0L, TimeUnit.MILLISECONDS, new PriorityBlockingQueue(), new R(str, bVar, false)));
    }

    public static nk yD() {
        return new GlideExecutor(new ThreadPoolExecutor(0, Integer.MAX_VALUE, aCA, TimeUnit.MILLISECONDS, new SynchronousQueue(), new R(aCy, b.aCM, false)));
    }

    public static nk yE() {
        return a(yF() >= 4 ? 2 : 1, b.aCM);
    }

    public static nk a(int i, b bVar) {
        return new GlideExecutor(new ThreadPoolExecutor(0, i, aCA, TimeUnit.MILLISECONDS, new PriorityBlockingQueue(), new R(aCz, bVar, true)));
    }

    @VisibleForTesting
    nk(ExecutorService executorService) {
        this.aCD = executorService;
    }

    @Override // java.util.concurrent.Executor
    public void execute(@NonNull Runnable runnable) {
        this.aCD.execute(runnable);
    }

    @Override // java.util.concurrent.ExecutorService
    @NonNull
    public Future<?> submit(@NonNull Runnable runnable) {
        return this.aCD.submit(runnable);
    }

    @Override // java.util.concurrent.ExecutorService
    @NonNull
    public <T> List<Future<T>> invokeAll(@NonNull Collection<? extends Callable<T>> collection) throws InterruptedException {
        return this.aCD.invokeAll(collection);
    }

    @Override // java.util.concurrent.ExecutorService
    @NonNull
    public <T> List<Future<T>> invokeAll(@NonNull Collection<? extends Callable<T>> collection, long j, @NonNull TimeUnit timeUnit) throws InterruptedException {
        return this.aCD.invokeAll(collection, j, timeUnit);
    }

    @Override // java.util.concurrent.ExecutorService
    @NonNull
    public <T> T invokeAny(@NonNull Collection<? extends Callable<T>> collection) throws InterruptedException, ExecutionException {
        return (T) this.aCD.invokeAny(collection);
    }

    @Override // java.util.concurrent.ExecutorService
    public <T> T invokeAny(@NonNull Collection<? extends Callable<T>> collection, long j, @NonNull TimeUnit timeUnit) throws InterruptedException, ExecutionException, TimeoutException {
        return (T) this.aCD.invokeAny(collection, j, timeUnit);
    }

    @Override // java.util.concurrent.ExecutorService
    @NonNull
    public <T> Future<T> submit(@NonNull Runnable runnable, T t) {
        return this.aCD.submit(runnable, t);
    }

    @Override // java.util.concurrent.ExecutorService
    public <T> Future<T> submit(@NonNull Callable<T> callable) {
        return this.aCD.submit(callable);
    }

    @Override // java.util.concurrent.ExecutorService
    public void shutdown() {
        this.aCD.shutdown();
    }

    @Override // java.util.concurrent.ExecutorService
    @NonNull
    public List<Runnable> shutdownNow() {
        return this.aCD.shutdownNow();
    }

    @Override // java.util.concurrent.ExecutorService
    public boolean isShutdown() {
        return this.aCD.isShutdown();
    }

    @Override // java.util.concurrent.ExecutorService
    public boolean isTerminated() {
        return this.aCD.isTerminated();
    }

    @Override // java.util.concurrent.ExecutorService
    public boolean awaitTermination(long j, @NonNull TimeUnit timeUnit) throws InterruptedException {
        return this.aCD.awaitTermination(j, timeUnit);
    }

    public String toString() {
        return this.aCD.toString();
    }

    public static int yF() {
        if (aCC == 0) {
            aCC = Math.min(4, nl.availableProcessors());
        }
        return aCC;
    }

    /* compiled from: GlideExecutor.java */
    private static final class R implements ThreadFactory {
        private static final int aCE = 9;
        final b aCF;
        final boolean aCG;
        private int aCH;
        private final String name;

        a(String str, b bVar, boolean z) {
            this.name = str;
            this.aCF = bVar;
            this.aCG = z;
        }

        @Override // java.util.concurrent.ThreadFactory
        public synchronized Thread newThread(@NonNull Runnable runnable) {
            Thread thread;
            thread = new Thread(runnable, "glide-" + this.name + "-thread-" + this.aCH) { // from class: def.nk.a.1
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    Process.setThreadPriority(9);
                    if (a.this.aCG) {
                        StrictMode.setThreadPolicy(new StrictMode.ThreadPolicy.Builder().detectNetwork().penaltyDeath().build());
                    }
                    try {
                        super.run();
                    } catch (Throwable th) {
                        a.this.aCF.m(th);
                    }
                }
            };
            this.aCH = this.aCH + 1;
            return thread;
        }
    }
}
