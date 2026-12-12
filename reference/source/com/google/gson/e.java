package com.google.gson;

import com.google.gson.internal.Excluder;
import com.google.gson.internal.bind.CollectionTypeAdapterFactory;
import com.google.gson.internal.bind.JsonAdapterAnnotationTypeAdapterFactory;
import com.google.gson.internal.bind.MapTypeAdapterFactory;
import com.google.gson.internal.bind.ReflectiveTypeAdapterFactory;
import com.google.gson.stream.JsonToken;
import def.zx;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;
import java.io.StringWriter;
import java.io.Writer;
import java.lang.reflect.Type;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicLongArray;

/* compiled from: Gson.java */
/* loaded from: classes.dex */
public final class e {
    static final boolean aUn = false;
    static final boolean aUo = false;
    static final boolean aUp = false;
    static final boolean aUq = true;
    static final boolean aUr = false;
    static final boolean aUs = false;
    static final boolean aUt = false;
    private static final zx<?> aUu = zx.S(Object.class);
    private static final String aUv = ")]}'\n";
    private final Excluder aUA;
    private final d aUB;
    private final boolean aUC;
    private final boolean aUD;
    private final boolean aUE;
    private final boolean aUF;
    private final boolean aUG;
    private final JsonAdapterAnnotationTypeAdapterFactory aUH;
    private final ThreadLocal<Map<zx<?>, a<?>>> aUw;
    private final Map<zx<?>, v<?>> aUx;
    private final List<w> aUy;
    private final com.google.gson.internal.c aUz;

    public e() {
        this(Excluder.aVk, FieldNamingPolicy.IDENTITY, Collections.emptyMap(), false, false, false, true, false, false, false, LongSerializationPolicy.DEFAULT, Collections.emptyList());
    }

    e(Excluder excluder, d dVar, Map<Type, g<?>> map, boolean z, boolean z2, boolean z3, boolean z4, boolean z5, boolean z6, boolean z7, LongSerializationPolicy longSerializationPolicy, List<w> list) {
        this.aUw = new ThreadLocal<>();
        this.aUx = new ConcurrentHashMap();
        this.aUz = new com.google.gson.internal.c(map);
        this.aUA = excluder;
        this.aUB = dVar;
        this.aUC = z;
        this.aUE = z3;
        this.aUD = z4;
        this.aUF = z5;
        this.aUG = z6;
        ArrayList arrayList = new ArrayList();
        arrayList.add(com.google.gson.internal.bind.i.aXP);
        arrayList.add(com.google.gson.internal.bind.e.aWc);
        arrayList.add(excluder);
        arrayList.addAll(list);
        arrayList.add(com.google.gson.internal.bind.i.aXu);
        arrayList.add(com.google.gson.internal.bind.i.aXd);
        arrayList.add(com.google.gson.internal.bind.i.aWX);
        arrayList.add(com.google.gson.internal.bind.i.aWZ);
        arrayList.add(com.google.gson.internal.bind.i.aXb);
        v<Number> a2 = a(longSerializationPolicy);
        arrayList.add(com.google.gson.internal.bind.i.a(Long.TYPE, Long.class, a2));
        arrayList.add(com.google.gson.internal.bind.i.a(Double.TYPE, Double.class, bJ(z7)));
        arrayList.add(com.google.gson.internal.bind.i.a(Float.TYPE, Float.class, bK(z7)));
        arrayList.add(com.google.gson.internal.bind.i.aXo);
        arrayList.add(com.google.gson.internal.bind.i.aXf);
        arrayList.add(com.google.gson.internal.bind.i.aXh);
        arrayList.add(com.google.gson.internal.bind.i.a(AtomicLong.class, a(a2)));
        arrayList.add(com.google.gson.internal.bind.i.a(AtomicLongArray.class, b(a2)));
        arrayList.add(com.google.gson.internal.bind.i.aXj);
        arrayList.add(com.google.gson.internal.bind.i.aXq);
        arrayList.add(com.google.gson.internal.bind.i.aXw);
        arrayList.add(com.google.gson.internal.bind.i.aXy);
        arrayList.add(com.google.gson.internal.bind.i.a(BigDecimal.class, com.google.gson.internal.bind.i.aXs));
        arrayList.add(com.google.gson.internal.bind.i.a(BigInteger.class, com.google.gson.internal.bind.i.aXt));
        arrayList.add(com.google.gson.internal.bind.i.aXA);
        arrayList.add(com.google.gson.internal.bind.i.aXC);
        arrayList.add(com.google.gson.internal.bind.i.aXG);
        arrayList.add(com.google.gson.internal.bind.i.aXI);
        arrayList.add(com.google.gson.internal.bind.i.aXN);
        arrayList.add(com.google.gson.internal.bind.i.aXE);
        arrayList.add(com.google.gson.internal.bind.i.aWU);
        arrayList.add(com.google.gson.internal.bind.b.aWc);
        arrayList.add(com.google.gson.internal.bind.i.aXL);
        arrayList.add(com.google.gson.internal.bind.g.aWc);
        arrayList.add(com.google.gson.internal.bind.f.aWc);
        arrayList.add(com.google.gson.internal.bind.i.aXJ);
        arrayList.add(com.google.gson.internal.bind.a.aWc);
        arrayList.add(com.google.gson.internal.bind.i.aWS);
        arrayList.add(new CollectionTypeAdapterFactory(this.aUz));
        arrayList.add(new MapTypeAdapterFactory(this.aUz, z2));
        this.aUH = new JsonAdapterAnnotationTypeAdapterFactory(this.aUz);
        arrayList.add(this.aUH);
        arrayList.add(com.google.gson.internal.bind.i.aXQ);
        arrayList.add(new ReflectiveTypeAdapterFactory(this.aUz, dVar, excluder, this.aUH));
        this.aUy = Collections.unmodifiableList(arrayList);
    }

