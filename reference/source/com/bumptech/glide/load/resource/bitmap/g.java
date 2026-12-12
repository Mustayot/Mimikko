package com.bumptech.glide.load.resource.bitmap;

import android.content.Context;
import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import def.ml;
import def.rz;

/* compiled from: BitmapTransformation.java */
/* loaded from: classes.dex */
public abstract class g implements com.bumptech.glide.load.j<Bitmap> {
    protected abstract Bitmap a(@NonNull ml mlVar, @NonNull Bitmap bitmap, int i, int i2);

    @Override // com.bumptech.glide.load.j
    @NonNull
    public final com.bumptech.glide.load.engine.t<Bitmap> a(@NonNull Context context, @NonNull com.bumptech.glide.load.engine.t<Bitmap> tVar, int i, int i2) {
        if (!rz.ay(i, i2)) {
            throw new IllegalArgumentException("Cannot apply transformation on width: " + i + " or height: " + i2 + " less than or equal to zero and not Target.SIZE_ORIGINAL");
        }
        ml vH = com.bumptech.glide.d.aZ(context).vH();
        Bitmap bitmap = tVar.get();
        if (i == Integer.MIN_VALUE) {
            i = bitmap.getWidth();
        }
        if (i2 == Integer.MIN_VALUE) {
            i2 = bitmap.getHeight();
        }
        Bitmap a = a(vH, bitmap, i, i2);
        return bitmap.equals(a) ? tVar : f.a(a, vH);
    }
}
