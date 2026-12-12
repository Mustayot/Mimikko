package com.bumptech.glide.load.resource.bitmap;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.ml;
import def.rx;
import def.rz;

/* compiled from: BitmapResource.java */
/* loaded from: classes.dex */
public class f implements com.bumptech.glide.load.engine.p, com.bumptech.glide.load.engine.t<Bitmap> {
    private final ml auo;
    private final Bitmap fC;

    @Nullable
    public static f a(@Nullable Bitmap bitmap, @NonNull ml mlVar) {
        if (bitmap == null) {
            return null;
        }
        return new f(bitmap, mlVar);
    }

    public f(@NonNull Bitmap bitmap, @NonNull ml mlVar) {
        this.fC = (Bitmap) rx.checkNotNull(bitmap, "Bitmap must not be null");
        this.auo = (ml) rx.checkNotNull(mlVar, "BitmapPool must not be null");
    }

    @Override // com.bumptech.glide.load.engine.t
    @NonNull
    public Class<Bitmap> xV() {
        return Bitmap.class;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.bumptech.glide.load.engine.t
    @NonNull
    public Bitmap get() {
        return this.fC;
    }

    @Override // com.bumptech.glide.load.engine.t
    public int getSize() {
        return rz.z(this.fC);
    }

    @Override // com.bumptech.glide.load.engine.t
    public void recycle() {
        this.auo.n(this.fC);
    }

    @Override // com.bumptech.glide.load.engine.p
    public void initialize() {
        this.fC.prepareToDraw();
    }
}
