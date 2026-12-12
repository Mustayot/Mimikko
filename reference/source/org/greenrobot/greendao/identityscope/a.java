package org.greenrobot.greendao.identityscope;

/* compiled from: IdentityScope.java */
/* loaded from: classes2.dex */
public interface a<K, T> {
    void aS(Iterable<K> iterable);

    void clear();

    T es(K k);

    T get(K k);

    void lock();

    void put(K k, T t);

    void q(K k, T t);

    boolean r(K k, T t);

    void remove(K k);

    void sX(int i);

    void unlock();
}
