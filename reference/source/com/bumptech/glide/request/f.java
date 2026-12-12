package com.bumptech.glide.request;

import android.support.annotation.Nullable;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.engine.o;
import def.qw;

/* compiled from: RequestListener.java */
/* loaded from: classes.dex */
public interface f<R> {
    boolean a(@Nullable o oVar, Object obj, qw<R> qwVar, boolean z);

    boolean a(R r, Object obj, qw<R> qwVar, DataSource dataSource, boolean z);
}
