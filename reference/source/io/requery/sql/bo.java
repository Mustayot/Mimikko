package io.requery.sql;

import def.btu;
import java.util.Set;

/* compiled from: TransactionScope.java */
/* loaded from: classes2.dex */
class bo implements AutoCloseable {
    private final boolean dDl;
    private final x dKh;

    bo(btu<? extends x> btuVar) {
        this(btuVar, null);
    }

    bo(btu<? extends x> btuVar, Set<io.requery.meta.r<?>> set) {
        this.dKh = btuVar.get();
        if (!this.dKh.active()) {
            this.dKh.aFY();
            this.dDl = true;
        } else {
            this.dDl = false;
        }
        if (set != null) {
            this.dKh.l(set);
        }
    }

    public void commit() {
        if (this.dDl) {
            this.dKh.commit();
        }
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        if (this.dDl) {
            this.dKh.close();
        }
    }
}
