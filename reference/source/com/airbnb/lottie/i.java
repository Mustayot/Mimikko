package com.airbnb.lottie;

import android.graphics.Bitmap;
import android.support.annotation.Nullable;
import android.support.annotation.RestrictTo;

/* compiled from: LottieImageAsset.java */
/* loaded from: classes.dex */
public class i {
    private final String fA;
    private final String fB;

    @Nullable
    private Bitmap fC;
    private final int height;
    private final String id;
    private final int width;

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public i(int i, int i2, String str, String str2, String str3) {
        this.width = i;
        this.height = i2;
        this.id = str;
        this.fA = str2;
        this.fB = str3;
    }

    public int getWidth() {
        return this.width;
    }

    public int getHeight() {
        return this.height;
    }

    public String getId() {
        return this.id;
    }

    public String getFileName() {
        return this.fA;
    }

    public String bG() {
        return this.fB;
    }

    @Nullable
    public Bitmap getBitmap() {
        return this.fC;
    }

    public void setBitmap(@Nullable Bitmap bitmap) {
        this.fC = bitmap;
    }
}
