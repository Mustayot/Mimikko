package io.requery.query;

import def.btr;
import def.btu;
import java.util.concurrent.Callable;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.Executor;
import javax.annotation.CheckReturnValue;

/* compiled from: Scalar.java */
/* loaded from: classes.dex */
public interface an<E> extends Callable<E> {
    @CheckReturnValue
    CompletableFuture<E> a(Executor executor);

    @CheckReturnValue
    btu<E> aHL();

    void b(btr<? super E> btrVar);

    @Override // java.util.concurrent.Callable
    E call() throws Exception;

    @CheckReturnValue
    CompletableFuture<E> toCompletableFuture();

    E value();
}
