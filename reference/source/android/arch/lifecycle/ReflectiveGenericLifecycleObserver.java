package android.arch.lifecycle;

import android.arch.lifecycle.Lifecycle;
import android.arch.lifecycle.a;

/* loaded from: classes.dex */
class ReflectiveGenericLifecycleObserver implements GenericLifecycleObserver {
    private final Object bM;
    private final a.C0000a bN;

    ReflectiveGenericLifecycleObserver(Object obj) {
        this.bM = obj;
        this.bN = a.aY.d(this.bM.getClass());
    }

    @Override // android.arch.lifecycle.GenericLifecycleObserver
    public void a(e eVar, Lifecycle.Event event) {
        this.bN.a(eVar, event, this.bM);
    }
}
