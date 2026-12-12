package io.requery.sql;

import java.sql.Statement;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* compiled from: CompositeStatementListener.java */
/* loaded from: classes2.dex */
class k implements bj {
    private final Set<bj> la = new HashSet();

    k(Set<bj> set) {
        if (set != null) {
            this.la.addAll(set);
        }
    }

    public void a(bj bjVar) {
        this.la.add(bjVar);
    }

    public void b(bj bjVar) {
        this.la.remove(bjVar);
    }

    @Override // io.requery.sql.bj
    public void a(Statement statement, String str, f fVar) {
        Iterator<bj> it = this.la.iterator();
        while (it.hasNext()) {
            it.next().a(statement, str, fVar);
        }
    }

    @Override // io.requery.sql.bj
    public void a(Statement statement, int i) {
        Iterator<bj> it = this.la.iterator();
        while (it.hasNext()) {
            it.next().a(statement, i);
        }
    }

    @Override // io.requery.sql.bj
    public void a(Statement statement, String str) {
        Iterator<bj> it = this.la.iterator();
        while (it.hasNext()) {
            it.next().a(statement, str);
        }
    }

    @Override // io.requery.sql.bj
    public void a(Statement statement, int[] iArr) {
        Iterator<bj> it = this.la.iterator();
        while (it.hasNext()) {
            it.next().a(statement, iArr);
        }
    }

    @Override // io.requery.sql.bj
    public void b(Statement statement, String str, f fVar) {
        Iterator<bj> it = this.la.iterator();
        while (it.hasNext()) {
            it.next().b(statement, str, fVar);
        }
    }

    @Override // io.requery.sql.bj
    public void a(Statement statement) {
        Iterator<bj> it = this.la.iterator();
        while (it.hasNext()) {
            it.next().a(statement);
        }
    }
}
