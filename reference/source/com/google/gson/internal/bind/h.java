package com.google.gson.internal.bind;

import com.google.gson.internal.bind.ReflectiveTypeAdapterFactory;
import com.google.gson.v;
import def.zx;
import java.io.IOException;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;

/* compiled from: TypeAdapterRuntimeTypeWrapper.java */
/* loaded from: classes.dex */
final class h<T> extends v<T> {
    private final v<T> aUK;
    private final com.google.gson.e aWQ;
    private final Type mO;

    h(com.google.gson.e eVar, v<T> vVar, Type type) {
        this.aWQ = eVar;
        this.aUK = vVar;
        this.mO = type;
    }

    @Override // com.google.gson.v
    public T b(com.google.gson.stream.a aVar) throws IOException {
        return this.aUK.b(aVar);
    }

    @Override // com.google.gson.v
    public void a(com.google.gson.stream.c cVar, T t) throws IOException {
        v<T> vVar = this.aUK;
        Type b = b(this.mO, t);
        if (b != this.mO) {
            vVar = this.aWQ.a(zx.k(b));
            if ((vVar instanceof ReflectiveTypeAdapterFactory.a) && !(this.aUK instanceof ReflectiveTypeAdapterFactory.a)) {
                vVar = this.aUK;
            }
        }
        vVar.a(cVar, (com.google.gson.stream.c) t);
    }

    private Type b(Type type, Object obj) {
        return obj != null ? (type == Object.class || (type instanceof TypeVariable) || (type instanceof Class)) ? obj.getClass() : type : type;
    }
}
