package com.liulishuo.filedownloader.services;

import def.apb;
import def.apf;

/* compiled from: DefaultIdGenerator.java */
/* loaded from: classes.dex */
public class b implements apb.d {
    @Override // def.apb.d
    public int a(int i, String str, String str2, boolean z) {
        return b(str, str2, z);
    }

    @Override // def.apb.d
    public int b(String str, String str2, boolean z) {
        return z ? apf.dR(apf.h("%sp%s@dir", str, str2)).hashCode() : apf.dR(apf.h("%sp%s", str, str2)).hashCode();
    }
}