    public Excluder Hg() {
        return this.aUA;
    }

    public d Hh() {
        return this.aUB;
    }

    public boolean Hi() {
        return this.aUC;
    }

    public boolean Hj() {
        return this.aUD;
    }

    private v<Number> bJ(boolean z) {
        if (z) {
            return com.google.gson.internal.bind.i.aXm;
        }
        return new v<Number>() { // from class: com.google.gson.e.1
            @Override // com.google.gson.v
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public Double b(com.google.gson.stream.a aVar) throws IOException {
                if (aVar.Io() == JsonToken.NULL) {
                    aVar.nextNull();
                    return null;
                }
                return Double.valueOf(aVar.nextDouble());
            }

            @Override // com.google.gson.v
            public void a(com.google.gson.stream.c cVar, Number number) throws IOException {
                if (number == null) {
                    cVar.Iz();
                } else {
                    e.p(number.doubleValue());
                    cVar.b(number);
                }
            }
        };
    }

    private v<Number> bK(boolean z) {
        if (z) {
            return com.google.gson.internal.bind.i.aXl;
        }
        return new v<Number>() { // from class: com.google.gson.e.2
            @Override // com.google.gson.v
            /* renamed from: d, reason: merged with bridge method [inline-methods] */
            public Float b(com.google.gson.stream.a aVar) throws IOException {
                if (aVar.Io() == JsonToken.NULL) {
                    aVar.nextNull();
                    return null;
                }
                return Float.valueOf((float) aVar.nextDouble());
            }

            @Override // com.google.gson.v
            public void a(com.google.gson.stream.c cVar, Number number) throws IOException {
                if (number == null) {
                    cVar.Iz();
                } else {
                    e.p(number.floatValue());
                    cVar.b(number);
                }
            }
        };
    }

    static void p(double d) {
        if (Double.isNaN(d) || Double.isInfinite(d)) {
            throw new IllegalArgumentException(d + " is not a valid double value as per JSON specification. To override this behavior, use GsonBuilder.serializeSpecialFloatingPointValues() method.");
        }
    }

    private static v<Number> a(LongSerializationPolicy longSerializationPolicy) {
        if (longSerializationPolicy == LongSerializationPolicy.DEFAULT) {
            return com.google.gson.internal.bind.i.aXk;
        }
        return new v<Number>() { // from class: com.google.gson.e.3
            @Override // com.google.gson.v
            /* renamed from: e, reason: merged with bridge method [inline-methods] */
            public Number b(com.google.gson.stream.a aVar) throws IOException {
                if (aVar.Io() == JsonToken.NULL) {
                    aVar.nextNull();
                    return null;
                }
                return Long.valueOf(aVar.nextLong());
            }

            @Override // com.google.gson.v
            public void a(com.google.gson.stream.c cVar, Number number) throws IOException {
                if (number == null) {
                    cVar.Iz();
                } else {
                    cVar.cr(number.toString());
                }
            }
        };
    }

    private static v<AtomicLong> a(final v<Number> vVar) {
        return new v<AtomicLong>() { // from class: com.google.gson.e.4
            @Override // com.google.gson.v
            public void a(com.google.gson.stream.c cVar, AtomicLong atomicLong) throws IOException {
                v.this.a(cVar, (com.google.gson.stream.c) Long.valueOf(atomicLong.get()));
            }

            @Override // com.google.gson.v
            /* renamed from: f, reason: merged with bridge method [inline-methods] */
            public AtomicLong b(com.google.gson.stream.a aVar) throws IOException {
                return new AtomicLong(((Number) v.this.b(aVar)).longValue());
            }
        }.HU();
    }

