package com.tencent.bugly.proguard;

import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public final class bi extends m implements Cloneable {
    static ArrayList<bh> f;
    static Map<String, String> g;
    public byte a = 0;
    public String b = "";
    public String c = "";
    public ArrayList<bh> d = null;
    public Map<String, String> e = null;

    @Override // com.tencent.bugly.proguard.m
    public void a(StringBuilder sb, int i) {
    }

    @Override // com.tencent.bugly.proguard.m
    public void a(l lVar) {
        lVar.b(this.a, 0);
        if (this.b != null) {
            lVar.a(this.b, 1);
        }
        if (this.c != null) {
            lVar.a(this.c, 2);
        }
        if (this.d != null) {
            lVar.a((Collection) this.d, 3);
        }
        if (this.e != null) {
            lVar.a((Map) this.e, 4);
        }
    }

    @Override // com.tencent.bugly.proguard.m
    public void a(k kVar) {
        this.a = kVar.a(this.a, 0, true);
        this.b = kVar.a(1, false);
        this.c = kVar.a(2, false);
        if (f == null) {
            f = new ArrayList<>();
            f.add(new bh());
        }
        this.d = (ArrayList) kVar.a((k) f, 3, false);
        if (g == null) {
            g = new HashMap();
            g.put("", "");
        }
        this.e = (Map) kVar.a((k) g, 4, false);
    }
}
