package io.requery;

import javax.annotation.CheckReturnValue;

/* compiled from: EntityStore.java */
/* loaded from: classes.dex */
public interface g<T, R> extends ae<T>, AutoCloseable {
    <E extends T> R a(E e, io.requery.meta.a<?, ?>... aVarArr);

    @CheckReturnValue
    a<T> aFJ();

    <K, E extends T> R b(Iterable<E> iterable, Class<K> cls);

    <E extends T> R b(Iterable<E> iterable, io.requery.meta.a<?, ?>... aVarArr);

    <K, E extends T> R b(E e, Class<K> cls);

    <E extends T> R b(E e, io.requery.meta.a<?, ?>... aVarArr);

    <E extends T> R bo(E e);

    <E extends T> R bp(E e);

    <E extends T> R bq(E e);

    <E extends T> R br(E e);

    <E extends T> R bs(E e);

    <E extends T> R bu(E e);

    void close();

    @CheckReturnValue
    <E extends T, K> R d(Class<E> cls, K k);

    <E extends T> R i(Iterable<E> iterable);

    <E extends T> R j(Iterable<E> iterable);

    <E extends T> R k(Iterable<E> iterable);

    <E extends T> R l(Iterable<E> iterable);
}
