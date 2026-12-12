package com.bumptech.glide.manager;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.util.Log;
import def.rz;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.WeakHashMap;

/* compiled from: RequestTracker.java */
/* loaded from: classes.dex */
public class m {
    private static final String TAG = "RequestTracker";
    private final Set<com.bumptech.glide.request.c> aHj = Collections.newSetFromMap(new WeakHashMap());
    private final List<com.bumptech.glide.request.c> aHk = new ArrayList();
    private boolean aHl;

    public void a(@NonNull com.bumptech.glide.request.c cVar) {
        this.aHj.add(cVar);
        if (!this.aHl) {
            cVar.begin();
            return;
        }
        if (Log.isLoggable(TAG, 2)) {
            Log.v(TAG, "Paused, delaying request");
        }
        this.aHk.add(cVar);
    }

    @VisibleForTesting
    void b(com.bumptech.glide.request.c cVar) {
        this.aHj.add(cVar);
    }

    public boolean c(@Nullable com.bumptech.glide.request.c cVar) {
        return a(cVar, true);
    }

    private boolean a(@Nullable com.bumptech.glide.request.c cVar, boolean z) {
        boolean z2 = true;
        if (cVar == null) {
            return true;
        }
        boolean remove = this.aHj.remove(cVar);
        if (!this.aHk.remove(cVar) && !remove) {
            z2 = false;
        }
        if (z2) {
            cVar.clear();
            if (z) {
                cVar.recycle();
            }
        }
        return z2;
    }

    public boolean isPaused() {
        return this.aHl;
    }

    public void vY() {
        this.aHl = true;
        for (com.bumptech.glide.request.c cVar : rz.d(this.aHj)) {
            if (cVar.isRunning()) {
                cVar.pause();
                this.aHk.add(cVar);
            }
        }
    }

    public void vZ() {
        this.aHl = true;
        for (com.bumptech.glide.request.c cVar : rz.d(this.aHj)) {
            if (cVar.isRunning() || cVar.isComplete()) {
                cVar.pause();
                this.aHk.add(cVar);
            }
        }
    }

    public void wb() {
        this.aHl = false;
        for (com.bumptech.glide.request.c cVar : rz.d(this.aHj)) {
            if (!cVar.isComplete() && !cVar.isCancelled() && !cVar.isRunning()) {
                cVar.begin();
            }
        }
        this.aHk.clear();
    }

    public void zW() {
        Iterator it = rz.d(this.aHj).iterator();
        while (it.hasNext()) {
            a((com.bumptech.glide.request.c) it.next(), false);
        }
        this.aHk.clear();
    }

    public void zX() {
        for (com.bumptech.glide.request.c cVar : rz.d(this.aHj)) {
            if (!cVar.isComplete() && !cVar.isCancelled()) {
                cVar.pause();
                if (!this.aHl) {
                    cVar.begin();
                } else {
                    this.aHk.add(cVar);
                }
            }
        }
    }

    public String toString() {
        return super.toString() + "{numRequests=" + this.aHj.size() + ", isPaused=" + this.aHl + com.alipay.sdk.util.i.d;
    }
}