    private static v<AtomicLongArray> b(final v<Number> vVar) {
        return new v<AtomicLongArray>() { // from class: com.google.gson.e.5
            @Override // com.google.gson.v
            public void a(com.google.gson.stream.c cVar, AtomicLongArray atomicLongArray) throws IOException {
                cVar.Iv();
                int length = atomicLongArray.length();
                for (int i = 0; i < length; i++) {
                    v.this.a(cVar, (com.google.gson.stream.c) Long.valueOf(atomicLongArray.get(i)));
                }
                cVar.Iw();
            }

            @Override // com.google.gson.v
            /* renamed from: g, reason: merged with bridge method [inline-methods] */
            public AtomicLongArray b(com.google.gson.stream.a aVar) throws IOException {
                ArrayList arrayList = new ArrayList();
                aVar.beginArray();
                while (aVar.hasNext()) {
                    arrayList.add(Long.valueOf(((Number) v.this.b(aVar)).longValue()));
                }
                aVar.endArray();
                int size = arrayList.size();
                AtomicLongArray atomicLongArray = new AtomicLongArray(size);
                for (int i = 0; i < size; i++) {
                    atomicLongArray.set(i, ((Long) arrayList.get(i)).longValue());
                }
                return atomicLongArray;
            }
        }.HU();
    }

    public <T> v<T> a(zx<T> zxVar) {
        v<T> vVar = (v) this.aUx.get(zxVar == null ? aUu : zxVar);
        if (vVar != null) {
            return vVar;
        }
        Map<zx<?>, a<?>> map = this.aUw.get();
        boolean z = false;
        if (map == null) {
            map = new HashMap<>();
            this.aUw.set(map);
            z = true;
        }
        a<?> aVar = map.get(zxVar);
        if (aVar != null) {
            return aVar;
        }
        try {
            a<?> aVar2 = new a<>();
            map.put(zxVar, aVar2);
            Iterator<w> it = this.aUy.iterator();
            while (it.hasNext()) {
                v<T> a2 = it.next().a(this, zxVar);
                if (a2 != null) {
                    aVar2.c(a2);
                    this.aUx.put(zxVar, a2);
                    return a2;
                }
            }
            throw new IllegalArgumentException("GSON cannot handle " + zxVar);
        } finally {
            map.remove(zxVar);
            if (z) {
                this.aUw.remove();
            }
        }
    }

    public <T> v<T> a(w wVar, zx<T> zxVar) {
        if (!this.aUy.contains(wVar)) {
            wVar = this.aUH;
        }
        boolean z = false;
        for (w wVar2 : this.aUy) {
            if (z) {
                v<T> a2 = wVar2.a(this, zxVar);
                if (a2 != null) {
                    return a2;
                }
            } else if (wVar2 == wVar) {
                z = true;
            }
        }
        throw new IllegalArgumentException("GSON cannot serialize " + zxVar);
    }

    public <T> v<T> I(Class<T> cls) {
        return a(zx.S(cls));
    }

    public k V(Object obj) {
        if (obj == null) {
            return m.aUW;
        }
        return b(obj, obj.getClass());
    }

    public k b(Object obj, Type type) {
        com.google.gson.internal.bind.d dVar = new com.google.gson.internal.bind.d();
        a(obj, type, dVar);
        return dVar.It();
    }

    public String W(Object obj) {
        if (obj == null) {
            return a(m.aUW);
        }
        return c(obj, obj.getClass());
    }

    public String c(Object obj, Type type) {
        StringWriter stringWriter = new StringWriter();
        a(obj, type, stringWriter);
        return stringWriter.toString();
    }

    public void a(Object obj, Appendable appendable) throws l {
        if (obj != null) {
            a(obj, obj.getClass(), appendable);
        } else {
            a((k) m.aUW, appendable);
        }
    }

    public void a(Object obj, Type type, Appendable appendable) throws l {
        try {
            a(obj, type, a(com.google.gson.internal.j.b(appendable)));
        } catch (IOException e) {
            throw new l(e);
        }
    }

    public void a(Object obj, Type type, com.google.gson.stream.c cVar) throws l {
        v a2 = a(zx.k(type));
        boolean isLenient = cVar.isLenient();
        cVar.setLenient(true);
        boolean IK = cVar.IK();
        cVar.bN(this.aUD);
        boolean IL = cVar.IL();
        cVar.bO(this.aUC);
        try {
            try {
                a2.a(cVar, (com.google.gson.stream.c) obj);
            } catch (IOException e) {
                throw new l(e);
            }
        } finally {
            cVar.setLenient(isLenient);
            cVar.bN(IK);
            cVar.bO(IL);
        }
    }

