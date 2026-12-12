package com.google.gson.internal.bind;

import com.google.gson.stream.JsonToken;
import com.google.gson.v;
import com.google.gson.w;
import def.zx;
import java.io.IOException;
import java.lang.reflect.Type;
import java.util.Collection;
import java.util.Iterator;

/* loaded from: classes.dex */
public final class CollectionTypeAdapterFactory implements w {
    private final com.google.gson.internal.c aUz;

    public CollectionTypeAdapterFactory(com.google.gson.internal.c cVar) {
        this.aUz = cVar;
    }

    @Override // com.google.gson.w
    public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
        Type fb = zxVar.fb();
        Class<? super T> IA = zxVar.IA();
        if (!Collection.class.isAssignableFrom(IA)) {
            return null;
        }
        Type a2 = com.google.gson.internal.b.a(fb, IA);
        return new a(eVar, a2, eVar.a(zx.k(a2)), this.aUz.b(zxVar));
    }

    private static final class a<E> extends v<Collection<E>> {
        private final v<E> aWf;
        private final com.google.gson.internal.h<? extends Collection<E>> aWg;

        public a(com.google.gson.e eVar, Type type, v<E> vVar, com.google.gson.internal.h<? extends Collection<E>> hVar) {
            this.aWf = new h(eVar, vVar, type);
            this.aWg = hVar;
        }

        @Override // com.google.gson.v
        /* renamed from: j, reason: merged with bridge method [inline-methods] */
        public Collection<E> b(com.google.gson.stream.a aVar) throws IOException {
            if (aVar.Io() == JsonToken.NULL) {
                aVar.nextNull();
                return null;
            }
            Collection<E> Ia = this.aWg.Ia();
            aVar.beginArray();
            while (aVar.hasNext()) {
                Ia.add(this.aWf.b(aVar));
            }
            aVar.endArray();
            return Ia;
        }

        @Override // com.google.gson.v
        public void a(com.google.gson.stream.c cVar, Collection<E> collection) throws IOException {
            if (collection == null) {
                cVar.Iz();
                return;
            }
            cVar.Iv();
            Iterator<E> it = collection.iterator();
            while (it.hasNext()) {
                this.aWf.a(cVar, (com.google.gson.stream.c) it.next());
            }
            cVar.Iw();
        }
    }
}
