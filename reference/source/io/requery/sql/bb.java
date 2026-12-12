package io.requery.sql;

import def.bsd;
import def.btu;
import io.requery.TransactionIsolation;
import io.requery.sql.av;
import java.util.Set;
import java.util.concurrent.Executor;

/* compiled from: RuntimeConfiguration.java */
/* loaded from: classes2.dex */
public interface bb extends p {
    int aJF();

    io.requery.f aJH();

    ak aJJ();

    io.requery.meta.f aJK();

    aq aJL();

    TransactionMode aJS();

    TransactionIsolation aJT();

    Set<btu<io.requery.an>> aJU();

    Executor aJW();

    av.b aKg();

    bsd aKh();

    bj aKi();

    bn aKj();

    boolean supportsBatchUpdates();
}
