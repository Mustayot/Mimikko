package com.jakewharton.rxbinding2.internal;

import android.support.annotation.RestrictTo;
import io.reactivex.functions.Predicate;
import java.util.concurrent.Callable;

/* compiled from: Functions.java */
@RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
/* loaded from: classes.dex */
public final class a {
    private static final CallableC0030a bpg = new CallableC0030a(true);
    public static final Callable<Boolean> bph = bpg;
    public static final Predicate<Object> bpi = bpg;

    /* compiled from: Functions.java */
    /* renamed from: com.jakewharton.rxbinding2.internal.a$a, reason: collision with other inner class name */
    private static final class CallableC0030a implements Predicate<Object>, Callable<Boolean> {
        private final Boolean bpj;

        CallableC0030a(Boolean bool) {
            this.bpj = bool;
        }

        @Override // java.util.concurrent.Callable
        /* renamed from: Gu, reason: merged with bridge method [inline-methods] */
        public Boolean call() {
            return this.bpj;
        }

        @Override // io.reactivex.functions.Predicate
        public boolean test(Object obj) throws Exception {
            return this.bpj.booleanValue();
        }
    }

    private a() {
        throw new AssertionError("No instances.");
    }
}
