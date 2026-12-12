package io.requery.sql;

import def.bts;
import def.btu;
import io.requery.TransactionIsolation;
import java.util.Collections;
import java.util.Set;
import java.util.concurrent.Executor;

/* compiled from: ImmutableConfiguration.java */
/* loaded from: classes2.dex */
final class ag implements m {
    private final io.requery.f cache;
    private final p dHN;
    private final Set<bj> dHO;
    private final Set<w> dHQ;
    private final TransactionMode dHR;
    private final TransactionIsolation dHS;
    private final boolean dHT;
    private final int dHU;
    private final int dHV;
    private final boolean dHW;
    private final boolean dHX;
    private final bts<String, String> dHY;
    private final bts<String, String> dHZ;
    private final Executor dIa;
    private final Set<btu<io.requery.an>> dJu;
    private final ak mapping;
    private final io.requery.meta.f model;
    private final aq platform;

    ag(p pVar, aq aqVar, io.requery.meta.f fVar, io.requery.f fVar2, ak akVar, boolean z, int i, int i2, boolean z2, boolean z3, bts<String, String> btsVar, bts<String, String> btsVar2, Set<w> set, Set<bj> set2, TransactionMode transactionMode, TransactionIsolation transactionIsolation, Set<btu<io.requery.an>> set3, Executor executor) {
        this.dHN = pVar;
        this.platform = aqVar;
        this.model = fVar;
        this.cache = fVar2;
        this.mapping = akVar;
        this.dHT = z;
        this.dHU = i;
        this.dHV = i2;
        this.dHW = z2;
        this.dHX = z3;
        this.dHY = btsVar;
        this.dHZ = btsVar2;
        this.dHR = transactionMode;
        this.dHQ = Collections.unmodifiableSet(set);
        this.dHO = Collections.unmodifiableSet(set2);
        this.dHS = transactionIsolation;
        this.dJu = set3;
        this.dIa = executor;
    }

    @Override // io.requery.sql.m
    public int aJF() {
        return this.dHV;
    }

    @Override // io.requery.sql.m
    public io.requery.f aJH() {
        return this.cache;
    }

    @Override // io.requery.sql.m
    public p aJG() {
        return this.dHN;
    }

    @Override // io.requery.sql.m
    public Set<w> aJI() {
        return this.dHQ;
    }

    @Override // io.requery.sql.m
    public ak aJJ() {
        return this.mapping;
    }

    @Override // io.requery.sql.m
    public io.requery.meta.f aJK() {
        return this.model;
    }

    @Override // io.requery.sql.m
    public aq aJL() {
        return this.platform;
    }

    @Override // io.requery.sql.m
    public boolean aJM() {
        return this.dHW;
    }

    @Override // io.requery.sql.m
    public boolean aJN() {
        return this.dHX;
    }

    @Override // io.requery.sql.m
    public bts<String, String> aJP() {
        return this.dHZ;
    }

    @Override // io.requery.sql.m
    public bts<String, String> aJO() {
        return this.dHY;
    }

    @Override // io.requery.sql.m
    public int aJQ() {
        return this.dHU;
    }

    @Override // io.requery.sql.m
    public Set<bj> aJR() {
        return this.dHO;
    }

    @Override // io.requery.sql.m
    public TransactionIsolation aJT() {
        return this.dHS;
    }

    @Override // io.requery.sql.m
    public Set<btu<io.requery.an>> aJU() {
        return this.dJu;
    }

    @Override // io.requery.sql.m
    public TransactionMode aJS() {
        return this.dHR;
    }

    @Override // io.requery.sql.m
    public boolean aJV() {
        return this.dHT;
    }

    @Override // io.requery.sql.m
    public Executor aJW() {
        return this.dIa;
    }

    public boolean equals(Object obj) {
        return (obj instanceof m) && hashCode() == ((m) obj).hashCode();
    }

    public int hashCode() {
        return io.requery.util.i.hash(this.platform, this.dHN, this.model, this.mapping, Boolean.valueOf(this.dHX), Boolean.valueOf(this.dHW), this.dHS, this.dHR, Integer.valueOf(this.dHU), this.dJu, Boolean.valueOf(this.dHT));
    }

    public String toString() {
        return "platform: " + this.platform + "connectionProvider: " + this.dHN + "model: " + this.model + "quoteColumnNames: " + this.dHX + "quoteTableNames: " + this.dHW + "transactionMode" + this.dHR + "transactionIsolation" + this.dHS + "statementCacheSize: " + this.dHU + "useDefaultLogging: " + this.dHT;
    }
}
