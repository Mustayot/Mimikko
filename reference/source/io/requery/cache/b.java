package io.requery.cache;

import java.util.LinkedList;
import javax.cache.CacheManager;

/* compiled from: EntityCacheBuilder.java */
/* loaded from: classes2.dex */
public class b {
    private boolean dEh;
    private boolean dEi;
    private CacheManager dEj;
    private final io.requery.meta.f model;

    public b(io.requery.meta.f fVar) {
        if (fVar == null) {
            throw new IllegalArgumentException();
        }
        this.model = fVar;
    }

    public b fY(boolean z) {
        this.dEh = z;
        return this;
    }

    public b fZ(boolean z) {
        this.dEi = z;
        return this;
    }

    public b a(CacheManager cacheManager) {
        this.dEj = cacheManager;
        return this;
    }

    public io.requery.f aGo() {
        LinkedList linkedList = new LinkedList();
        if (this.dEh) {
            linkedList.add(new f());
        }
        if (this.dEi) {
            e.a(this.model);
            linkedList.add(new d(this.model, this.dEj));
        }
        if (linkedList.isEmpty()) {
            return new a();
        }
        return new c(linkedList);
    }
}
