package com.android.launcher3.model;

import com.android.launcher3.ab;

/* compiled from: PackageItemInfo.java */
/* loaded from: classes.dex */
public class l extends ab {
    public String packageName;

    public l(String str) {
        this.packageName = str;
    }

    @Override // com.android.launcher3.aa
    protected String gH() {
        return super.gH() + " packageName=" + this.packageName;
    }
}
