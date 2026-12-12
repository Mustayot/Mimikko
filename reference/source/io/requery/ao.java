package io.requery;

import java.util.concurrent.Callable;

/* compiled from: Transactionable.java */
/* loaded from: classes.dex */
public interface ao<R> {
    <V> R a(Callable<V> callable);

    <V> R a(Callable<V> callable, TransactionIsolation transactionIsolation);

    ak aFZ();
}
