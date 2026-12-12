package com.google.gson.internal.bind;

import com.google.gson.internal.Excluder;
import com.google.gson.stream.JsonToken;
import com.google.gson.u;
import com.google.gson.v;
import com.google.gson.w;
import def.zs;
import def.zt;
import def.zx;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public final class ReflectiveTypeAdapterFactory implements w {
    private final Excluder aUA;
    private final JsonAdapterAnnotationTypeAdapterFactory aUH;
    private final com.google.gson.d aUM;
    private final com.google.gson.internal.c aUz;

    public ReflectiveTypeAdapterFactory(com.google.gson.internal.c cVar, com.google.gson.d dVar, Excluder excluder, JsonAdapterAnnotationTypeAdapterFactory jsonAdapterAnnotationTypeAdapterFactory) {
        this.aUz = cVar;
        this.aUM = dVar;
        this.aUA = excluder;
        this.aUH = jsonAdapterAnnotationTypeAdapterFactory;
    }

    public boolean a(Field field, boolean z) {
        return a(field, z, this.aUA);
    }

    static boolean a(Field field, boolean z, Excluder excluder) {
        return (excluder.b(field.getType(), z) || excluder.a(field, z)) ? false : true;
    }

    private List<String> a(Field field) {
        zt ztVar = (zt) field.getAnnotation(zt.class);
        if (ztVar == null) {
            return Collections.singletonList(this.aUM.translateName(field));
        }
        String value = ztVar.value();
        String[] HY = ztVar.HY();
        if (HY.length == 0) {
            return Collections.singletonList(value);
        }
        ArrayList arrayList = new ArrayList(HY.length + 1);
        arrayList.add(value);
        for (String str : HY) {
            arrayList.add(str);
        }
        return arrayList;
    }

    @Override // com.google.gson.w
    public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
        Class<? super T> IA = zxVar.IA();
        if (Object.class.isAssignableFrom(IA)) {
            return new a(this.aUz.b(zxVar), a(eVar, (zx<?>) zxVar, (Class<?>) IA));
        }
        return null;
    }

    private b a(final com.google.gson.e eVar, final Field field, String str, final zx<?> zxVar, boolean z, boolean z2) {
        final boolean h = com.google.gson.internal.i.h(zxVar.IA());
        zs zsVar = (zs) field.getAnnotation(zs.class);
        v<?> a2 = zsVar != null ? this.aUH.a(this.aUz, eVar, zxVar, zsVar) : null;
        final boolean z3 = a2 != null;
        if (a2 == null) {
            a2 = eVar.a(zxVar);
        }
        final v<?> vVar = a2;
        return new b(str, z, z2) { // from class: com.google.gson.internal.bind.ReflectiveTypeAdapterFactory.1
            @Override // com.google.gson.internal.bind.ReflectiveTypeAdapterFactory.b
            void a(com.google.gson.stream.c cVar, Object obj) throws IOException, IllegalAccessException {
                (z3 ? vVar : new h(eVar, vVar, zxVar.fb())).a(cVar, (com.google.gson.stream.c) field.get(obj));
            }

            @Override // com.google.gson.internal.bind.ReflectiveTypeAdapterFactory.b
            void a(com.google.gson.stream.a aVar, Object obj) throws IOException, IllegalAccessException {
                Object b2 = vVar.b(aVar);
                if (b2 == null && h) {
                    return;
                }
                field.set(obj, b2);
            }

            @Override // com.google.gson.internal.bind.ReflectiveTypeAdapterFactory.b
            public boolean aa(Object obj) throws IOException, IllegalAccessException {
                return this.aWE && field.get(obj) != obj;
            }
        };
    }

    private Map<String, b> a(com.google.gson.e eVar, zx<?> zxVar, Class<?> cls) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (cls.isInterface()) {
            return linkedHashMap;
        }
        Type fb = zxVar.fb();
        zx<?> zxVar2 = zxVar;
        Class<?> cls2 = cls;
        while (cls2 != Object.class) {
            Field[] declaredFields = cls2.getDeclaredFields();
            int length = declaredFields.length;
            boolean z = false;
            int i = 0;
            while (i < length) {
                Field field = declaredFields[i];
                boolean a2 = a(field, true);
                boolean a3 = a(field, z);
                if (a2 || a3) {
                    field.setAccessible(true);
                    Type resolve = com.google.gson.internal.b.resolve(zxVar2.fb(), cls2, field.getGenericType());
                    List<String> a4 = a(field);
                    int size = a4.size();
                    b bVar = null;
                    int i2 = 0;
                    while (i2 < size) {
                        String str = a4.get(i2);
                        boolean z2 = i2 != 0 ? false : a2;
                        b bVar2 = bVar;
                        int i3 = i2;
                        int i4 = size;
                        List<String> list = a4;
                        Field field2 = field;
                        bVar = bVar2 == null ? (b) linkedHashMap.put(str, a(eVar, field, str, zx.k(resolve), z2, a3)) : bVar2;
                        i2 = i3 + 1;
                        a2 = z2;
                        a4 = list;
                        size = i4;
                        field = field2;
                    }
                    b bVar3 = bVar;
                    if (bVar3 != null) {
                        throw new IllegalArgumentException(fb + " declares multiple JSON fields named " + bVar3.name);
                    }
                }
                i++;
                z = false;
            }
            zxVar2 = zx.k(com.google.gson.internal.b.resolve(zxVar2.fb(), cls2, cls2.getGenericSuperclass()));
            cls2 = zxVar2.IA();
        }
        return linkedHashMap;
    }

    static abstract class b {
        final boolean aWE;
        final boolean aWF;
        final String name;

        abstract void a(com.google.gson.stream.a aVar, Object obj) throws IOException, IllegalAccessException;

        abstract void a(com.google.gson.stream.c cVar, Object obj) throws IOException, IllegalAccessException;

        abstract boolean aa(Object obj) throws IOException, IllegalAccessException;

        protected b(String str, boolean z, boolean z2) {
            this.name = str;
            this.aWE = z;
            this.aWF = z2;
        }
    }

    public static final class a<T> extends v<T> {
        private final Map<String, b> aWD;
        private final com.google.gson.internal.h<T> aWg;

        a(com.google.gson.internal.h<T> hVar, Map<String, b> map) {
            this.aWg = hVar;
            this.aWD = map;
        }

        @Override // com.google.gson.v
        public T b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            T Ia = this.aWg.Ia();
            try {
                aVar.beginObject();
                while (aVar.hasNext()) {
                    b bVar = this.aWD.get(aVar.nextName());
                    if (bVar != null && bVar.aWF) {
                        bVar.a(aVar, Ia);
                    }
                    aVar.skipValue();
                }
                aVar.endObject();
                return Ia;
            } catch (IllegalAccessException e) {
                throw new AssertionError(e);
            } catch (IllegalStateException e2) {
                throw new u(e2);
            }
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, T t) throws IOException {
            if (t == null) {
                cVar.Iz();
                return;
            }
            cVar.Ix();
            try {
                for (b bVar : this.aWD.values()) {
                    if (bVar.aa(t)) {
                        cVar.cq(bVar.name);
                        bVar.a(cVar, t);
                    }
                }
                cVar.Iy();
            } catch (IllegalAccessException e) {
                throw new AssertionError(e);
            }
        }
    }
}
