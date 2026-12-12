package com.bumptech.glide.load.resource.bitmap;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.ml;
import def.rx;

/* compiled from: LazyBitmapDrawableResource.java */
/* loaded from: classes.dex */
public final class s implements com.bumptech.glide.load.engine.p, com.bumptech.glide.load.engine.t<BitmapDrawable> {
    private final Resources aEf;
    private final com.bumptech.glide.load.engine.t<Bitmap> aFy;

    @Deprecated
    public static s a(Context context, Bitmap bitmap) {
        return (s) a(context.getResources(), f.a(bitmap, com.bumptech.glide.d.aZ(context).vH()));
    }

    @Deprecated
    public static s a(Resources resources, ml mlVar, Bitmap bitmap) {
        return (s) a(resources, f.a(bitmap, mlVar));
    }

    @Nullable
    public static com.bumptech.glide.load.engine.t<BitmapDrawable> a(@NonNull Resources resources, @Nullable com.bumptech.glide.load.engine.t<Bitmap> tVar) {
        if (tVar == null) {
            return null;
        }
        return new s(resources, tVar);
    }

    private s(@NonNull Resources resources, @NonNull com.bumptech.glide.load.engine.t<Bitmap> tVar) {
        this.aEf = (Resources) rx.checkNotNull(resources);
        this.aFy = (com.bumptech.glide.load.engine.t) rx.checkNotNull(tVar);
    }

    @Override // com.bumptech.glide.load.engine.t
    @NonNull
    public Class<BitmapDrawable> xV() {
        return BitmapDrawable.class;
    }

    @Override // com.bumptech.glide.load.engine.t
    @NonNull
    /* renamed from: zn, reason: merged with bridge method [inline-methods] */
    public BitmapDrawable get() {
        return new BitmapDrawable(this.aEf, this.aFy.get());
    }

    @Override // com.bumptech.glide.load.engine.t
    public int getSize() {
        return this.aFy.getSize();
    }

    @Override // com.bumptech.glide.load.engine.t
    public void recycle() {
        this.aFy.recycle();
    }

    @Override // com.bumptech.glide.load.engine.p
    public void initialize() {
        if (this.aFy instanceof com.bumptech.glide.load.engine.p) {
            ((com.bumptech.glide.load.engine.p) this.aFy).initialize();
        }
    }
}
