package android.arch.lifecycle;

import android.arch.lifecycle.Lifecycle;
import android.support.annotation.RestrictTo;

@RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
/* loaded from: classes.dex */
public class CompositeGeneratedAdaptersObserver implements GenericLifecycleObserver {
    private final c[] bi;

    CompositeGeneratedAdaptersObserver(c[] cVarArr) {
        this.bi = cVarArr;
    }

    @Override // android.arch.lifecycle.GenericLifecycleObserver
    public void a(e eVar, Lifecycle.Event event) {
        j jVar = new j();
        for (c cVar : this.bi) {
            cVar.a(eVar, event, false, jVar);
        }
        for (c cVar2 : this.bi) {
            cVar2.a(eVar, event, true, jVar);
        }
    }
}
