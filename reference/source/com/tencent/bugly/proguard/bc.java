package com.tencent.bugly.proguard;

import java.util.ArrayList;
import java.util.Collection;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public final class bc extends m implements Cloneable {
    static ArrayList<bb> b;
    public ArrayList<bb> a = null;

    @Override // com.tencent.bugly.proguard.m
    public void a(StringBuilder sb, int i) {
    }

    @Override // com.tencent.bugly.proguard.m
    public void a(l lVar) {
        lVar.a((Collection) this.a, 0);
    }

    @Override // com.tencent.bugly.proguard.m
    public void a(k kVar) {
        if (b == null) {
            b = new ArrayList<>();
            b.add(new bb());
        }
        this.a = (ArrayList) kVar.a((k) b, 0, true);
    }
}
