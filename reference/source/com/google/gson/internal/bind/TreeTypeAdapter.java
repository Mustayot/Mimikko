package com.google.gson.internal.bind;

import com.google.gson.j;
import com.google.gson.k;
import com.google.gson.o;
import com.google.gson.r;
import com.google.gson.s;
import com.google.gson.v;
import com.google.gson.w;
import def.zx;
import java.io.IOException;
import java.lang.reflect.Type;

/* loaded from: classes.dex */
public final class TreeTypeAdapter<T> extends v<T> {
    private v<T> aUK;
    private final s<T> aWH;
    private final j<T> aWI;
    private final zx<T> aWJ;
    private final w aWK;
    private final TreeTypeAdapter<T>.a aWL = new a();
    final com.google.gson.e gson;

    public TreeTypeAdapter(s<T> sVar, j<T> jVar, com.google.gson.e eVar, zx<T> zxVar, w wVar) {
        this.aWH = sVar;
        this.aWI = jVar;
        this.gson = eVar;
        this.aWJ = zxVar;
        this.aWK = wVar;
    }

    @Override // com.google.gson.v
    public T b(com.google.gson.stream.a aVar) throws IOException {
        if (this.aWI == null) {
            return Ie().b(aVar);
        }
        k h = com.google.gson.internal.j.h(aVar);
        if (h.HH()) {
            return null;
        }
        return this.aWI.a(h, this.aWJ.fb(), this.aWL);
    }

    @Override // com.google.gson.v
    public void a(com.google.gson.stream.c cVar, T t) throws IOException {
        if (this.aWH == null) {
            Ie().a(cVar, (com.google.gson.stream.c) t);
        } else if (t == null) {
            cVar.Iz();
        } else {
            com.google.gson.internal.j.b(this.aWH.a(t, this.aWJ.fb(), this.aWL), cVar);
        }
    }

    private v<T> Ie() {
        v<T> vVar = this.aUK;
        if (vVar != null) {
            return vVar;
        }
        v<T> a2 = this.gson.a(this.aWK, this.aWJ);
        this.aUK = a2;
        return a2;
    }

    public static w a(zx<?> zxVar, Object obj) {
        return new SingleTypeFactory(obj, zxVar, false, null);
    }

    public static w b(zx<?> zxVar, Object obj) {
        return new SingleTypeFactory(obj, zxVar, zxVar.fb() == zxVar.IA(), null);
    }

    public static w b(Class<?> cls, Object obj) {
        return new SingleTypeFactory(obj, null, false, cls);
    }

    private static final class SingleTypeFactory implements w {
        private final s<?> aWH;
        private final j<?> aWI;
        private final zx<?> aWN;
        private final boolean aWO;
        private final Class<?> aWP;

        SingleTypeFactory(Object obj, zx<?> zxVar, boolean z, Class<?> cls) {
            this.aWH = obj instanceof s ? (s) obj : null;
            this.aWI = obj instanceof j ? (j) obj : null;
            com.google.gson.internal.a.checkArgument((this.aWH == null && this.aWI == null) ? false : true);
            this.aWN = zxVar;
            this.aWO = z;
            this.aWP = cls;
        }

        @Override // com.google.gson.w
        public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
            boolean isAssignableFrom;
            if (this.aWN != null) {
                isAssignableFrom = this.aWN.equals(zxVar) || (this.aWO && this.aWN.fb() == zxVar.IA());
            } else {
                isAssignableFrom = this.aWP.isAssignableFrom(zxVar.IA());
            }
            if (isAssignableFrom) {
                return new TreeTypeAdapter(this.aWH, this.aWI, eVar, zxVar, this);
            }
            return null;
        }
    }

    private final class a implements com.google.gson.i, r {
        private a() {
        }

        @Override // com.google.gson.r
        public k Z(Object obj) {
            return TreeTypeAdapter.this.gson.V(obj);
        }

        @Override // com.google.gson.r
        public k d(Object obj, Type type) {
            return TreeTypeAdapter.this.gson.b(obj, type);
        }

        @Override // com.google.gson.i
        public <R> R b(k kVar, Type type) throws o {
            return (R) TreeTypeAdapter.this.gson.a(kVar, type);
        }
    }
}
