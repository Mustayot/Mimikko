package io.requery.sql;

import io.requery.TransactionIsolation;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Collection;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.transaction.HeuristicMixedException;
import javax.transaction.HeuristicRollbackException;
import javax.transaction.NotSupportedException;
import javax.transaction.RollbackException;
import javax.transaction.Synchronization;
import javax.transaction.SystemException;
import javax.transaction.TransactionSynchronizationRegistry;
import javax.transaction.UserTransaction;

/* compiled from: ManagedTransaction.java */
/* loaded from: classes2.dex */
class aj implements p, x, Synchronization {
    private boolean avV;
    private boolean completed;
    private final p dHN;
    private Connection dIb;
    private final bm dIc;
    private final io.requery.an dId;
    private Connection dIf;
    private boolean dIg;
    private boolean dJA;
    private TransactionSynchronizationRegistry dJy;
    private UserTransaction dJz;

    public void aKt() {
    }

    aj(io.requery.an anVar, p pVar, io.requery.f fVar) {
        this.dId = (io.requery.an) io.requery.util.i.cO(anVar);
        this.dHN = (p) io.requery.util.i.cO(pVar);
        this.dIc = new bm(fVar);
    }

    private TransactionSynchronizationRegistry aKr() {
        if (this.dJy == null) {
            try {
                this.dJy = (TransactionSynchronizationRegistry) InitialContext.doLookup("java:comp/TransactionSynchronizationRegistry");
            } catch (NamingException e) {
                throw new io.requery.al((Throwable) e);
            }
        }
        return this.dJy;
    }

    private UserTransaction aKs() {
        if (this.dJz == null) {
            try {
                this.dJz = (UserTransaction) InitialContext.doLookup("java:comp/UserTransaction");
            } catch (NamingException e) {
                throw new io.requery.al((Throwable) e);
            }
        }
        return this.dJz;
    }

    @Override // io.requery.sql.p
    public Connection getConnection() {
        return this.dIf;
    }

    @Override // io.requery.ak
    public io.requery.ak aFY() {
        if (active()) {
            throw new IllegalStateException("transaction already active");
        }
        this.dId.beforeBegin(null);
        if (aKr().getTransactionStatus() == 6) {
            try {
                aKs().begin();
                this.dJA = true;
            } catch (NotSupportedException | SystemException e) {
                throw new io.requery.al((Throwable) e);
            }
        }
        aKr().registerInterposedSynchronization(this);
        try {
            this.dIb = this.dHN.getConnection();
            this.dIf = new bq(this.dIb);
            this.avV = false;
            this.dIg = false;
            this.dIc.clear();
            this.dId.afterBegin(null);
            return this;
        } catch (SQLException e2) {
            throw new io.requery.al(e2);
        }
    }

    @Override // io.requery.ak
    public io.requery.ak a(TransactionIsolation transactionIsolation) {
        if (transactionIsolation != null) {
            throw new io.requery.al("isolation can't be specified in managed mode");
        }
        return aFY();
    }

    @Override // io.requery.ak, java.lang.AutoCloseable
    public void close() {
        if (this.dIb != null) {
            if (!this.avV && !this.dIg) {
                rollback();
            }
            try {
                this.dIb.close();
            } catch (SQLException unused) {
            } catch (Throwable th) {
                this.dIb = null;
                throw th;
            }
            this.dIb = null;
        }
    }

    @Override // io.requery.ak
    public void commit() {
        if (this.dJA) {
            try {
                this.dId.beforeCommit(this.dIc.types());
                aKs().commit();
                this.dId.afterCommit(this.dIc.types());
            } catch (RollbackException | SystemException | HeuristicMixedException | HeuristicRollbackException e) {
                throw new io.requery.al((Throwable) e);
            }
        }
        try {
            this.dIc.clear();
        } finally {
            close();
        }
    }

    @Override // io.requery.ak
    public void rollback() {
        if (this.dIg) {
            return;
        }
        try {
            if (!this.completed) {
                this.dId.beforeRollback(this.dIc.types());
                if (this.dJA) {
                    try {
                        aKs().rollback();
                    } catch (SystemException e) {
                        throw new io.requery.al((Throwable) e);
                    }
                } else if (active()) {
                    aKr().setRollbackOnly();
                }
                this.dId.afterRollback(this.dIc.types());
            }
        } finally {
            this.dIg = true;
            this.dIc.clearAndInvalidate();
        }
    }

    @Override // io.requery.ak
    public boolean active() {
        TransactionSynchronizationRegistry aKr = aKr();
        return aKr != null && aKr.getTransactionStatus() == 0;
    }

    public void qO(int i) {
        if (i == 1 || i == 4 || i == 9) {
            rollback();
            close();
        }
        this.completed = true;
    }

    @Override // io.requery.sql.x
    public void a(io.requery.proxy.i<?> iVar) {
        this.dIc.add(iVar);
    }

    @Override // io.requery.sql.x
    public void l(Collection<io.requery.meta.r<?>> collection) {
        this.dIc.types().addAll(collection);
    }
}
