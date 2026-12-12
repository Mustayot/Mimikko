package com.google.gson;

import com.google.gson.internal.Excluder;
import com.google.gson.internal.bind.TreeTypeAdapter;
import def.zx;
import java.lang.reflect.Type;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* compiled from: GsonBuilder.java */
/* loaded from: classes.dex */
public final class f {
    private String aUP;
    private Excluder aUA = Excluder.aVk;
    private LongSerializationPolicy aUL = LongSerializationPolicy.DEFAULT;
    private d aUM = FieldNamingPolicy.IDENTITY;
    private final Map<Type, g<?>> aUN = new HashMap();
    private final List<w> aUy = new ArrayList();
    private final List<w> aUO = new ArrayList();
    private boolean aUC = false;
    private int aUQ = 2;
    private int aUR = 2;
    private boolean aUS = false;
    private boolean aUT = false;
    private boolean aUU = true;
    private boolean aUF = false;
    private boolean aUE = false;
    private boolean aUG = false;

    public f q(double d) {
        this.aUA = this.aUA.r(d);
        return this;
    }

    public f k(int... iArr) {
        this.aUA = this.aUA.l(iArr);
        return this;
    }

    public f Hk() {
        this.aUE = true;
        return this;
    }

    public f Hl() {
        this.aUA = this.aUA.Id();
        return this;
    }

    public f Hm() {
        this.aUC = true;
        return this;
    }

    public f Hn() {
        this.aUS = true;
        return this;
    }

    public f Ho() {
        this.aUA = this.aUA.Ic();
        return this;
    }

    public f b(LongSerializationPolicy longSerializationPolicy) {
        this.aUL = longSerializationPolicy;
        return this;
    }

    public f a(FieldNamingPolicy fieldNamingPolicy) {
        this.aUM = fieldNamingPolicy;
        return this;
    }

    public f a(d dVar) {
        this.aUM = dVar;
        return this;
    }

    public f a(b... bVarArr) {
        for (b bVar : bVarArr) {
            this.aUA = this.aUA.a(bVar, true, true);
        }
        return this;
    }

    public f a(b bVar) {
        this.aUA = this.aUA.a(bVar, true, false);
        return this;
    }

    public f b(b bVar) {
        this.aUA = this.aUA.a(bVar, false, true);
        return this;
    }

    public f Hp() {
        this.aUF = true;
        return this;
    }

    public f Hq() {
        this.aUG = true;
        return this;
    }

    public f Hr() {
        this.aUU = false;
        return this;
    }

    public f ch(String str) {
        this.aUP = str;
        return this;
    }

    public f eF(int i) {
        this.aUQ = i;
        this.aUP = null;
        return this;
    }

    public f aB(int i, int i2) {
        this.aUQ = i;
        this.aUR = i2;
        this.aUP = null;
        return this;
    }

    public f a(Type type, Object obj) {
        boolean z = obj instanceof s;
        com.google.gson.internal.a.checkArgument(z || (obj instanceof j) || (obj instanceof g) || (obj instanceof v));
        if (obj instanceof g) {
            this.aUN.put(type, (g) obj);
        }
        if (z || (obj instanceof j)) {
            this.aUy.add(TreeTypeAdapter.b(zx.k(type), obj));
        }
        if (obj instanceof v) {
            this.aUy.add(com.google.gson.internal.bind.i.a(zx.k(type), (v) obj));
        }
        return this;
    }

    public f a(w wVar) {
        this.aUy.add(wVar);
        return this;
    }

    public f a(Class<?> cls, Object obj) {
        boolean z = obj instanceof s;
        com.google.gson.internal.a.checkArgument(z || (obj instanceof j) || (obj instanceof v));
        if ((obj instanceof j) || z) {
            this.aUO.add(TreeTypeAdapter.b(cls, obj));
        }
        if (obj instanceof v) {
            this.aUy.add(com.google.gson.internal.bind.i.b(cls, (v) obj));
        }
        return this;
    }

    public f Hs() {
        this.aUT = true;
        return this;
    }

    public e Ht() {
        ArrayList arrayList = new ArrayList(this.aUy.size() + this.aUO.size() + 3);
        arrayList.addAll(this.aUy);
        Collections.reverse(arrayList);
        Collections.reverse(this.aUO);
        arrayList.addAll(this.aUO);
        a(this.aUP, this.aUQ, this.aUR, arrayList);
        return new e(this.aUA, this.aUM, this.aUN, this.aUC, this.aUS, this.aUE, this.aUU, this.aUF, this.aUG, this.aUT, this.aUL, arrayList);
    }

    private void a(String str, int i, int i2, List<w> list) {
        a aVar;
        a aVar2;
        a aVar3;
        if (str != null && !"".equals(str.trim())) {
            a aVar4 = new a((Class<? extends Date>) Date.class, str);
            aVar2 = new a((Class<? extends Date>) Timestamp.class, str);
            aVar3 = new a((Class<? extends Date>) java.sql.Date.class, str);
            aVar = aVar4;
        } else {
            if (i == 2 || i2 == 2) {
                return;
            }
            aVar = new a((Class<? extends Date>) Date.class, i, i2);
            a aVar5 = new a((Class<? extends Date>) Timestamp.class, i, i2);
            a aVar6 = new a((Class<? extends Date>) java.sql.Date.class, i, i2);
            aVar2 = aVar5;
            aVar3 = aVar6;
        }
        list.add(com.google.gson.internal.bind.i.a(Date.class, aVar));
        list.add(com.google.gson.internal.bind.i.a(Timestamp.class, aVar2));
        list.add(com.google.gson.internal.bind.i.a(java.sql.Date.class, aVar3));
    }
}
