package com.bumptech.glide.load.resource.bitmap;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import def.ml;
import java.security.MessageDigest;

/* compiled from: DrawableTransformation.java */
/* loaded from: classes.dex */
public class p implements com.bumptech.glide.load.j<Drawable> {
    private final com.bumptech.glide.load.j<Bitmap> aEr;
    private final boolean aFq;

    public com.bumptech.glide.load.j<BitmapDrawable> zk() {
        return this;
    }

    public p(com.bumptech.glide.load.j<Bitmap> jVar, boolean z) {
        this.aEr = jVar;
        this.aFq = z;
    }

    @Override // com.bumptech.glide.load.j
    @NonNull
    public com.bumptech.glide.load.engine.t<Drawable> a(@NonNull Context context, @NonNull com.bumptech.glide.load.engine.t<Drawable> tVar, int i, int i2) {
        ml vH = com.bumptech.glide.d.aZ(context).vH();
        Drawable drawable = tVar.get();
        com.bumptech.glide.load.engine.t<Bitmap> a = o.a(vH, drawable, i, i2);
        if (a == null) {
            if (!this.aFq) {
                return tVar;
            }
            throw new IllegalArgumentException("Unable to convert " + drawable + " to a Bitmap");
        }
        com.bumptech.glide.load.engine.t<Bitmap> a2 = this.aEr.a(context, a, i, i2);
        if (a2.equals(a)) {
            a2.recycle();
            return tVar;
        }
        return a(context, a2);
    }

    private com.bumptech.glide.load.engine.t<Drawable> a(Context context, com.bumptech.glide.load.engine.t<Bitmap> tVar) {
        return s.a(context.getResources(), tVar);
    }

    @Override // com.bumptech.glide.load.d
    public boolean equals(Object obj) {
        if (obj instanceof p) {
            return this.aEr.equals(((p) obj).aEr);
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
