package com.bumptech.glide.load.resource.bitmap;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import def.ml;
import java.security.MessageDigest;

/* compiled from: CircleCrop.java */
/* loaded from: classes.dex */
public class l extends g {
    private static final int XC = 1;
    private static final String ID = "com.bumptech.glide.load.resource.bitmap.CircleCrop.1";
    private static final byte[] aEv = ID.getBytes(axE);

    @Override // com.bumptech.glide.load.resource.bitmap.g
    protected Bitmap a(@NonNull ml mlVar, @NonNull Bitmap bitmap, int i, int i2) {
        return x.e(mlVar, bitmap, i, i2);
    }

    @Override // com.bumptech.glide.load.d
    public boolean equals(Object obj) {
        return obj instanceof l;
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
