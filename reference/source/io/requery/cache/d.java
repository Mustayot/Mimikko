package io.requery.cache;

import io.requery.meta.r;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import javax.cache.Cache;
import javax.cache.CacheException;
import javax.cache.CacheManager;
import javax.cache.configuration.Factory;
import javax.cache.configuration.MutableConfiguration;
import javax.cache.expiry.EternalExpiryPolicy;
import javax.cache.expiry.ExpiryPolicy;

/* compiled from: SerializableEntityCache.java */
/* loaded from: classes2.dex */
public class d implements io.requery.f {
    private final CacheManager dEj;
    private final io.requery.util.b<Cache<?, ?>> dEl;
    private final Factory<ExpiryPolicy> dEm;
    private final io.requery.meta.f model;

    public d(io.requery.meta.f fVar, CacheManager cacheManager) {
        if (cacheManager == null) {
            throw new IllegalArgumentException();
        }
        this.model = fVar;
        this.dEj = cacheManager;
        this.dEm = EternalExpiryPolicy.factoryOf();
        this.dEl = new io.requery.util.b<>();
    }

    protected String a(r<?> rVar) {
        return rVar.getName();
    }

    protected <K, V> void a(MutableConfiguration<K, V> mutableConfiguration) {
        mutableConfiguration.setExpiryPolicyFactory(this.dEm);
    }

    private <T> Class b(r<T> rVar) {
        Set<io.requery.meta.a<T, ?>> aHe = rVar.aHe();
        if (aHe.isEmpty()) {
            return Integer.class;
        }
        if (aHe.size() == 1) {
            io.requery.meta.a next = aHe.iterator().next();
            if (next.aGO()) {
                next = next.aGL().get();
            }
            Class<?> aGr = next.aGr();
            if (!aGr.isPrimitive()) {
                return aGr;
            }
            if (aGr == Integer.TYPE) {
                return Integer.class;
            }
            return aGr == Long.TYPE ? Long.class : aGr;
        }
        return io.requery.proxy.f.class;
    }

    protected <K, T> Cache<K, SerializedEntity<T>> a(String str, r<T> rVar) {
        Class b = b(rVar);
        if (b == null) {
            throw new IllegalStateException();
        }
        MutableConfiguration mutableConfiguration = new MutableConfiguration();
        mutableConfiguration.setTypes(b, SerializedEntity.class);
        a(mutableConfiguration);
        return this.dEj.createCache(str, mutableConfiguration);
    }

    private <K, T> Cache<K, SerializedEntity<T>> al(Class<T> cls) {
        r<?> ap = this.model.ap(cls);
        String a = a(ap);
        Cache<K, SerializedEntity<T>> cache = this.dEj.getCache(a);
        if (cache != null) {
            return cache;
        }
        try {
            return a(a, ap);
        } catch (CacheException e) {
            Cache<K, SerializedEntity<T>> cache2 = this.dEj.getCache(a);
            if (cache2 != null) {
                return cache2;
            }
            throw e;
        }
    }

    private Cache am(Class<?> cls) {
        Cache<?, ?> cache;
        synchronized (this.dEl) {
            cache = this.dEl.get(cls);
            if (cache == null) {
                r<?> ap = this.model.ap(cls);
                cache = this.dEj.getCache(a(ap), b(ap), SerializedEntity.class);
            }
        }
        return cache;
    }

    @Override // io.requery.f
    public <T> T e(Class<T> cls, Object obj) {
        SerializedEntity serializedEntity;
        Cache am = am(cls);
        if (am != null && am.isClosed()) {
            am = null;
        }
        if (am == null || (serializedEntity = (SerializedEntity) am.get(obj)) == null) {
            return null;
        }
        return cls.cast(serializedEntity.getEntity());
    }

    @Override // io.requery.f
    public <T> void a(Class<T> cls, Object obj, T t) {
        Cache am;
        synchronized (this.dEl) {
            am = am(cls);
            if (am == null) {
                am = al(cls);
            }
        }
        am.put(obj, new SerializedEntity(cls, t));
    }

    @Override // io.requery.f
    public boolean f(Class<?> cls, Object obj) {
        Cache am = am(cls);
        return (am == null || am.isClosed() || !am.containsKey(obj)) ? false : true;
    }

    @Override // io.requery.f
    public void ag(Class<?> cls) {
        Cache am = am(cls);
        if (am != null) {
            am.clear();
            this.dEj.destroyCache(a(this.model.ap(cls)));
            synchronized (this.dEl) {
                this.dEl.remove(cls);
            }
            am.close();
        }
    }

    @Override // io.requery.f
    public void g(Class<?> cls, Object obj) {
        Cache am = am(cls);
        if (am == null || am.isClosed()) {
            return;
        }
        am.remove(obj);
    }

    @Override // io.requery.f
    public void clear() {
        synchronized (this.dEl) {
            Iterator<Map.Entry<Class<?>, Cache<?, ?>>> it = this.dEl.entrySet().iterator();
            while (it.hasNext()) {
                ag(it.next().getKey());
            }
        }
    }
}