    public String a(k kVar) {
        StringWriter stringWriter = new StringWriter();
        a(kVar, (Appendable) stringWriter);
        return stringWriter.toString();
    }

    public void a(k kVar, Appendable appendable) throws l {
        try {
            a(kVar, a(com.google.gson.internal.j.b(appendable)));
        } catch (IOException e) {
            throw new l(e);
        }
    }

    public com.google.gson.stream.c a(Writer writer) throws IOException {
        if (this.aUE) {
            writer.write(aUv);
        }
        com.google.gson.stream.c cVar = new com.google.gson.stream.c(writer);
        if (this.aUF) {
            cVar.setIndent("  ");
        }
        cVar.bO(this.aUC);
        return cVar;
    }

    public com.google.gson.stream.a b(Reader reader) {
        com.google.gson.stream.a aVar = new com.google.gson.stream.a(reader);
        aVar.setLenient(this.aUG);
        return aVar;
    }

    public void a(k kVar, com.google.gson.stream.c cVar) throws l {
        boolean isLenient = cVar.isLenient();
        cVar.setLenient(true);
        boolean IK = cVar.IK();
        cVar.bN(this.aUD);
        boolean IL = cVar.IL();
        cVar.bO(this.aUC);
        try {
            try {
                com.google.gson.internal.j.b(kVar, cVar);
            } catch (IOException e) {
                throw new l(e);
            }
        } finally {
            cVar.setLenient(isLenient);
            cVar.bN(IK);
            cVar.bO(IL);
        }
    }

    public <T> T e(String str, Class<T> cls) throws u {
        return (T) com.google.gson.internal.i.N(cls).cast(c(str, (Type) cls));
    }

    public <T> T c(String str, Type type) throws u {
        if (str == null) {
            return null;
        }
        return (T) a(new StringReader(str), type);
    }

    public <T> T a(Reader reader, Class<T> cls) throws u, l {
        com.google.gson.stream.a b = b(reader);
        Object a2 = a(b, cls);
        a(a2, b);
        return (T) com.google.gson.internal.i.N(cls).cast(a2);
    }

    public <T> T a(Reader reader, Type type) throws l, u {
        com.google.gson.stream.a b = b(reader);
        T t = (T) a(b, type);
        a(t, b);
        return t;
    }

    private static void a(Object obj, com.google.gson.stream.a aVar) {
        if (obj != null) {
            try {
                if (aVar.Io() == JsonToken.END_DOCUMENT) {
                } else {
                    throw new l("JSON document was not fully consumed.");
                }
            } catch (com.google.gson.stream.d e) {
                throw new u(e);
            } catch (IOException e2) {
                throw new l(e2);
            }
        }
    }

    public <T> T a(com.google.gson.stream.a aVar, Type type) throws l, u {
        boolean isLenient = aVar.isLenient();
        boolean z = true;
        aVar.setLenient(true);
        try {
            try {
                try {
                    aVar.Io();
                    z = false;
                    T b = a(zx.k(type)).b(aVar);
                    aVar.setLenient(isLenient);
                    return b;
                } catch (IOException e) {
                    throw new u(e);
                }
            } catch (EOFException e2) {
                if (!z) {
                    throw new u(e2);
                }
                aVar.setLenient(isLenient);
                return null;
            } catch (IllegalStateException e3) {
                throw new u(e3);
            }
        } catch (Throwable th) {
            aVar.setLenient(isLenient);
            throw th;
        }
    }

    public <T> T a(k kVar, Class<T> cls) throws u {
        return (T) com.google.gson.internal.i.N(cls).cast(a(kVar, (Type) cls));
    }

    public <T> T a(k kVar, Type type) throws u {
        if (kVar == null) {
            return null;
        }
        return (T) a(new com.google.gson.internal.bind.c(kVar), type);
    }

    /* compiled from: Gson.java */
    static class a<T> extends v<T> {
        private v<T> aUK;

        a() {
        }

        public void c(v<T> vVar) {
            if (this.aUK != null) {
                throw new AssertionError();
            }
            this.aUK = vVar;
        }

        @Override // com.google.gson.v
        public T b(com.google.gson.stream.a aVar) throws IOException {
            if (this.aUK == null) {
                throw new IllegalStateException();
            }
            return this.aUK.b(aVar);
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, T t) throws IOException {
            if (this.aUK == null) {
                throw new IllegalStateException();
            }
            this.aUK.a(cVar, (com.google.gson.stream.c) t);
        }
    }

    public String toString() {
        return "{serializeNulls:" + this.aUC + ",factories:" + this.aUy + ",instanceCreators:" + this.aUz + com.alipay.sdk.util.i.d;
    }
}
