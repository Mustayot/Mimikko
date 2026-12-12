package android.arch.lifecycle;

import android.support.annotation.MainThread;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: Transformations.java */
/* loaded from: classes.dex */
public class o {
    private o() {
    }

    @MainThread
    public static <X, Y> LiveData<Y> a(@NonNull LiveData<X> liveData, @NonNull final def.g<X, Y> gVar) {
        final i iVar = new i();
        iVar.a(liveData, new l<X>() { // from class: android.arch.lifecycle.o.1
            @Override // android.arch.lifecycle.l
            public void onChanged(@Nullable X x) {
                i.this.setValue(gVar.apply(x));
            }
        });
        return iVar;
    }

    @MainThread
    public static <X, Y> LiveData<Y> b(@NonNull LiveData<X> liveData, @NonNull final def.g<X, LiveData<Y>> gVar) {
        final i iVar = new i();
        iVar.a(liveData, new l<X>() { // from class: android.arch.lifecycle.o.2
            LiveData<Y> bT;

            @Override // android.arch.lifecycle.l
            public void onChanged(@Nullable X x) {
                LiveData<Y> liveData2 = (LiveData) def.g.this.apply(x);
                if (this.bT == liveData2) {
                    return;
                }
                if (this.bT != null) {
                    iVar.a(this.bT);
                }
                this.bT = liveData2;
                if (this.bT != null) {
                    iVar.a(this.bT, new l<Y>() { // from class: android.arch.lifecycle.o.2.1
                        @Override // android.arch.lifecycle.l
                        public void onChanged(@Nullable Y y) {
                            iVar.setValue(y);
                        }
                    });
                }
            }
        });
        return iVar;
    }
}
