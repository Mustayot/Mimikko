package io.requery.sql;

import io.requery.TransactionIsolation;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Collection;

/* compiled from: ThreadLocalTransaction.java */
/* loaded from: classes2.dex */
class bl implements p, x {
    private final bb dJE;
    private final ThreadLocal<x> dKe = new ThreadLocal<>();

    bl(bb bbVar) {
        this.dJE = bbVar;
    }

    @Override // io.requery.ak
    public io.requery.ak aFY() {
        return a(this.dJE.aJT());
    }

    @Override // io.requery.ak
    public io.requery.ak a(TransactionIsolation transactionIsolation) {
        x xVar = this.dKe.get();
        if (xVar == null) {
            io.requery.f aJH = this.dJE.aJH();
            TransactionMode aJS = this.dJE.aJS();
            l lVar = new l(this.dJE.aJU());
            if (aJS == TransactionMode.MANAGED) {
                xVar = new aj(lVar, this.dJE, aJH);
            } else {
                xVar = new q(lVar, this.dJE, aJH, aJS != TransactionMode.NONE);
            }
            this.dKe.set(xVar);
        }
        xVar.a(transactionIsolation);
        return this;
    }

    @Override // io.requery.ak
    public void commit() {
        x xVar = this.dKe.get();
        if (xVar == null) {
            throw new IllegalStateException();
        }
        xVar.commit();
    }

    @Override // io.requery.ak
    public void rollback() {
        x xVar = this.dKe.get();
        if (xVar == null) {
            throw new IllegalStateException();
        }
        xVar.rollback();
    }

    @Override // io.requery.ak
    public boolean active() {
        x xVar = this.dKe.get();
        return xVar != null && xVar.active();
    }

    @Override // io.requery.sql.x
    public void a(io.requery.proxy.i<?> iVar) {
        x xVar = this.dKe.get();
        if (xVar != null) {
            xVar.a(iVar);
        }
    }

    @Override // io.requery.sql.x
    public void l(Collection<io.requery.meta.r<?>> collection) {
        x xVar = this.dKe.get();
        if (xVar != null) {
            xVar.l(collection);
        }
    }

    @Override // io.requery.ak, java.lang.AutoCloseable
    public void close() {
        x xVar = this.dKe.get();
        if (xVar != null) {
            try {
                xVar.close();
            } finally {
                this.dKe.remove();
            }
        }
    }

    @Override // io.requery.sql.p
    public Connection getConnection() throws SQLException {
        x xVar = this.dKe.get();
        if (xVar instanceof p) {
            return ((p) xVar).getConnection();
        }
        return null;
    }
}
