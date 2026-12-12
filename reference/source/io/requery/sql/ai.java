package io.requery.sql;

import java.sql.Statement;
import java.util.logging.Level;
import java.util.logging.Logger;

/* compiled from: LoggingListener.java */
/* loaded from: classes2.dex */
class ai<T> implements bj, w<T> {
    private final Logger bjE;
    private final Level dJx;

    public ai() {
        this(Logger.getLogger("requery"), Level.INFO);
    }

    public ai(Logger logger, Level level) {
        this.bjE = logger;
        this.dJx = level;
    }

    @Override // io.requery.proxy.t
    public void bv(T t) {
        this.bjE.log(this.dJx, "postLoad {0}", t);
    }

    @Override // io.requery.proxy.s
    public void bw(T t) {
        this.bjE.log(this.dJx, "postInsert {0}", t);
    }

    @Override // io.requery.proxy.r
    public void bx(T t) {
        this.bjE.log(this.dJx, "postDelete {0}", t);
    }

    @Override // io.requery.proxy.u
    public void by(T t) {
        this.bjE.log(this.dJx, "postUpdate {0}", t);
    }

    @Override // io.requery.proxy.w
    public void bz(T t) {
        this.bjE.log(this.dJx, "preInsert {0}", t);
    }

    @Override // io.requery.proxy.v
    public void bA(T t) {
        this.bjE.log(this.dJx, "preDelete {0}", t);
    }

    @Override // io.requery.proxy.x
    public void bB(T t) {
        this.bjE.log(this.dJx, "preUpdate {0}", t);
    }

    @Override // io.requery.sql.bj
    public void a(Statement statement, String str, f fVar) {
        if (fVar != null && !fVar.isEmpty()) {
            this.bjE.log(this.dJx, "beforeExecuteUpdate {0} sql:\n{1} \n({2})", new Object[]{statement, str, fVar});
        } else {
            this.bjE.log(this.dJx, "beforeExecuteUpdate {0} sql:\n{1}", new Object[]{statement, str});
        }
    }

    @Override // io.requery.sql.bj
    public void a(Statement statement, int i) {
        this.bjE.log(this.dJx, "afterExecuteUpdate {0}", new Object[]{Integer.valueOf(i)});
    }

    @Override // io.requery.sql.bj
    public void a(Statement statement, String str) {
        this.bjE.log(this.dJx, "beforeExecuteUpdate {0} sql:\n{1})", new Object[]{statement, str});
    }

    @Override // io.requery.sql.bj
    public void a(Statement statement, int[] iArr) {
        this.bjE.log(this.dJx, "afterExecuteBatchUpdate");
    }

    @Override // io.requery.sql.bj
    public void b(Statement statement, String str, f fVar) {
        if (fVar != null && !fVar.isEmpty()) {
            this.bjE.log(this.dJx, "beforeExecuteQuery {0} sql:\n{1} \n({2})", new Object[]{statement, str, fVar});
        } else {
            this.bjE.log(this.dJx, "beforeExecuteQuery {0} sql:\n{1}", new Object[]{statement, str});
        }
    }

    @Override // io.requery.sql.bj
    public void a(Statement statement) {
        this.bjE.log(this.dJx, "afterExecuteQuery");
    }
}
