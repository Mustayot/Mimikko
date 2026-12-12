package io.requery.sql;

import def.btu;
import io.requery.TransactionIsolation;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* compiled from: CompositeTransactionListener.java */
/* loaded from: classes2.dex */
class l extends HashSet<io.requery.an> implements io.requery.an {
    l(Set<btu<io.requery.an>> set) {
        Iterator<btu<io.requery.an>> it = set.iterator();
        while (it.hasNext()) {
            io.requery.an anVar = it.next().get();
            if (anVar != null) {
                add(anVar);
            }
        }
    }

    @Override // io.requery.an
    public void beforeBegin(TransactionIsolation transactionIsolation) {
        Iterator<io.requery.an> it = iterator();
        while (it.hasNext()) {
            it.next().beforeBegin(transactionIsolation);
        }
    }

    @Override // io.requery.an
    public void afterBegin(TransactionIsolation transactionIsolation) {
        Iterator<io.requery.an> it = iterator();
        while (it.hasNext()) {
            it.next().afterBegin(transactionIsolation);
        }
    }

    @Override // io.requery.an
    public void beforeCommit(Set<io.requery.meta.r<?>> set) {
        Iterator<io.requery.an> it = iterator();
        while (it.hasNext()) {
            it.next().beforeCommit(set);
        }
    }

    @Override // io.requery.an
    public void afterCommit(Set<io.requery.meta.r<?>> set) {
        Iterator<io.requery.an> it = iterator();
        while (it.hasNext()) {
            it.next().afterCommit(set);
        }
    }

    @Override // io.requery.an
    public void beforeRollback(Set<io.requery.meta.r<?>> set) {
        Iterator<io.requery.an> it = iterator();
        while (it.hasNext()) {
            it.next().beforeRollback(set);
        }
    }

    @Override // io.requery.an
    public void afterRollback(Set<io.requery.meta.r<?>> set) {
        Iterator<io.requery.an> it = iterator();
        while (it.hasNext()) {
            it.next().afterRollback(set);
        }
    }
}
