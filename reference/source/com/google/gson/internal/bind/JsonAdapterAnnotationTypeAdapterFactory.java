package com.google.gson.internal.bind;

import com.google.gson.j;
import com.google.gson.s;
import com.google.gson.v;
import com.google.gson.w;
import def.zs;
import def.zx;

/* loaded from: classes.dex */
public final class JsonAdapterAnnotationTypeAdapterFactory implements w {
    private final com.google.gson.internal.c aUz;

    public JsonAdapterAnnotationTypeAdapterFactory(com.google.gson.internal.c cVar) {
        this.aUz = cVar;
    }

    @Override // com.google.gson.w
    public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
        zs zsVar = (zs) zxVar.IA().getAnnotation(zs.class);
        if (zsVar == null) {
            return null;
        }
        return (v<T>) a(this.aUz, eVar, zxVar, zsVar);
    }

    v<?> a(com.google.gson.internal.c cVar, com.google.gson.e eVar, zx<?> zxVar, zs zsVar) {
        v<?> treeTypeAdapter;
        Object Ia = cVar.b(zx.S(zsVar.value())).Ia();
        if (Ia instanceof v) {
            treeTypeAdapter = (v) Ia;
        } else if (Ia instanceof w) {
            treeTypeAdapter = ((w) Ia).a(eVar, zxVar);
        } else {
            boolean z = Ia instanceof s;
            if (z || (Ia instanceof j)) {
                treeTypeAdapter = new TreeTypeAdapter<>(z ? (s) Ia : null, Ia instanceof j ? (j) Ia : null, eVar, zxVar, null);
            } else {
                throw new IllegalArgumentException("Invalid attempt to bind an instance of " + Ia.getClass().getName() + " as a @JsonAdapter for " + zxVar.toString() + ". @JsonAdapter value must be a TypeAdapter, TypeAdapterFactory, JsonSerializer or JsonDeserializer.");
            }
        }
        return (treeTypeAdapter == null || !zsVar.HX()) ? treeTypeAdapter : treeTypeAdapter.HU();
    }
}
