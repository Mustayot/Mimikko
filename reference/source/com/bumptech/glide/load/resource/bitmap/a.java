package com.bumptech.glide.load.resource.bitmap;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.support.annotation.NonNull;
import def.ml;
import def.rx;
import java.io.IOException;

/* compiled from: BitmapDrawableDecoder.java */
/* loaded from: classes.dex */
public class a<DataType> implements com.bumptech.glide.load.h<DataType, BitmapDrawable> {
    private final Resources aEf;
    private final com.bumptech.glide.load.h<DataType, Bitmap> aEq;

    public a(Context context, com.bumptech.glide.load.h<DataType, Bitmap> hVar) {
        this(context.getResources(), hVar);
    }

    @Deprecated
    public a(Resources resources, ml mlVar, com.bumptech.glide.load.h<DataType, Bitmap> hVar) {
        this(resources, hVar);
    }

    public a(@NonNull Resources resources, @NonNull com.bumptech.glide.load.h<DataType, Bitmap> hVar) {
        this.aEf = (Resources) rx.checkNotNull(resources);
        this.aEq = (com.bumptech.glide.load.h) rx.checkNotNull(hVar);
    }

    @Override // com.bumptech.glide.load.h
    public boolean a(@NonNull DataType datatype, @NonNull com.bumptech.glide.load.g gVar) throws IOException {
        return this.aEq.a(datatype, gVar);
    }

    @Override // com.bumptech.glide.load.h
    public com.bumptech.glide.load.engine.t<BitmapDrawable> a(@NonNull DataType datatype, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) throws IOException {
        return s.a(this.aEf, this.aEq.a(datatype, i, i2, gVar));
    }
}
