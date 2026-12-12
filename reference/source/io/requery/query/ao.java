package io.requery.query;

import def.btr;
import def.btu;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.Executor;

/* compiled from: ScalarDelegate.java */
/* loaded from: classes.dex */
public class ao<E> implements an<E> {
    private final an<E> dGk;

    public ao(an<E> anVar) {
        this.dGk = anVar;
    }

    @Override // io.requery.query.an
    public E value() {
        return this.dGk.value();
    }

    @Override // io.requery.query.an, java.util.concurrent.Callable
    public E call() throws Exception {
        return this.dGk.call();
    }

    @Override // io.requery.query.an
    public void b(btr<? super E> btrVar) {
        this.dGk.b(btrVar);
    }

    @Override // io.requery.query.an
    public CompletableFuture<E> toCompletableFuture() {
        return this.dGk.toCompletableFuture();
    }

    @Override // io.requery.query.an
    public CompletableFuture<E> a(Executor executor) {
        return this.dGk.a(executor);
    }

    @Override // io.requery.query.an
    public btu<E> aHL() {
        return this.dGk.aHL();
    }
}
