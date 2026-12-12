package com.bumptech.glide.manager;

import android.support.annotation.NonNull;
import def.qw;
import def.rz;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.WeakHashMap;

/* compiled from: TargetTracker.java */
/* loaded from: classes.dex */
public final class o implements i {
    private final Set<qw<?>> aHp = Collections.newSetFromMap(new WeakHashMap());

    public void g(@NonNull qw<?> qwVar) {
        this.aHp.add(qwVar);
    }

    public void h(@NonNull qw<?> qwVar) {
        this.aHp.remove(qwVar);
    }

    @Override // com.bumptech.glide.manager.i
    public void onStart() {
        Iterator it = rz.d(this.aHp).iterator();
        while (it.hasNext()) {
            ((qw) it.next()).onStart();
        }
    }

    @Override // com.bumptech.glide.manager.i
    public void onStop() {
        Iterator it = rz.d(this.aHp).iterator();
        while (it.hasNext()) {
            ((qw) it.next()).onStop();
        }
    }

    @Override // com.bumptech.glide.manager.i
    public void onDestroy() {
        Iterator it = rz.d(this.aHp).iterator();
        while (it.hasNext()) {
            ((qw) it.next()).onDestroy();
        }
    }

    @NonNull
    public List<qw<?>> getAll() {
        return rz.d(this.aHp);
    }

    public void clear() {
        this.aHp.clear();
    }
}
