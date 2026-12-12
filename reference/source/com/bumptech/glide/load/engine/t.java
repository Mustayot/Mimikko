package com.bumptech.glide.load.engine;

import android.support.annotation.NonNull;

/* compiled from: Resource.java */
/* loaded from: classes.dex */
public interface t<Z> {
    @NonNull
    Z get();

    int getSize();

    void recycle();

    @NonNull
    Class<Z> xV();
}
