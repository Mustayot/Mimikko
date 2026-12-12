package io.requery;

import java.util.concurrent.Callable;
import javax.annotation.CheckReturnValue;

/* compiled from: BlockingEntityStore.java */
/* loaded from: classes.dex */
public interface a<T> extends ao<Object>, g<T, Object> {
    <K, E extends T> Iterable<K> a(Iterable<E> iterable, Class<K> cls);

    <E extends T> Iterable<E> a(Iterable<E> iterable, io.requery.meta.a<?, ?>... aVarArr);

    @Override // io.requery.g
    <E extends T> Object a(E e, io.requery.meta.a<?, ?>... aVarArr);

    @Override // io.requery.ao
    <V> Object a(Callable<V> callable);

    @Override // io.requery.ao
    <V> Object a(Callable<V> callable, TransactionIsolation transactionIsolation);

    @Override // io.requery.g
    <K, E extends T> Object b(E e, Class<K> cls);

    @Override // io.requery.g
    <E extends T> Object b(E e, io.requery.meta.a<?, ?>... aVarArr);

    @Override // io.requery.g
    <E extends T> Object bo(E e);

    @Override // io.requery.g
    <E extends T> Object bp(E e);

    @Override // io.requery.g
    <E extends T> Object bq(E e);

    @Override // io.requery.g
    <E extends T> Object br(E e);

    @Override // io.requery.g
    <E extends T> Object bs(E e);

    <E extends T> Void bt(E e);

    @Override // io.requery.g
    @CheckReturnValue
    <E extends T, K> Object d(Class<E> cls, K k);

    <E extends T> Iterable<E> e(Iterable<E> iterable);

    <E extends T> Iterable<E> f(Iterable<E> iterable);

    <E extends T> Iterable<E> g(Iterable<E> iterable);

    <E extends T> Void h(Iterable<E> iterable);
}
