package com.bumptech.glide.request;

import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;

/* compiled from: ThumbnailRequestCoordinator.java */
/* loaded from: classes.dex */
public class i implements c, d {
    private boolean aGg;

    @Nullable
    private final d aHz;
    private c aIJ;
    private c aIK;

    @VisibleForTesting
    i() {
        this(null);
    }

    public i(@Nullable d dVar) {
        this.aHz = dVar;
    }

    public void a(c cVar, c cVar2) {
        this.aIJ = cVar;
        this.aIK = cVar2;
    }

    @Override // com.bumptech.glide.request.d
    public boolean e(c cVar) {
        return Ad() && (cVar.equals(this.aIJ) || !this.aIJ.Ac());
    }

    private boolean Ad() {
        return this.aHz == null || this.aHz.e(this);
    }

    @Override // com.bumptech.glide.request.d
    public boolean f(c cVar) {
        return Af() && cVar.equals(this.aIJ) && !Ag();
    }

    @Override // com.bumptech.glide.request.d
    public boolean g(c cVar) {
        return Ae() && cVar.equals(this.aIJ);
    }

    private boolean Ae() {
        return this.aHz == null || this.aHz.g(this);
    }

    private boolean Af() {
        return this.aHz == null || this.aHz.f(this);
    }

    @Override // com.bumptech.glide.request.d
    public boolean Ag() {
        return Ah() || Ac();
    }

    @Override // com.bumptech.glide.request.d
    public void i(c cVar) {
        if (cVar.equals(this.aIK)) {
            return;
        }
        if (this.aHz != null) {
            this.aHz.i(this);
        }
        if (this.aIK.isComplete()) {
            return;
        }
        this.aIK.clear();
    }

    @Override // com.bumptech.glide.request.d
    public void j(c cVar) {
        if (cVar.equals(this.aIJ) && this.aHz != null) {
            this.aHz.j(this);
        }
    }

    private boolean Ah() {
        return this.aHz != null && this.aHz.Ag();
    }

    @Override // com.bumptech.glide.request.c
    public void begin() {
        this.aGg = true;
        if (!this.aIJ.isComplete() && !this.aIK.isRunning()) {
            this.aIK.begin();
        }
        if (!this.aGg || this.aIJ.isRunning()) {
            return;
        }
        this.aIJ.begin();
    }

    @Override // com.bumptech.glide.request.c
    public void pause() {
        this.aGg = false;
        this.aIJ.pause();
        this.aIK.pause();
    }

    @Override // com.bumptech.glide.request.c
    public void clear() {
        this.aGg = false;
        this.aIK.clear();
        this.aIJ.clear();
    }

    @Override // com.bumptech.glide.request.c
    public boolean isPaused() {
        return this.aIJ.isPaused();
    }

    @Override // com.bumptech.glide.request.c
    public boolean isRunning() {
        return this.aIJ.isRunning();
    }

    @Override // com.bumptech.glide.request.c
    public boolean isComplete() {
        return this.aIJ.isComplete() || this.aIK.isComplete();
    }

    @Override // com.bumptech.glide.request.c
    public boolean Ac() {
        return this.aIJ.Ac() || this.aIK.Ac();
    }

    @Override // com.bumptech.glide.request.c
    public boolean isCancelled() {
        return this.aIJ.isCancelled();
    }

    @Override // com.bumptech.glide.request.c
    public boolean isFailed() {
        return this.aIJ.isFailed();
    }

    @Override // com.bumptech.glide.request.c
    public void recycle() {
        this.aIJ.recycle();
        this.aIK.recycle();
    }

    @Override // com.bumptech.glide.request.c
    public boolean d(c cVar) {
        if (!(cVar instanceof i)) {
            return false;
        }
        i iVar = (i) cVar;
        if (this.aIJ == null) {
            if (iVar.aIJ != null) {
                return false;
            }
        } else if (!this.aIJ.d(iVar.aIJ)) {
            return false;
        }
        if (this.aIK == null) {
            if (iVar.aIK != null) {
                return false;
            }
        } else if (!this.aIK.d(iVar.aIK)) {
            return false;
        }
        return true;
    }
}
