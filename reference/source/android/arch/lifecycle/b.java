package android.arch.lifecycle;

import android.support.annotation.MainThread;
import android.support.annotation.NonNull;
import android.support.annotation.RestrictTo;
import android.support.annotation.VisibleForTesting;
import android.support.annotation.WorkerThread;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicBoolean;

/* compiled from: ComputableLiveData.java */
@RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
/* loaded from: classes.dex */
public abstract class b<T> {
    private final LiveData<T> bj;
    private AtomicBoolean bk;
    private AtomicBoolean bl;

    @VisibleForTesting
    final Runnable bm;

    @VisibleForTesting
    final Runnable bn;
    private final Executor mExecutor;

    @WorkerThread
    protected abstract T compute();

    public b() {
        this(def.b.U());
    }

    public b(@NonNull Executor executor) {
        this.bk = new AtomicBoolean(true);
        this.bl = new AtomicBoolean(false);
        this.bm = new Runnable() { // from class: android.arch.lifecycle.b.2
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.lang.Runnable
            @WorkerThread
            public void run() {
                boolean z;
                do {
                    if (b.this.bl.compareAndSet(false, true)) {
                        Object obj = null;
                        z = false;
                        while (b.this.bk.compareAndSet(true, false)) {
                            try {
                                obj = b.this.compute();
                                z = true;
                            } finally {
                                b.this.bl.set(false);
                            }
                        }
                        if (z) {
                            b.this.bj.postValue(obj);
                        }
                    } else {
                        z = false;
                    }
                    if (!z) {
                        return;
                    }
                } while (b.this.bk.get());
            }
        };
        this.bn = new Runnable() { // from class: android.arch.lifecycle.b.3
            @Override // java.lang.Runnable
            @MainThread
            public void run() {
                boolean hasActiveObservers = b.this.bj.hasActiveObservers();
                if (b.this.bk.compareAndSet(false, true) && hasActiveObservers) {
                    b.this.mExecutor.execute(b.this.bm);
                }
            }
        };
        this.mExecutor = executor;
        this.bj = new LiveData<T>() { // from class: android.arch.lifecycle.b.1
            @Override // android.arch.lifecycle.LiveData
            protected void onActive() {
                b.this.mExecutor.execute(b.this.bm);
            }
        };
    }

    @NonNull
    public LiveData<T> aa() {
        return this.bj;
    }

    public void invalidate() {
        def.b.T().e(this.bn);
    }
}
