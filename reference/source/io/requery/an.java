package io.requery;

import java.util.Set;

/* compiled from: TransactionListener.java */
/* loaded from: classes2.dex */
public interface an {
    void afterBegin(TransactionIsolation transactionIsolation);

    void afterCommit(Set<io.requery.meta.r<?>> set);

    void afterRollback(Set<io.requery.meta.r<?>> set);

    void beforeBegin(TransactionIsolation transactionIsolation);

    void beforeCommit(Set<io.requery.meta.r<?>> set);

    void beforeRollback(Set<io.requery.meta.r<?>> set);
}
