package io.requery.sql;

/* compiled from: EntityContext.java */
/* loaded from: classes2.dex */
public interface s<T> extends bb {
    j<T> aKc();

    <E extends T> u<E, T> ay(Class<? extends E> cls);

    <E extends T> EntityWriter<E, T> az(Class<? extends E> cls);

    <E> io.requery.proxy.i<E> d(E e, boolean z);
}
