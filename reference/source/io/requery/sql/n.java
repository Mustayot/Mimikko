package io.requery.sql;

import def.bts;
import def.btu;
import io.requery.TransactionIsolation;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.concurrent.Executor;
import javax.sql.CommonDataSource;
import javax.sql.ConnectionPoolDataSource;
import javax.sql.DataSource;

/* compiled from: ConfigurationBuilder.java */
/* loaded from: classes2.dex */
public class n {
    private io.requery.f cache;
    private final p dHN;
    private final Set<bj> dHO;
    private final Set<btu<io.requery.an>> dHP;
    private final Set<w> dHQ;
    private TransactionMode dHR;
    private TransactionIsolation dHS;
    private boolean dHT;
    private int dHU;
    private int dHV;
    private boolean dHW;
    private boolean dHX;
    private bts<String, String> dHY;
    private bts<String, String> dHZ;
    private Executor dIa;
    private ak mapping;
    private final io.requery.meta.f model;
    private aq platform;

    public n(p pVar, io.requery.meta.f fVar) {
        this.dHN = (p) io.requery.util.i.cO(pVar);
        this.model = (io.requery.meta.f) io.requery.util.i.cO(fVar);
        this.dHO = new LinkedHashSet();
        this.dHQ = new LinkedHashSet();
        this.dHP = new LinkedHashSet();
        gp(false);
        gq(false);
        a(new io.requery.cache.f());
        qL(0);
        qM(64);
        a(TransactionMode.AUTO);
        b((TransactionIsolation) null);
        f(null);
        g(null);
    }

    public n(CommonDataSource commonDataSource, io.requery.meta.f fVar) {
        this(a(commonDataSource), fVar);
    }

    private static p a(CommonDataSource commonDataSource) {
        if (commonDataSource instanceof ConnectionPoolDataSource) {
            return new ar((ConnectionPoolDataSource) commonDataSource);
        }
        if (commonDataSource instanceof DataSource) {
            return new r((DataSource) commonDataSource);
        }
        throw new IllegalArgumentException("unsupported dataSource " + commonDataSource);
    }

    public n a(ak akVar) {
        this.mapping = akVar;
        return this;
    }

    public n a(aq aqVar) {
        this.platform = aqVar;
        return this;
    }

    public n a(io.requery.f fVar) {
        this.cache = fVar;
        return this;
    }

    public n qL(int i) {
        if (i < 0) {
            throw new IllegalArgumentException();
        }
        this.dHU = i;
        return this;
    }

    public n qM(int i) {
        if (i < 0) {
            throw new IllegalArgumentException();
        }
        this.dHV = i;
        return this;
    }

    public n gp(boolean z) {
        this.dHW = z;
        return this;
    }

    public n f(bts<String, String> btsVar) {
        this.dHY = btsVar;
        return this;
    }

    public n g(bts<String, String> btsVar) {
        this.dHZ = btsVar;
        return this;
    }

    public n gq(boolean z) {
        this.dHX = z;
        return this;
    }

    public n b(Executor executor) {
        this.dIa = executor;
        return this;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public n c(bj bjVar) {
        this.dHO.add(io.requery.util.i.cO(bjVar));
        return this;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public n i(btu<io.requery.an> btuVar) {
        this.dHP.add(io.requery.util.i.cO(btuVar));
        return this;
    }

    public n aJX() {
        this.dHT = true;
        return this;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public n a(w wVar) {
        this.dHQ.add(io.requery.util.i.cO(wVar));
        return this;
    }

    public n b(TransactionIsolation transactionIsolation) {
        this.dHS = transactionIsolation;
        return this;
    }

    public n a(TransactionMode transactionMode) {
        this.dHR = transactionMode;
        return this;
    }

    public m aJY() {
        return new ag(this.dHN, this.platform, this.model, this.cache, this.mapping, this.dHT, this.dHU, this.dHV, this.dHW, this.dHX, this.dHY, this.dHZ, this.dHQ, this.dHO, this.dHR, this.dHS, this.dHP, this.dIa);
    }
}
