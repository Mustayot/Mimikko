package com.bumptech.glide;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.support.annotation.CheckResult;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.RawRes;
import java.io.File;
import java.net.URL;

/* compiled from: ModelTypes.java */
/* loaded from: classes.dex */
interface h<T> {
    @CheckResult
    @Deprecated
    T a(@Nullable URL url);

    @CheckResult
    @NonNull
    T aO(@Nullable String str);

    @CheckResult
    @NonNull
    T b(@RawRes @DrawableRes @Nullable Integer num);

    @CheckResult
    @NonNull
    T f(@Nullable Drawable drawable);

    @CheckResult
    @NonNull
    T f(@Nullable Uri uri);

    @CheckResult
    @NonNull
    T g(@Nullable File file);

    @CheckResult
    @NonNull
    T k(@Nullable Bitmap bitmap);

    @CheckResult
    @NonNull
    T o(@Nullable byte[] bArr);

    @CheckResult
    @NonNull
    T y(@Nullable Object obj);
}
