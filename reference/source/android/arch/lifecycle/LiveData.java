package android.arch.lifecycle;

import android.arch.lifecycle.Lifecycle;
import android.support.annotation.MainThread;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.util.Iterator;
import java.util.Map;

/* loaded from: classes.dex */
public abstract class LiveData<T> {
    private static final Object NOT_SET = new Object();
    static final int START_VERSION = -1;
    private boolean mDispatchInvalidated;
    private boolean mDispatchingValue;
    private final Object mDataLock = new Object();
    private def.f<l<T>, LiveData<T>.b> mObservers = new def.f<>();
    private int mActiveCount = 0;
    private volatile Object mData = NOT_SET;
    private volatile Object mPendingData = NOT_SET;
    private int mVersion = -1;
    private final Runnable mPostValueRunnable = new Runnable() { // from class: android.arch.lifecycle.LiveData.1
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public void run() {
            Object obj;
            synchronized (LiveData.this.mDataLock) {
                obj = LiveData.this.mPendingData;
                LiveData.this.mPendingData = LiveData.NOT_SET;
            }
            LiveData.this.setValue(obj);
        }
    };

    protected void onActive() {
    }

    protected void onInactive() {
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void considerNotify(LiveData<T>.b bVar) {
        if (bVar.bI) {
            if (!bVar.ag()) {
                bVar.k(false);
            } else {
                if (bVar.bJ >= this.mVersion) {
                    return;
                }
                bVar.bJ = this.mVersion;
                bVar.bH.onChanged(this.mData);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dispatchingValue(@Nullable LiveData<T>.b bVar) {
        if (this.mDispatchingValue) {
            this.mDispatchInvalidated = true;
            return;
        }
        this.mDispatchingValue = true;
        do {
            this.mDispatchInvalidated = false;
            if (bVar != null) {
                considerNotify(bVar);
                bVar = null;
            } else {
                def.f<l<T>, LiveData<T>.b>.d W = this.mObservers.W();
                while (W.hasNext()) {
                    considerNotify((b) W.next().getValue());
                    if (this.mDispatchInvalidated) {
                        break;
                    }
                }
            }
        } while (this.mDispatchInvalidated);
        this.mDispatchingValue = false;
    }

    @MainThread
    public void observe(@NonNull e eVar, @NonNull l<T> lVar) {
        if (eVar.getLifecycle().ab() == Lifecycle.State.DESTROYED) {
            return;
        }
        LifecycleBoundObserver lifecycleBoundObserver = new LifecycleBoundObserver(eVar, lVar);
        LiveData<T>.b putIfAbsent = this.mObservers.putIfAbsent(lVar, lifecycleBoundObserver);
        if (putIfAbsent != null && !putIfAbsent.i(eVar)) {
            throw new IllegalArgumentException("Cannot add the same observer with different lifecycles");
        }
        if (putIfAbsent != null) {
            return;
        }
        eVar.getLifecycle().a(lifecycleBoundObserver);
    }

    @MainThread
    public void observeForever(@NonNull l<T> lVar) {
        a aVar = new a(lVar);
        LiveData<T>.b putIfAbsent = this.mObservers.putIfAbsent(lVar, aVar);
        if (putIfAbsent != null && (putIfAbsent instanceof LifecycleBoundObserver)) {
            throw new IllegalArgumentException("Cannot add the same observer with different lifecycles");
        }
        if (putIfAbsent != null) {
            return;
        }
        aVar.k(true);
    }

    @MainThread
    public void removeObserver(@NonNull l<T> lVar) {
        assertMainThread("removeObserver");
        LiveData<T>.b remove = this.mObservers.remove(lVar);
        if (remove == null) {
            return;
        }
        remove.ah();
        remove.k(false);
    }

    @MainThread
    public void removeObservers(@NonNull e eVar) {
        assertMainThread("removeObservers");
        Iterator<Map.Entry<l<T>, LiveData<T>.b>> it = this.mObservers.iterator();
        while (it.hasNext()) {
            Map.Entry<l<T>, LiveData<T>.b> next = it.next();
            if (next.getValue().i(eVar)) {
                removeObserver(next.getKey());
            }
        }
    }

    protected void postValue(T t) {
        boolean z;
        synchronized (this.mDataLock) {
            z = this.mPendingData == NOT_SET;
            this.mPendingData = t;
        }
        if (z) {
            def.b.T().d(this.mPostValueRunnable);
        }
    }

    @MainThread
    protected void setValue(T t) {
        assertMainThread("setValue");
        this.mVersion++;
        this.mData = t;
        dispatchingValue(null);
    }

    @Nullable
    public T getValue() {
        T t = (T) this.mData;
        if (t != NOT_SET) {
            return t;
        }
        return null;
    }

    int getVersion() {
        return this.mVersion;
    }

    public boolean hasObservers() {
        return this.mObservers.size() > 0;
    }

    public boolean hasActiveObservers() {
        return this.mActiveCount > 0;
    }

    class LifecycleBoundObserver extends LiveData<T>.b implements GenericLifecycleObserver {

        @NonNull
        final e bG;

        LifecycleBoundObserver(e eVar, @NonNull l<T> lVar) {
            super(lVar);
            this.bG = eVar;
        }

        @Override // android.arch.lifecycle.LiveData.b
        boolean ag() {
            return this.bG.getLifecycle().ab().isAtLeast(Lifecycle.State.STARTED);
        }

        @Override // android.arch.lifecycle.GenericLifecycleObserver
        public void a(e eVar, Lifecycle.Event event) {
            if (this.bG.getLifecycle().ab() == Lifecycle.State.DESTROYED) {
                LiveData.this.removeObserver(this.bH);
            } else {
                k(ag());
            }
        }

        @Override // android.arch.lifecycle.LiveData.b
        boolean i(e eVar) {
            return this.bG == eVar;
        }

        @Override // android.arch.lifecycle.LiveData.b
        void ah() {
            this.bG.getLifecycle().b(this);
        }
    }

    private abstract class b {
        final l<T> bH;
        boolean bI;
        int bJ = -1;

        abstract boolean ag();

        void ah() {
        }

        boolean i(e eVar) {
            return false;
        }

        b(l<T> lVar) {
            this.bH = lVar;
        }

        void k(boolean z) {
            if (z == this.bI) {
                return;
            }
            this.bI = z;
            boolean z2 = LiveData.this.mActiveCount == 0;
            LiveData.this.mActiveCount += this.bI ? 1 : -1;
            if (z2 && this.bI) {
                LiveData.this.onActive();
            }
            if (LiveData.this.mActiveCount == 0 && !this.bI) {
                LiveData.this.onInactive();
            }
            if (this.bI) {
                LiveData.this.dispatchingValue(this);
            }
        }
    }

    private class a extends LiveData<T>.b {
        @Override // android.arch.lifecycle.LiveData.b
        boolean ag() {
            return true;
        }

        a(l<T> lVar) {
            super(lVar);
        }
    }

    private static void assertMainThread(String str) {
        if (def.b.T().V()) {
            return;
        }
        throw new IllegalStateException("Cannot invoke " + str + " on a background thread");
    }
}
