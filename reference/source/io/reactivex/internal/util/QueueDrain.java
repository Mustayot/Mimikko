package io.reactivex.internal.util;

import def.ckg;

/* loaded from: classes2.dex */
public interface QueueDrain<T, U> {
    boolean accept(ckg<? super U> ckgVar, T t);

    boolean cancelled();

    boolean done();

    boolean enter();

    Throwable error();

    int leave(int i);

    long produced(long j);

    long requested();
}
