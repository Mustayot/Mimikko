package com.tencent.sonic.sdk;

import android.support.annotation.NonNull;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/* loaded from: classes2.dex */
class SonicSessionThreadPool {
    private static final String TAG = "SonicSdk_SonicSessionThreadPool";
    private static final SonicSessionThreadPool sInstance = new SonicSessionThreadPool();
    private final ExecutorService executorServiceImpl = new ThreadPoolExecutor(1, 6, 60, TimeUnit.SECONDS, new SynchronousQueue(), new SessionThreadFactory());

    private static class SessionThreadFactory implements ThreadFactory {
        private static final String NAME_PREFIX = "pool-sonic-session-thread-";
        private final ThreadGroup group;
        private final AtomicInteger threadNumber = new AtomicInteger(1);

        SessionThreadFactory() {
            SecurityManager securityManager = System.getSecurityManager();
            this.group = securityManager != null ? securityManager.getThreadGroup() : Thread.currentThread().getThreadGroup();
        }

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(@NonNull Runnable runnable) {
            Thread thread = new Thread(this.group, runnable, NAME_PREFIX + this.threadNumber.getAndIncrement(), 0L);
            if (thread.isDaemon()) {
                thread.setDaemon(false);
            }
            if (thread.getPriority() != 5) {
                thread.setPriority(5);
            }
            return thread;
        }
    }

    private SonicSessionThreadPool() {
    }

    private boolean execute(Runnable runnable) {
        try {
            this.executorServiceImpl.execute(runnable);
            return true;
        } catch (Throwable th) {
            SonicUtils.log(TAG, 6, "execute task error:" + th.getMessage());
            return false;
        }
    }

    static boolean postTask(Runnable runnable) {
        return sInstance.execute(runnable);
    }
}
