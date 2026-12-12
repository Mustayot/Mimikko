package io.requery.sql;

import io.requery.TransactionIsolation;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Collection;

/* compiled from: ConnectionTransaction.java */
/* loaded from: classes2.dex */
class q implements p, x {
    private boolean avV;
    private final p dHN;
    private Connection dIb;
    private final bm dIc;
    private final io.requery.an dId;
    private final boolean dIe;
    private Connection dIf;
    private boolean dIg;
    private int dIh = -1;

    q(io.requery.an anVar, p pVar, io.requery.f fVar, boolean z) {
        this.dId = (io.requery.an) io.requery.util.i.cO(anVar);
        this.dHN = (p) io.requery.util.i.cO(pVar);
        this.dIe = z;
        this.dIc = new bm(fVar);
    }

    @Override // io.requery.sql.p
    public Connection getConnection() {
        return this.dIf;
    }

    @Override // io.requery.ak
    public io.requery.ak aFY() {
        return a((TransactionIsolation) null);
    }

    @Override // io.requery.ak
    public io.requery.ak a(TransactionIsolation transactionIsolation) {
        int i;
        if (active()) {
            throw new IllegalStateException("transaction already active");
        }
        try {
            this.dId.beforeBegin(transactionIsolation);
            this.dIb = this.dHN.getConnection();
            this.dIf = new bq(this.dIb);
            if (this.dIe) {
                this.dIb.setAutoCommit(false);
                if (transactionIsolation != null) {
                    this.dIh = this.dIb.getTransactionIsolation();
                    switch (transactionIsolation) {
                        case NONE:
                            i = 0;
                            break;
                        case READ_UNCOMMITTED:
                            i = 1;
                            break;
                        case READ_COMMITTED:
                            i = 2;
                            break;
                        case REPEATABLE_READ:
                            i = 4;
                            break;
                        case SERIALIZABLE:
                            i = 8;
                            break;
                        default:
                            throw new UnsupportedOperationException();
                    }
                    this.dIb.setTransactionIsolation(i);
                }
            }
            this.avV = false;
            this.dIg = false;
            this.dIc.clear();
            this.dId.afterBegin(transactionIsolation);
            return this;
        } catch (SQLException e) {
            throw new io.requery.al(e);
        }
    }

    @Override // io.requery.ak, java.lang.AutoCloseable
    public void close() {
        if (this.dIb != null) {
            if (!this.avV && !this.dIg) {
                try {
                    rollback();
                } catch (Exception unused) {
                }
            }
            try {
                try {
                    this.dIb.close();
                } catch (SQLException e) {
                    throw new io.requery.al(e);
                }
            } finally {
                this.dIb = null;
            }
        }
    }

    @Override // io.requery.ak
    public void commit() {
        try {
            try {
                this.dId.beforeCommit(this.dIc.types());
                if (this.dIe) {
                    this.dIb.commit();
                    this.avV = true;
                }
                this.dId.afterCommit(this.dIc.types());
                this.dIc.clear();
            } catch (SQLException e) {
                throw new io.requery.al(e);
            }
        } finally {
            aKb();
            close();
        }
    }

    @Override // io.requery.ak
    public void rollback() {
        try {
            try {
                this.dId.beforeRollback(this.dIc.types());
                if (this.dIe) {
                    this.dIb.rollback();
                    this.dIg = true;
                    this.dIc.clearAndInvalidate();
                }
                this.dId.afterRollback(this.dIc.types());
                this.dIc.clear();
            } catch (SQLException e) {
                throw new io.requery.al(e);
            }
        } finally {
            aKb();
        }
    }

    @Override // io.requery.ak
    public boolean active() {
        try {
            if (this.dIb != null) {
                return !this.dIb.getAutoCommit();
            }
            return false;
        } catch (SQLException unused) {
            return false;
        }
    }

    @Override // io.requery.sql.x
    public void a(io.requery.proxy.i<?> iVar) {
        this.dIc.add(iVar);
    }

    @Override // io.requery.sql.x
    public void l(Collection<io.requery.meta.r<?>> collection) {
        this.dIc.types().addAll(collection);
    }

    private void aKb() {
        if (this.dIe) {
            try {
                this.dIb.setAutoCommit(true);
                if (this.dIh != -1) {
                    this.dIb.setTransactionIsolation(this.dIh);
                }
            } catch (SQLException unused) {
            }
        }
    }
}
