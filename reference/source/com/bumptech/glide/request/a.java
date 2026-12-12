package com.bumptech.glide.request;

import android.support.annotation.Nullable;

/* compiled from: ErrorRequestCoordinator.java */
/* loaded from: classes.dex */
public final class a implements c, d {
    private c aHA;
    private c aHB;

    @Nullable
    private final d aHz;

    public a(@Nullable d dVar) {
        this.aHz = dVar;
    }

    public void a(c cVar, c cVar2) {
        this.aHA = cVar;
        this.aHB = cVar2;
    }

    @Override // com.bumptech.glide.request.c
    public void begin() {
        if (this.aHA.isRunning()) {
            return;
        }
        this.aHA.begin();
    }

    @Override // com.bumptech.glide.request.c
    public void pause() {
        if (!this.aHA.isFailed()) {
            this.aHA.pause();
        }
        if (this.aHB.isRunning()) {
            this.aHB.pause();
        }
    }

    @Override // com.bumptech.glide.request.c
    public void clear() {
        this.aHA.clear();
        if (this.aHB.isRunning()) {
            this.aHB.clear();
        }
    }

    @Override // com.bumptech.glide.request.c
    public boolean isPaused() {
        return (this.aHA.isFailed() ? this.aHB : this.aHA).isPaused();
    }

    @Override // com.bumptech.glide.request.c
    public boolean isRunning() {
        return (this.aHA.isFailed() ? this.aHB : this.aHA).isRunning();
    }

    @Override // com.bumptech.glide.request.c
    public boolean isComplete() {
        return (this.aHA.isFailed() ? this.aHB : this.aHA).isComplete();
    }

    @Override // com.bumptech.glide.request.c
    public boolean Ac() {
        return (this.aHA.isFailed() ? this.aHB : this.aHA).Ac();
    }

    @Override // com.bumptech.glide.request.c
    public boolean isCancelled() {
        return (this.aHA.isFailed() ? this.aHB : this.aHA).isCancelled();
    }

    @Override // com.bumptech.glide.request.c
    public boolean isFailed() {
        return this.aHA.isFailed() && this.aHB.isFailed();
    }

    @Override // com.bumptech.glide.request.c
    public void recycle() {
        this.aHA.recycle();
        this.aHB.recycle();
    }

    @Override // com.bumptech.glide.request.c
    public boolean d(c cVar) {
        if (!(cVar instanceof a)) {
            return false;
        }
        a aVar = (a) cVar;
        return this.aHA.d(aVar.aHA) && this.aHB.d(aVar.aHB);
    }

    @Override // com.bumptech.glide.request.d
    public boolean e(c cVar) {
        return Ad() && h(cVar);
    }

    private boolean Ad() {
        return this.aHz == null || this.aHz.e(this);
    }

    @Override // com.bumptech.glide.request.d
    public boolean f(c cVar) {
        return Af() && h(cVar);
    }

    @Override // com.bumptech.glide.request.d
    public boolean g(c cVar) {
        return Ae() && h(cVar);
    }

    private boolean Ae() {
        return this.aHz == null || this.aHz.g(this);
    }

    private boolean Af() {
        return this.aHz == null || this.aHz.f(this);
    }

    private boolean h(c cVar) {
        return cVar.equals(this.aHA) || (this.aHA.isFailed() && cVar.equals(this.aHB));
    }

    @Override // com.bumptech.glide.request.d
    public boolean Ag() {
        return Ah() || Ac();
    }

    private boolean Ah() {
        return this.aHz != null && this.aHz.Ag();
    }

    @Override // com.bumptech.glide.request.d
    public void i(c cVar) {
        if (this.aHz != null) {
            this.aHz.i(this);
        }
    }

    @Override // com.bumptech.glide.request.d
    public void j(c cVar) {
        if (!cVar.equals(this.aHB)) {
            if (this.aHB.isRunning()) {
                return;
            }
            this.aHB.begin();
        } else if (this.aHz != null) {
            this.aHz.j(this);
        }
    }
}
