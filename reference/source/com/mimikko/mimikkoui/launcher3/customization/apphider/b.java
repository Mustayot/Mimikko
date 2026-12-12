package com.mimikko.mimikkoui.launcher3.customization.apphider;

import android.content.ComponentName;
import android.graphics.Bitmap;
import android.os.UserHandle;
import com.android.launcher3.bb;

/* compiled from: IAppInfo.java */
/* loaded from: classes2.dex */
public interface b {
    void N(boolean z);

    bb gI();

    boolean gL();

    ComponentName getComponentName();

    Bitmap getIconBitmap();

    long getId();

    String getTitle();

    UserHandle getUser();
}
