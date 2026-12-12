package io.requery.cache;

import java.util.Iterator;
import java.util.List;

/* compiled from: LayeredEntityCache.java */
/* loaded from: classes2.dex */
public class c implements io.requery.f {
    private final List<io.requery.f> dEk;

    public c(List<io.requery.f> list) {
        this.dEk = list;
    }

    @Override // io.requery.f
    public <T> T e(Class<T> cls, Object obj) {
        Iterator<io.requery.f> it = this.dEk.iterator();
        while (it.hasNext()) {
            T t = (T) it.next().e(cls, obj);
            if (t != null) {
                return t;
            }
        }
        return null;
    }

    @Override // io.requery.f
    public <T> void a(Class<T> cls, Object obj, T t) {
        Iterator<io.requery.f> it = this.dEk.iterator();
        while (it.hasNext()) {
            it.next().a(cls, obj, t);
        }
    }

    @Override // io.requery.f
    public boolean f(Class<?> cls, Object obj) {
        Iterator<io.requery.f> it = this.dEk.iterator();
        while (it.hasNext()) {
            if (it.next().f(cls, obj)) {
                return true;
            }
        }
        return false;
    }

    @Override // io.requery.f
    public void ag(Class<?> cls) {
        Iterator<io.requery.f> it = this.dEk.iterator();
        while (it.hasNext()) {
            it.next().ag(cls);
        }
    }

    @Override // io.requery.f
    public void g(Class<?> cls, Object obj) {
        Iterator<io.requery.f> it = this.dEk.iterator();
        while (it.hasNext()) {
            it.next().g(cls, obj);
        }
    }

    @Override // io.requery.f
    public void clear() {
        Iterator<io.requery.f> it = this.dEk.iterator();
        while (it.hasNext()) {
            it.next().clear();
        }
    }
}
