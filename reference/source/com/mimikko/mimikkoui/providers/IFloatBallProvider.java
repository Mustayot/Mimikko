package com.mimikko.mimikkoui.providers;

import android.content.Context;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.view.View;
import android.view.ViewGroup;

/* loaded from: classes2.dex */
public interface IFloatBallProvider {
    boolean agO();

    View b(@NonNull Context context, @Nullable ViewGroup viewGroup);

    boolean dO(@NonNull Context context);

    boolean dP(@NonNull Context context);

    @ColorInt
    int dQ(@NonNull Context context);

    boolean isEnable();

    void p(@NonNull View view, @ColorInt int i);

    void v(@NonNull Context context, @ColorInt int i);
}
