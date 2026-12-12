package com.android.launcher3.compat;

import android.annotation.TargetApi;
import android.content.Context;

/* compiled from: UserManagerCompatVNMr1.java */
@TargetApi(25)
/* loaded from: classes.dex */
public class x extends w {
    x(Context context) {
        super(context);
    }

    @Override // com.android.launcher3.compat.u, com.android.launcher3.compat.s
    public boolean isDemoUser() {
        return this.Sm.isDemoUser();
    }
}
