package com.bumptech.glide.load.resource.bitmap;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import def.rx;
import java.security.MessageDigest;

/* compiled from: BitmapDrawableTransformation.java */
@Deprecated
/* loaded from: classes.dex */
public class d implements com.bumptech.glide.load.j<BitmapDrawable> {
    private final com.bumptech.glide.load.j<Drawable> aEr;

    private static com.bumptech.glide.load.engine.t<Drawable> k(com.bumptech.glide.load.engine.t<BitmapDrawable> tVar) {
        return tVar;
    }

    public d(com.bumptech.glide.load.j<Bitmap> jVar) {
        this.aEr = (com.bumptech.glide.load.j) rx.checkNotNull(new p(jVar, false));
    }

    @Override // com.bumptech.glide.load.j
    @NonNull
    public com.bumptech.glide.load.engine.t<BitmapDrawable> a(@NonNull Context context, @NonNull com.bumptech.glide.load.engine.t<BitmapDrawable> tVar, int i, int i2) {
        return j(this.aEr.a(context, k(tVar), i, i2));
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static com.bumptech.glide.load.engine.t<BitmapDrawable> j(com.bumptech.glide.load.engine.t<Drawable> tVar) {
        if (tVar.get() instanceof BitmapDrawable) {
            return tVar;
        }
        throw new IllegalArgumentException("Wrapped transformation unexpectedly returned a non BitmapDrawable resource: " + tVar.get());
    }

    @Override // com.bumptech.glide.load.d
    public boolean equals(Object obj) {
        if (obj instanceof d) {
            return this.aEr.equals(((d) obj).aEr);
        }
        return false;
    }

    @Override // com.bumptech.glide.load.d
    public int hashCode() {
        return this.aEr.hashCode();
    }

    @Override // com.bumptech.glide.load.d
    public void a(@NonNull MessageDigest messageDigest) {
        this.aEr.a(messageDigest);
    }
}
