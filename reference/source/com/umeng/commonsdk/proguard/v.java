package com.umeng.commonsdk.proguard;

import com.umeng.commonsdk.proguard.s;
import com.umeng.commonsdk.proguard.v;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* compiled from: TUnion.java */
/* loaded from: classes2.dex */
public abstract class v<T extends v<?, ?>, F extends s> implements l<T, F> {
    private static final Map<Class<? extends as>, at> c = new HashMap();
    protected Object a;
    protected F b;

    protected abstract F a(short s);

    protected abstract Object a(ak akVar, af afVar) throws r;

    protected abstract Object a(ak akVar, short s) throws r;

    protected abstract void a(ak akVar) throws r;

    protected abstract void b(ak akVar) throws r;

    protected abstract void b(F f, Object obj) throws ClassCastException;

    protected abstract af c(F f);

    protected abstract ap d();

    protected v() {
        this.b = null;
        this.a = null;
    }

    static {
        c.put(au.class, new b());
        c.put(av.class, new d());
    }

    protected v(F f, Object obj) {
        a((v<T, F>) f, obj);
    }

    protected v(v<T, F> vVar) {
        if (!vVar.getClass().equals(getClass())) {
            throw new ClassCastException();
        }
        this.b = vVar.b;
        this.a = a(vVar.a);
    }

    private static Object a(Object obj) {
        if (obj instanceof l) {
            return ((l) obj).deepCopy();
        }
        if (obj instanceof ByteBuffer) {
            return m.d((ByteBuffer) obj);
        }
        if (obj instanceof List) {
            return a((List) obj);
        }
        if (obj instanceof Set) {
            return a((Set) obj);
        }
        return obj instanceof Map ? a((Map<Object, Object>) obj) : obj;
    }

    private static Map a(Map<Object, Object> map) {
        HashMap hashMap = new HashMap();
        for (Map.Entry<Object, Object> entry : map.entrySet()) {
            hashMap.put(a(entry.getKey()), a(entry.getValue()));
        }
        return hashMap;
    }

    private static Set a(Set set) {
        HashSet hashSet = new HashSet();
        Iterator it = set.iterator();
        while (it.hasNext()) {
            hashSet.add(a(it.next()));
        }
        return hashSet;
    }

    private static List a(List list) {
        ArrayList arrayList = new ArrayList(list.size());
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(a(it.next()));
        }
        return arrayList;
    }

    public F a() {
        return this.b;
    }

    public Object b() {
        return this.a;
    }

    public Object a(F f) {
        if (f != this.b) {
            throw new IllegalArgumentException("Cannot get the value of field " + f + " because union's set field is " + this.b);
        }
        return b();
    }

    public Object a(int i) {
        return a((v<T, F>) a((short) i));
    }

    public boolean c() {
        return this.b != null;
    }

    public boolean b(F f) {
        return this.b == f;
    }

    public boolean b(int i) {
        return b((v<T, F>) a((short) i));
    }

    @Override // com.umeng.commonsdk.proguard.l
    public void read(ak akVar) throws r {
        c.get(akVar.D()).b().b(akVar, this);
    }

    public void a(F f, Object obj) {
        b(f, obj);
        this.b = f;
        this.a = obj;
    }

    public void a(int i, Object obj) {
        a((v<T, F>) a((short) i), obj);
    }

    @Override // com.umeng.commonsdk.proguard.l
    public void write(ak akVar) throws r {
        c.get(akVar.D()).b().a(akVar, this);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("<");
        sb.append(getClass().getSimpleName());
        sb.append(" ");
        if (a() != null) {
            Object b2 = b();
            sb.append(c(a()).a);
            sb.append(":");
            if (b2 instanceof ByteBuffer) {
                m.a((ByteBuffer) b2, sb);
            } else {
                sb.append(b2.toString());
            }
        }
        sb.append(">");
        return sb.toString();
    }

    @Override // com.umeng.commonsdk.proguard.l
    public final void clear() {
        this.b = null;
        this.a = null;
    }

    /* compiled from: TUnion.java */
    private static class b implements at {
        private b() {
        }

        @Override // com.umeng.commonsdk.proguard.at
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public a b() {
            return new a();
        }
    }

    /* compiled from: TUnion.java */
    private static class a extends au<v> {
        private a() {
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void b(ak akVar, v vVar) throws r {
            vVar.b = null;
            vVar.a = null;
            akVar.j();
            af l = akVar.l();
            vVar.a = vVar.a(akVar, l);
            if (vVar.a != null) {
                vVar.b = (F) vVar.a(l.c);
            }
            akVar.m();
            akVar.l();
            akVar.k();
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(ak akVar, v vVar) throws r {
            if (vVar.a() == null || vVar.b() == null) {
                throw new al("Cannot write a TUnion with no set value!");
            }
            akVar.a(vVar.d());
            akVar.a(vVar.c(vVar.b));
            vVar.a(akVar);
            akVar.c();
            akVar.d();
            akVar.b();
        }
    }

    /* compiled from: TUnion.java */
    private static class d implements at {
        private d() {
        }

        @Override // com.umeng.commonsdk.proguard.at
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public c b() {
            return new c();
        }
    }

    /* compiled from: TUnion.java */
    private static class c extends av<v> {
        private c() {
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void b(ak akVar, v vVar) throws r {
            vVar.b = null;
            vVar.a = null;
            short v = akVar.v();
            vVar.a = vVar.a(akVar, v);
            if (vVar.a != null) {
                vVar.b = (F) vVar.a(v);
            }
        }

        @Override // com.umeng.commonsdk.proguard.as
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(ak akVar, v vVar) throws r {
            if (vVar.a() == null || vVar.b() == null) {
                throw new al("Cannot write a TUnion with no set value!");
            }
            akVar.a(vVar.b.a());
            vVar.b(akVar);
        }
    }
}
