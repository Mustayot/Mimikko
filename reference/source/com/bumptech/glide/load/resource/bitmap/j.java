package com.bumptech.glide.load.resource.bitmap;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import def.ml;
import java.security.MessageDigest;

/* compiled from: CenterCrop.java */
/* loaded from: classes.dex */
public class j extends g {
    private static final String ID = "com.bumptech.glide.load.resource.bitmap.CenterCrop";
    private static final byte[] aEv = ID.getBytes(axE);

    @Override // com.bumptech.glide.load.resource.bitmap.g
    protected Bitmap a(@NonNull ml mlVar, @NonNull Bitmap bitmap, int i, int i2) {
        return x.b(mlVar, bitmap, i, i2);
    }

    @Override // com.bumptech.glide.load.d
    public boolean equals(Object obj) {
        return obj instanceof j;
    }

    @Override // com.bumptech.glide.load.d
    public int hashCode() {
        return ID.hashCode();
    }

    @Override // com.bumptech.glide.load.d
    public void a(@NonNull MessageDigest messageDigest) {
        messageDigest.update(aEv);
    }
}
