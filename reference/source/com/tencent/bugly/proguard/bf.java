package com.tencent.bugly.proguard;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public final class bf extends m implements Cloneable {
    public String a = "";
    public String b = "";

    @Override // com.tencent.bugly.proguard.m
    public void a(StringBuilder sb, int i) {
    }

    @Override // com.tencent.bugly.proguard.m
    public void a(l lVar) {
        lVar.a(this.a, 0);
        lVar.a(this.b, 1);
    }

    @Override // com.tencent.bugly.proguard.m
    public void a(k kVar) {
        this.a = kVar.a(0, true);
        this.b = kVar.a(1, true);
    }
}
