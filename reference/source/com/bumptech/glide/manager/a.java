package com.bumptech.glide.manager;

import android.support.annotation.NonNull;
import def.rz;
import java.util.Collections;
import java.util.Iterator;
import java.util.Set;
import java.util.WeakHashMap;

/* compiled from: ActivityFragmentLifecycle.java */
/* loaded from: classes.dex */
class a implements h {
    private final Set<i> aGK = Collections.newSetFromMap(new WeakHashMap());
    private boolean aGL;
    private boolean aGh;

    a() {
    }

    @Override // com.bumptech.glide.manager.h
    public void a(@NonNull i iVar) {
        this.aGK.add(iVar);
        if (this.aGL) {
            iVar.onDestroy();
        } else if (this.aGh) {
            iVar.onStart();
        } else {
            iVar.onStop();
        }
    }

    @Override // com.bumptech.glide.manager.h
    public void b(@NonNull i iVar) {
        this.aGK.remove(iVar);
    }

    void onStart() {
        this.aGh = true;
        Iterator it = rz.d(this.aGK).iterator();
        while (it.hasNext()) {
            ((i) it.next()).onStart();
        }
    }

    void onStop() {
        this.aGh = false;
        Iterator it = rz.d(this.aGK).iterator();
        while (it.hasNext()) {
            ((i) it.next()).onStop();
        }
    }

    void onDestroy() {
        this.aGL = true;
        Iterator it = rz.d(this.aGK).iterator();
        while (it.hasNext()) {
            ((i) it.next()).onDestroy();
        }
    }
}
