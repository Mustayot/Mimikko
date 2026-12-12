package com.mimikko.mimikkoui.launcher_info_assistent.providers;

import android.content.Context;
import android.view.ViewGroup;

/* loaded from: classes.dex */
public interface IServicePage {
    ViewGroup f(Context context, ViewGroup viewGroup);

    void onDestroy();

    void onPause();

    void onResume();
}
