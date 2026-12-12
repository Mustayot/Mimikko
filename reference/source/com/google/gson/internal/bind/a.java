package com.google.gson.internal.bind;

import com.google.gson.stream.JsonToken;
import com.google.gson.v;
import com.google.gson.w;
import def.zx;
import java.io.IOException;
import java.lang.reflect.Array;
import java.lang.reflect.GenericArrayType;
import java.lang.reflect.Type;
import java.util.ArrayList;

/* compiled from: ArrayTypeAdapter.java */
/* loaded from: classes.dex */
public final class a<E> extends v<Object> {
    public static final w aWc = new w() { // from class: com.google.gson.internal.bind.ArrayTypeAdapter$1
        @Override // com.google.gson.w
        public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
            Type fb = zxVar.fb();
            if (!(fb instanceof GenericArrayType) && (!(fb instanceof Class) || !((Class) fb).isArray())) {
                return null;
            }
            Type g = com.google.gson.internal.b.g(fb);
            return new a(eVar, eVar.a(zx.k(g)), com.google.gson.internal.b.getRawType(g));
        }
    };
    private final Class<E> aWd;
    private final v<E> aWe;

    public a(com.google.gson.e eVar, v<E> vVar, Class<E> cls) {
        this.aWe = new h(eVar, vVar, cls);
        this.aWd = cls;
    }

    @Override // com.google.gson.v
    public Object b(com.google.gson.stream.a aVar) throws IOException {
        if (aVar.Io() == JsonToken.NULL) {
            aVar.nextNull();
            return null;
        }
        ArrayList arrayList = new ArrayList();
        aVar.beginArray();
        while (aVar.hasNext()) {
            arrayList.add(this.aWe.b(aVar));
        }
        aVar.endArray();
        int size = arrayList.size();
        Object newInstance = Array.newInstance((Class<?>) this.aWd, size);
        for (int i = 0; i < size; i++) {
            Array.set(newInstance, i, arrayList.get(i));
        }
        return newInstance;
    }

    @Override // com.google.gson.v
    public void a(com.google.gson.stream.c cVar, Object obj) throws IOException {
        if (obj == null) {
            cVar.Iz();
            return;
        }
        cVar.Iv();
        int length = Array.getLength(obj);
        for (int i = 0; i < length; i++) {
            this.aWe.a(cVar, (com.google.gson.stream.c) Array.get(obj, i));
        }
        cVar.Iw();
    }
}
