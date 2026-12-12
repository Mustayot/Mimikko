package com.bumptech.glide.load;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import com.bumptech.glide.load.engine.t;
import java.io.IOException;

/* compiled from: ResourceDecoder.java */
/* loaded from: classes.dex */
public interface h<T, Z> {
    @Nullable
    t<Z> a(@NonNull T t, int i, int i2, @NonNull g gVar) throws IOException;

    boolean a(@NonNull T t, @NonNull g gVar) throws IOException;
}
