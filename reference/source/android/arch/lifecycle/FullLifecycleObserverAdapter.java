package android.arch.lifecycle;

import android.arch.lifecycle.Lifecycle;

/* loaded from: classes.dex */
class FullLifecycleObserverAdapter implements GenericLifecycleObserver {
    private final FullLifecycleObserver bp;

    FullLifecycleObserverAdapter(FullLifecycleObserver fullLifecycleObserver) {
        this.bp = fullLifecycleObserver;
    }

    @Override // android.arch.lifecycle.GenericLifecycleObserver
    public void a(e eVar, Lifecycle.Event event) {
        switch (event) {
            case ON_CREATE:
                this.bp.a(eVar);
                return;
            case ON_START:
                this.bp.b(eVar);
                return;
            case ON_RESUME:
                this.bp.c(eVar);
                return;
            case ON_PAUSE:
                this.bp.d(eVar);
                return;
            case ON_STOP:
                this.bp.e(eVar);
                return;
            case ON_DESTROY:
                this.bp.f(eVar);
                return;
            case ON_ANY:
                throw new IllegalArgumentException("ON_ANY must not been send by anybody");
            default:
                return;
        }
    }
}
