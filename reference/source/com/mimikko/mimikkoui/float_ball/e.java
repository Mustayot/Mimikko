package com.mimikko.mimikkoui.float_ball;

import android.support.annotation.NonNull;
import android.view.View;
import android.view.ViewGroup;

/* compiled from: IFloatBallProxy.java */
/* loaded from: classes.dex */
public interface e {
    public static final int cfP = 0;
    public static final int cfQ = 1;
    public static final int cfR = 2;
    public static final int cfS = 3;

    void agT();

    void agU();

    int getType();

    @NonNull
    View i(@NonNull ViewGroup viewGroup);

    void kO(int i);

    void onClick();
}
