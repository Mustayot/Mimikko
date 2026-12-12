package io.requery.sql;

import def.bts;
import def.btt;
import io.requery.CascadeAction;
import io.requery.ReferentialAction;
import io.requery.proxy.PropertyState;
import io.requery.query.element.QueryType;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* loaded from: classes2.dex */
class EntityWriter<E extends S, S> implements ao<E> {
    private final io.requery.f cache;
    private final io.requery.meta.r<E> dCW;
    private final bts<E, io.requery.proxy.i<E>> dCX;
    private final boolean dFa;
    private final boolean dFb;
    private final io.requery.meta.a<E, ?> dFo;
    private final s<S> dIA;
    private final io.requery.ae<S> dIB;
    private final boolean dIM;
    private final boolean dIN;
    private final int dIO;
    private final io.requery.meta.a<E, ?> dIP;
    private final io.requery.meta.a<E, ?>[] dIQ;
    private final io.requery.meta.a<E, ?>[] dIR;
    private final io.requery.meta.a<E, ?>[] dIS;
    private final String[] dIT;
    private final boolean dIU;
    private final Class<E> entityClass;
    private final ak mapping;
    private final io.requery.meta.f model;

    private enum Cascade {
        AUTO,
        INSERT,
        UPDATE,
        UPSERT
    }

    EntityWriter(io.requery.meta.r<E> rVar, s<S> sVar, io.requery.ae<S> aeVar) {
        this.dCW = (io.requery.meta.r) io.requery.util.i.cO(rVar);
        this.dIA = (s) io.requery.util.i.cO(sVar);
        this.dIB = (io.requery.ae) io.requery.util.i.cO(aeVar);
        this.cache = this.dIA.aJH();
        this.model = this.dIA.aJK();
        this.mapping = this.dIA.aJJ();
        Iterator<io.requery.meta.a<E, ?>> it = rVar.getAttributes().iterator();
        int i = 0;
        io.requery.meta.a<E, ?> aVar = null;
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            io.requery.meta.a<E, ?> next = it.next();
            if (next.aGS() && next.aGQ()) {
                z = true;
            }
            aVar = next.aGW() ? next : aVar;
            z2 = next.aGP() ? true : z2;
            if (next.aGx() != null) {
                z3 = true;
            }
        }
        this.dIM = z;
        this.dIN = z2;
        this.dIP = aVar;
        this.dIU = z3;
        this.dFo = rVar.aHf();
        this.dIO = rVar.aHe().size();
        Set<io.requery.meta.a<E, ?>> aHe = rVar.aHe();
        ArrayList arrayList = new ArrayList();
        for (io.requery.meta.a<E, ?> aVar2 : aHe) {
            if (aVar2.aGQ()) {
                arrayList.add(aVar2.getName());
            }
        }
        this.dIT = (String[]) arrayList.toArray(new String[arrayList.size()]);
        this.entityClass = rVar.aGr();
        this.dCX = rVar.aHj();
        this.dFa = !rVar.aHe().isEmpty() && rVar.xU();
        this.dFb = rVar.aHc();
        this.dIQ = a.a(rVar.getAttributes(), new btt<io.requery.meta.a<E, ?>>() { // from class: io.requery.sql.EntityWriter.1
            @Override // def.btt
            /* renamed from: p, reason: merged with bridge method [inline-methods] */
            public boolean test(io.requery.meta.a<E, ?> aVar3) {
                return ((aVar3.aGQ() && aVar3.aGS()) || (aVar3.aGW() && EntityWriter.this.aKo()) || (aVar3.aGO() && !aVar3.aGP() && !aVar3.aGS()) || aVar3.isReadOnly()) ? false : true;
            }
        });
        this.dIS = a.a(rVar.getAttributes(), new btt<io.requery.meta.a<E, ?>>() { // from class: io.requery.sql.EntityWriter.4
            @Override // def.btt
            /* renamed from: p, reason: merged with bridge method [inline-methods] */
            public boolean test(io.requery.meta.a<E, ?> aVar3) {
                return aVar3.aGO();
            }
        });
        if (this.dIO == 0) {
            this.dIR = a.qJ(rVar.getAttributes().size());
            rVar.getAttributes().toArray(this.dIR);
            return;
        }
        int i2 = aVar == null ? 0 : 1;
        this.dIR = a.qJ(this.dIO + i2);
        Iterator<io.requery.meta.a<E, ?>> it2 = aHe.iterator();
        while (it2.hasNext()) {
            this.dIR[i] = it2.next();
            i++;
        }
        if (i2 != 0) {
            this.dIR[i] = aVar;
        }
    }

    private void a(int i, E e, io.requery.proxy.i<E> iVar) {
        if (iVar != null && this.dIP != null && i == 0) {
            throw new an(e, iVar.c(this.dIP));
        }
        if (i != 1) {
            throw new ba(1L, i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean aKo() {
        return !this.dIA.aJL().aKI().aKV();
    }

    private boolean aKp() {
        if (this.dIU) {
            return false;
        }
        boolean supportsBatchUpdates = this.dIA.supportsBatchUpdates();
        return this.dIM ? supportsBatchUpdates && this.dIA.aJL().aKB() : supportsBatchUpdates;
    }

    private void u(Map<Class<? extends S>, List<S>> map) {
        for (Map.Entry<Class<? extends S>, List<S>> entry : map.entrySet()) {
            this.dIA.az(entry.getKey()).a((Iterable<E>) entry.getValue(), false);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private S d(io.requery.proxy.i<E> iVar, io.requery.meta.a<E, ?> aVar) {
        if (aVar.aGP() && aVar.aGO()) {
            return (S) iVar.c(aVar);
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    ac<E> a(Iterable<E> iterable, boolean z) {
        int i;
        char c;
        ad adVar;
        io.requery.meta.a<E, ?>[] aVarArr;
        int i2;
        List list;
        final boolean aKp = aKp();
        int aJF = this.dIA.aJF();
        Object ay = this.dIA.ay(this.entityClass);
        Iterator<E> it = iterable.iterator();
        final boolean isImmutable = this.dCW.isImmutable();
        ac<E> acVar = (z && this.dIM) ? new ac<>() : null;
        final Object[] objArr = new Object[Math.min(iterable instanceof Collection ? ((Collection) iterable).size() : -1, aJF)];
        while (it.hasNext()) {
            HashMap hashMap = new HashMap();
            int i3 = 0;
            while (it.hasNext() && i3 < aJF) {
                E next = it.next();
                io.requery.proxy.i<E> apply = this.dCX.apply(next);
                objArr[i3] = next;
                if (this.dIN) {
                    io.requery.meta.a<E, ?>[] aVarArr2 = this.dIS;
                    int length = aVarArr2.length;
                    int i4 = 0;
                    while (i4 < length) {
                        Object d = d(apply, aVarArr2[i4]);
                        if (d != null) {
                            aVarArr = aVarArr2;
                            i2 = aJF;
                            io.requery.proxy.i<E> d2 = this.dIA.d(d, false);
                            if (d2 != 0 && !d2.aHA()) {
                                Class aGr = d2.aHD().aGr();
                                List list2 = (List) hashMap.get(aGr);
                                if (list2 == null) {
                                    list = new ArrayList();
                                    hashMap.put(aGr, list);
                                } else {
                                    list = list2;
                                }
                                list.add(d);
                            }
                        } else {
                            aVarArr = aVarArr2;
                            i2 = aJF;
                        }
                        i4++;
                        aVarArr2 = aVarArr;
                        aJF = i2;
                    }
                }
                c(apply);
                this.dIA.aKc().c(next, apply);
                i3++;
                aJF = aJF;
            }
            int i5 = aJF;
            u(hashMap);
            if (this.dIM) {
                final int i6 = i3;
                i = i3;
                final ac<E> acVar2 = acVar;
                c = 0;
                adVar = new ad() { // from class: io.requery.sql.EntityWriter.5
                    @Override // io.requery.sql.ad
                    public void a(int i7, ResultSet resultSet) throws SQLException {
                        int i8 = aKp ? i6 : 1;
                        for (int i9 = i7; i9 < i7 + i8; i9++) {
                            if (resultSet.next()) {
                                io.requery.proxy.ac acVar3 = (io.requery.proxy.i) EntityWriter.this.dCX.apply(objArr[i9]);
                                if (acVar2 != null) {
                                    ac acVar4 = acVar2;
                                    if (isImmutable) {
                                        acVar3 = null;
                                    }
                                    acVar3 = acVar4.proxy(acVar3);
                                }
                                EntityWriter.this.a(acVar3, resultSet);
                            } else {
                                throw new IllegalStateException();
                            }
                        }
                    }

                    @Override // io.requery.sql.ad
                    public String[] aKq() {
                        return EntityWriter.this.dIT;
                    }
                };
            } else {
                i = i3;
                c = 0;
                adVar = null;
            }
            io.requery.query.element.k kVar = new io.requery.query.element.k(QueryType.INSERT, this.model, new e(this.dIA, objArr, i, this, adVar, aKp));
            Class[] clsArr = new Class[1];
            clsArr[c] = this.entityClass;
            kVar.b((Class<?>[]) clsArr);
            for (io.requery.meta.a<E, ?> aVar : this.dIQ) {
                kVar.a((io.requery.query.l<io.requery.query.l>) aVar, (io.requery.query.l) null);
            }
            int[] iArr = (int[]) kVar.get();
            for (int i7 = 0; i7 < iArr.length; i7++) {
                Object obj = objArr[i7];
                io.requery.proxy.i iVar = (io.requery.proxy.i) this.dCX.apply(obj);
                a(iArr[i7], (int) obj, (io.requery.proxy.i<int>) iVar);
                iVar.a(ay);
                a(Cascade.AUTO, (Cascade) obj, (io.requery.proxy.i<Cascade>) iVar, (btt<io.requery.meta.a<Cascade, ?>>) null);
                this.dIA.aKc().d(obj, iVar);
                if (this.dFa) {
                    this.cache.a(this.entityClass, iVar.aHz(), obj);
                }
            }
            aJF = i5;
        }
        return acVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(io.requery.proxy.ac<E> acVar, ResultSet resultSet) throws SQLException {
        if (this.dFo != null) {
            a(this.dFo, acVar, resultSet);
            return;
        }
        Iterator<io.requery.meta.a<E, ?>> it = this.dCW.aHe().iterator();
        while (it.hasNext()) {
            a(it.next(), acVar, resultSet);
        }
    }

    private void a(io.requery.meta.a<E, ?> aVar, io.requery.proxy.ac<E> acVar, ResultSet resultSet) throws SQLException {
        int i;
        try {
            i = resultSet.findColumn(aVar.getName());
        } catch (SQLException unused) {
            i = 1;
        }
        if (aVar.aGG() != null) {
            switch (aVar.aGG()) {
                case INT:
                    acVar.setInt(aVar, this.mapping.f(resultSet, i), PropertyState.LOADED);
                    return;
                case LONG:
                    acVar.setLong(aVar, this.mapping.g(resultSet, i), PropertyState.LOADED);
                    return;
                default:
                    return;
            }
        }
        Object a = this.mapping.a((io.requery.query.l<Object>) aVar, resultSet, i);
        if (a == null) {
            throw new al();
        }
        acVar.setObject(aVar, a, PropertyState.LOADED);
    }

    @Override // io.requery.sql.ao
    public int a(PreparedStatement preparedStatement, E e, btt<io.requery.meta.a<E, ?>> bttVar) throws SQLException {
        io.requery.proxy.i<E> apply = this.dCW.aHj().apply(e);
        int i = 0;
        for (io.requery.meta.a<E, ?> aVar : this.dIQ) {
            if (bttVar == null || bttVar.test(aVar)) {
                if (aVar.aGO()) {
                    this.mapping.a((io.requery.query.l) aVar, preparedStatement, i + 1, apply.m(aVar));
                } else if (aVar.aGG() != null) {
                    a(apply, aVar, preparedStatement, i + 1);
                } else {
                    this.mapping.a((io.requery.query.l) aVar, preparedStatement, i + 1, apply.a((io.requery.meta.a<E, V>) aVar, false));
                }
                apply.a(aVar, PropertyState.LOADED);
                i++;
            }
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public void a(io.requery.proxy.i<E> iVar, io.requery.meta.a<E, ?> aVar, PreparedStatement preparedStatement, int i) throws SQLException {
        switch (aVar.aGG()) {
            case INT:
                this.mapping.a(preparedStatement, i, iVar.d(aVar));
                break;
            case LONG:
                this.mapping.a(preparedStatement, i, iVar.e(aVar));
                break;
            case BYTE:
                this.mapping.a(preparedStatement, i, iVar.g(aVar));
                break;
            case SHORT:
                this.mapping.a(preparedStatement, i, iVar.f(aVar));
                break;
            case BOOLEAN:
                this.mapping.a(preparedStatement, i, iVar.j(aVar));
                break;
            case FLOAT:
                this.mapping.a(preparedStatement, i, iVar.h(aVar));
                break;
            case DOUBLE:
                this.mapping.a(preparedStatement, i, iVar.i(aVar));
                break;
        }
    }

    void a(E e, io.requery.proxy.i<E> iVar, ac<E> acVar) {
        a((EntityWriter<E, S>) e, (io.requery.proxy.i<EntityWriter<E, S>>) iVar, Cascade.AUTO, (ac<EntityWriter<E, S>>) acVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    void a(final E e, io.requery.proxy.i<E> iVar, Cascade cascade, final ac<E> acVar) {
        ad adVar;
        if (this.dIM) {
            if (acVar == null) {
                acVar = (ac<E>) iVar;
            }
            adVar = new ad() { // from class: io.requery.sql.EntityWriter.6
                @Override // io.requery.sql.ad
                public void a(int i, ResultSet resultSet) throws SQLException {
                    if (resultSet.next()) {
                        EntityWriter.this.a(acVar, resultSet);
                    }
                }

                @Override // io.requery.sql.ad
                public String[] aKq() {
                    return EntityWriter.this.dIT;
                }
            };
        } else {
            adVar = null;
        }
        final btt<io.requery.meta.a<E, ?>> b = b(iVar);
        io.requery.query.element.k kVar = new io.requery.query.element.k(QueryType.INSERT, this.model, new y(this.dIA, adVar) { // from class: io.requery.sql.EntityWriter.7
            /* JADX WARN: Multi-variable type inference failed */
            @Override // io.requery.sql.y
            public int a(PreparedStatement preparedStatement) throws SQLException {
                return EntityWriter.this.a(preparedStatement, (PreparedStatement) e, (btt<io.requery.meta.a<PreparedStatement, ?>>) b);
            }
        });
        kVar.b((Class<?>[]) new Class[]{this.entityClass});
        for (io.requery.meta.a<E, ?> aVar : this.dIS) {
            if (aVar.aGu().contains(CascadeAction.SAVE)) {
                a(Cascade.INSERT, iVar, aVar);
            }
        }
        c(iVar);
        for (io.requery.meta.a<E, ?> aVar2 : this.dIQ) {
            if (b == null || b.test(aVar2)) {
                kVar.a((io.requery.query.l<io.requery.query.l>) aVar2, (io.requery.query.l) null);
            }
        }
        this.dIA.aKc().c(e, iVar);
        a(((Integer) ((io.requery.query.an) kVar.get()).value()).intValue(), (int) e, (io.requery.proxy.i<int>) null);
        iVar.a(this.dIA.ay(this.entityClass));
        a(cascade, (Cascade) e, (io.requery.proxy.i<Cascade>) iVar, (btt<io.requery.meta.a<Cascade, ?>>) null);
        this.dIA.aKc().d(e, iVar);
        if (this.dFa) {
            this.cache.a(this.entityClass, iVar.aHz(), e);
        }
    }

    private btt<io.requery.meta.a<E, ?>> b(final io.requery.proxy.i<E> iVar) {
        if (this.dIU) {
            return (btt<io.requery.meta.a<E, ?>>) new btt<io.requery.meta.a<E, ?>>() { // from class: io.requery.sql.EntityWriter.8
                @Override // def.btt
                /* renamed from: p, reason: merged with bridge method [inline-methods] */
                public boolean test(io.requery.meta.a<E, ?> aVar) {
                    return aVar.aGx() == null || iVar.l(aVar) == PropertyState.MODIFIED;
                }
            };
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void j(E e, io.requery.proxy.i<E> iVar) {
        if (this.dIM) {
            if (d(iVar)) {
                a((EntityWriter<E, S>) e, (io.requery.proxy.i<EntityWriter<E, S>>) iVar, Cascade.UPSERT, (btt<io.requery.meta.a<EntityWriter<E, S>, ?>>) null, (btt<io.requery.meta.a<EntityWriter<E, S>, ?>>) null);
                return;
            } else {
                a((EntityWriter<E, S>) e, (io.requery.proxy.i<EntityWriter<E, S>>) iVar, Cascade.UPSERT, (ac<EntityWriter<E, S>>) null);
                return;
            }
        }
        if (this.dIA.aJL().aKD()) {
            this.dIA.aKc().a(e, iVar);
            for (io.requery.meta.a<E, ?> aVar : this.dIS) {
                a(Cascade.UPSERT, iVar, aVar);
            }
            c(iVar);
            List<io.requery.meta.a> asList = Arrays.asList(this.dIQ);
            br brVar = new br(this.dIA);
            io.requery.query.element.k<io.requery.query.an<Integer>> kVar = new io.requery.query.element.k<>(QueryType.UPSERT, this.model, brVar);
            for (io.requery.meta.a aVar2 : asList) {
                kVar.a((io.requery.query.l<io.requery.query.l<V>>) aVar2, (io.requery.query.l<V>) iVar.a((io.requery.meta.a<E, V>) aVar2, false));
            }
            int intValue = brVar.a(kVar).value().intValue();
            if (intValue <= 0) {
                throw new ba(1L, intValue);
            }
            iVar.a(this.dIA.ay(this.entityClass));
            a(Cascade.UPSERT, (Cascade) e, (io.requery.proxy.i<Cascade>) iVar, (btt<io.requery.meta.a<Cascade, ?>>) null);
            if (this.dFa) {
                this.cache.a(this.entityClass, iVar.aHz(), e);
            }
            this.dIA.aKc().b(e, iVar);
            return;
        }
        if (a((EntityWriter<E, S>) e, (io.requery.proxy.i<EntityWriter<E, S>>) iVar, Cascade.UPSERT, (btt<io.requery.meta.a<EntityWriter<E, S>, ?>>) null, (btt<io.requery.meta.a<EntityWriter<E, S>, ?>>) null) == 0) {
            a((EntityWriter<E, S>) e, (io.requery.proxy.i<EntityWriter<E, S>>) iVar, Cascade.UPSERT, (ac<EntityWriter<E, S>>) null);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void b(E e, io.requery.proxy.i<E> iVar, io.requery.meta.a<E, ?>[] aVarArr) {
        final List asList = Arrays.asList(aVarArr);
        a((EntityWriter<E, S>) e, (io.requery.proxy.i<EntityWriter<E, S>>) iVar, Cascade.AUTO, (btt<io.requery.meta.a<EntityWriter<E, S>, ?>>) new btt<io.requery.meta.a<E, ?>>() { // from class: io.requery.sql.EntityWriter.9
            @Override // def.btt
            /* renamed from: p, reason: merged with bridge method [inline-methods] */
            public boolean test(io.requery.meta.a<E, ?> aVar) {
                return asList.contains(aVar) && !aVar.aGO();
            }
        }, (btt<io.requery.meta.a<EntityWriter<E, S>, ?>>) new btt<io.requery.meta.a<E, ?>>() { // from class: io.requery.sql.EntityWriter.10
            @Override // def.btt
            /* renamed from: p, reason: merged with bridge method [inline-methods] */
            public boolean test(io.requery.meta.a<E, ?> aVar) {
                return asList.contains(aVar) && aVar.aGO();
            }
        });
    }

    public void k(E e, io.requery.proxy.i<E> iVar) {
        int a = a((EntityWriter<E, S>) e, (io.requery.proxy.i<EntityWriter<E, S>>) iVar, Cascade.AUTO, (btt<io.requery.meta.a<EntityWriter<E, S>, ?>>) null, (btt<io.requery.meta.a<EntityWriter<E, S>, ?>>) null);
        if (a != -1) {
            a(a, (int) e, (io.requery.proxy.i<int>) iVar);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v4, types: [io.requery.query.ax, io.requery.query.element.k] */
    /* JADX WARN: Type inference failed for: r18v0, types: [io.requery.sql.EntityWriter, io.requery.sql.EntityWriter<E extends S, S>] */
    /* JADX WARN: Type inference failed for: r20v0, types: [io.requery.proxy.i, io.requery.proxy.i<E extends S>] */
    private int a(final E e, final io.requery.proxy.i<E> iVar, Cascade cascade, btt<io.requery.meta.a<E, ?>> bttVar, btt<io.requery.meta.a<E, ?>> bttVar2) {
        btt bttVar3;
        boolean z;
        this.dIA.aKc().a(e, iVar);
        if (bttVar == null) {
            final ArrayList arrayList = new ArrayList();
            for (io.requery.meta.a<E, ?> aVar : this.dIQ) {
                if (this.dFb || iVar.l(aVar) == PropertyState.MODIFIED) {
                    arrayList.add(aVar);
                }
            }
            bttVar3 = new btt<io.requery.meta.a<E, ?>>() { // from class: io.requery.sql.EntityWriter.11
                @Override // def.btt
                /* renamed from: p, reason: merged with bridge method [inline-methods] */
                public boolean test(io.requery.meta.a<E, ?> aVar2) {
                    return arrayList.contains(aVar2) || (aVar2 == EntityWriter.this.dIP && !EntityWriter.this.aKo());
                }
            };
        } else {
            bttVar3 = bttVar;
        }
        boolean z2 = this.dIP != null;
        final Object a = z2 ? a(iVar, bttVar3) : null;
        final btt bttVar4 = bttVar3;
        Object obj = a;
        ?? kVar = new io.requery.query.element.k(QueryType.UPDATE, this.model, new y(this.dIA, null) { // from class: io.requery.sql.EntityWriter.2
            /* JADX WARN: Multi-variable type inference failed */
            @Override // io.requery.sql.y
            public int a(PreparedStatement preparedStatement) throws SQLException {
                Object a2;
                int a3 = EntityWriter.this.a(preparedStatement, (PreparedStatement) e, (btt<io.requery.meta.a<PreparedStatement, ?>>) bttVar4);
                int i = a3;
                for (io.requery.meta.a aVar2 : EntityWriter.this.dIR) {
                    if (aVar2 == EntityWriter.this.dIP) {
                        EntityWriter.this.mapping.a((io.requery.query.l) aVar2, preparedStatement, i + 1, a);
                    } else if (aVar2.aGG() != null) {
                        EntityWriter.this.a(iVar, aVar2, preparedStatement, i + 1);
                    } else {
                        if (aVar2.aGS() && aVar2.aGO()) {
                            a2 = iVar.m(aVar2);
                        } else {
                            a2 = iVar.a((io.requery.meta.a<E, Object>) aVar2, false);
                        }
                        EntityWriter.this.mapping.a((io.requery.query.l) aVar2, preparedStatement, i + 1, a2);
                    }
                    i++;
                }
                return i;
            }
        });
        kVar.b(this.entityClass);
        int i = 0;
        for (io.requery.meta.a<E, ?> aVar2 : this.dIQ) {
            if (bttVar3.test(aVar2)) {
                Object d = d(iVar, aVar2);
                if (d == null || this.dFb || aVar2.aGu().contains(CascadeAction.NONE)) {
                    z = false;
                } else {
                    iVar.a(aVar2, PropertyState.LOADED);
                    z = false;
                    a(cascade, d, null);
                }
                kVar.b((io.requery.query.l) aVar2, z);
                i++;
            }
        }
        int i2 = -1;
        if (i > 0) {
            if (this.dFo != null) {
                kVar.g(a.n(this.dFo).bS("?"));
            } else {
                for (io.requery.meta.a<E, ?> aVar3 : this.dIR) {
                    if (aVar3 != this.dIP) {
                        kVar.g(a.n(aVar3).bS("?"));
                    }
                }
            }
            if (z2) {
                a(kVar, obj);
            }
            i2 = ((Integer) ((io.requery.query.an) kVar.get()).value()).intValue();
            u ay = this.dIA.ay((Class<E>) this.entityClass);
            iVar.a(ay);
            if (z2 && aKo()) {
                ay.a((u) e, (io.requery.proxy.i<u>) iVar, (io.requery.meta.a<u, ?>[]) new io.requery.meta.a[]{this.dIP});
            }
            if (i2 > 0) {
                a(cascade, e, iVar, bttVar2);
            }
        } else {
            a(cascade, e, iVar, bttVar2);
        }
        this.dIA.aKc().b(e, iVar);
        return i2;
    }

    private void a(io.requery.query.ax<?> axVar, Object obj) {
        io.requery.meta.n n = a.n(this.dIP);
        bt aKI = this.dIA.aJL().aKI();
        String aKW = aKI.aKW();
        if (!aKI.aKV() && aKW != null) {
            axVar.g(((io.requery.query.m) n.mp(aKW)).bS(obj));
        } else {
            axVar.g((io.requery.query.f) n.bS(obj));
        }
    }

    private void a(Cascade cascade, E e, io.requery.proxy.i<E> iVar, btt<io.requery.meta.a<E, ?>> bttVar) {
        for (io.requery.meta.a<E, ?> aVar : this.dIS) {
            if ((bttVar != null && bttVar.test(aVar)) || this.dFb || iVar.l(aVar) == PropertyState.MODIFIED) {
                a(cascade, (Cascade) e, (io.requery.proxy.i<Cascade>) iVar, (io.requery.meta.a<Cascade, ?>) aVar);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void a(Cascade cascade, E e, io.requery.proxy.i<E> iVar, io.requery.meta.a<E, ?> aVar) {
        E e2;
        io.requery.proxy.c cVar;
        io.requery.meta.a aVar2 = aVar;
        boolean z = false;
        switch (aVar.aGt()) {
            case ONE_TO_ONE:
                e2 = e;
                Object a = iVar.a((io.requery.meta.a<E, Object>) aVar2, false);
                if (a != null) {
                    io.requery.meta.n h = a.h(aVar.aGF());
                    io.requery.proxy.ac d = this.dIA.d(a, true);
                    d.set(h, e2, PropertyState.MODIFIED);
                    a(cascade, (Cascade) a, (io.requery.proxy.i<Cascade>) d);
                    break;
                } else if (!this.dFb) {
                    throw new io.requery.w("1-1 relationship can only be removed from the owning side");
                }
                break;
            case ONE_TO_MANY:
                Object a2 = iVar.a((io.requery.meta.a<E, Object>) aVar2, false);
                if (a2 instanceof io.requery.util.j) {
                    io.requery.proxy.c cVar2 = (io.requery.proxy.c) ((io.requery.util.j) a2).aIm();
                    ArrayList arrayList = new ArrayList(cVar2.aHp());
                    ArrayList arrayList2 = new ArrayList(cVar2.aHq());
                    cVar2.clear();
                    Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        a(cascade, (Cascade) it.next(), aVar2, (Object) e);
                    }
                    e2 = e;
                    Iterator it2 = arrayList2.iterator();
                    while (it2.hasNext()) {
                        a(Cascade.UPDATE, (Cascade) it2.next(), aVar2, (Object) null);
                    }
                    break;
                } else {
                    e2 = e;
                    if (a2 instanceof Iterable) {
                        Iterator it3 = ((Iterable) a2).iterator();
                        while (it3.hasNext()) {
                            a(cascade, (Cascade) it3.next(), aVar2, (Object) e2);
                        }
                        break;
                    } else {
                        throw new IllegalStateException("unsupported relation type " + a2);
                    }
                }
            case MANY_TO_MANY:
                Class<?> aGM = aVar.aGM();
                if (aGM == null) {
                    throw new IllegalStateException("Invalid referenced class in " + aVar);
                }
                io.requery.meta.r ap = this.model.ap(aGM);
                io.requery.meta.n nVar = null;
                io.requery.meta.n nVar2 = null;
                for (io.requery.meta.a aVar3 : ap.getAttributes()) {
                    Class<?> aGM2 = aVar3.aGM();
                    if (aGM2 != null) {
                        if (nVar == null && this.entityClass.isAssignableFrom(aGM2)) {
                            nVar = a.n(aVar3);
                        } else if (aVar.aGA() != null && aVar.aGA().isAssignableFrom(aGM2)) {
                            nVar2 = a.n(aVar3);
                        }
                    }
                }
                io.requery.util.i.cO(nVar);
                io.requery.util.i.cO(nVar2);
                io.requery.meta.n h2 = a.h(nVar.aGL());
                io.requery.meta.n h3 = a.h(nVar2.aGL());
                Object a3 = iVar.a((io.requery.meta.a<E, Object>) aVar2, false);
                Iterable iterable = (Iterable) a3;
                boolean z2 = a3 instanceof io.requery.util.j;
                if (z2) {
                    cVar = (io.requery.proxy.c) ((io.requery.util.j) a3).aIm();
                    if (cVar != null) {
                        iterable = cVar.aHp();
                    }
                } else {
                    cVar = null;
                }
                Iterator it4 = iterable.iterator();
                while (it4.hasNext()) {
                    Object next = it4.next();
                    Object obj = ap.aHi().get();
                    Iterator it5 = it4;
                    io.requery.proxy.ac d2 = this.dIA.d(obj, z);
                    io.requery.proxy.n d3 = this.dIA.d(next, z);
                    if (aVar.aGu().contains(CascadeAction.SAVE)) {
                        a(cascade, (Cascade) next, (io.requery.proxy.i<Cascade>) d3);
                    }
                    Object a4 = iVar.a((io.requery.meta.a<E, Object>) h2, false);
                    Object a5 = d3.a(h3, false);
                    d2.set(nVar, a4, PropertyState.MODIFIED);
                    d2.set(nVar2, a5, PropertyState.MODIFIED);
                    a((z2 && cascade == Cascade.UPSERT) ? Cascade.UPSERT : Cascade.INSERT, (Cascade) obj, (io.requery.proxy.i<Cascade>) null);
                    it4 = it5;
                    z = false;
                }
                if (cVar != null) {
                    boolean z3 = false;
                    Object a6 = iVar.a((io.requery.meta.a<E, Object>) h2, false);
                    Iterator it6 = cVar.aHq().iterator();
                    while (it6.hasNext()) {
                        int intValue = ((Integer) ((io.requery.query.an) this.dIB.aj(ap.aGr()).g((io.requery.query.f) nVar.bS(a6)).a((io.requery.query.f) nVar2.bS(this.dIA.d(it6.next(), z3).c(h3))).get()).value()).intValue();
                        if (intValue != 1) {
                            throw new ba(1L, intValue);
                        }
                        z3 = false;
                    }
                    cVar.clear();
                }
                aVar2 = aVar;
                e2 = e;
                break;
                break;
            default:
                e2 = e;
                break;
        }
        this.dIA.ay(this.dCW.aGr()).a((u<E, S>) e2, (io.requery.proxy.i<u<E, S>>) iVar, (io.requery.meta.a<u<E, S>, ?>[]) new io.requery.meta.a[]{aVar2});
    }

    private void c(io.requery.proxy.i<E> iVar) {
        Object valueOf;
        if (this.dIP == null || aKo()) {
            return;
        }
        Object c = iVar.c(this.dIP);
        Class<?> aGr = this.dIP.aGr();
        if (aGr == Long.class || aGr == Long.TYPE) {
            if (c == null) {
                valueOf = 1L;
            } else {
                valueOf = Long.valueOf(((Long) c).longValue() + 1);
            }
        } else if (aGr == Integer.class || aGr == Integer.TYPE) {
            if (c == null) {
                valueOf = 1;
            } else {
                valueOf = Integer.valueOf(((Integer) c).intValue() + 1);
            }
        } else if (aGr == Timestamp.class) {
            valueOf = new Timestamp(System.currentTimeMillis());
        } else {
            throw new io.requery.w("Unsupported version type: " + this.dIP.aGr());
        }
        iVar.setObject(this.dIP, valueOf, PropertyState.MODIFIED);
    }

    private Object a(io.requery.proxy.i<E> iVar, btt<io.requery.meta.a<E, ?>> bttVar) {
        io.requery.meta.a<E, ?>[] aVarArr = this.dIQ;
        int length = aVarArr.length;
        boolean z = false;
        int i = 0;
        while (true) {
            if (i < length) {
                io.requery.meta.a<E, ?> aVar = aVarArr[i];
                if (aVar != this.dIP && bttVar.test(aVar)) {
                    z = true;
                    break;
                }
                i++;
            } else {
                break;
            }
        }
        Object a = iVar.a((io.requery.meta.a<E, Object>) this.dIP, true);
        if (z) {
            if (a == null) {
                throw new am(iVar);
            }
            c(iVar);
        }
        return a;
    }

    private void a(Cascade cascade, S s, io.requery.meta.a aVar, Object obj) {
        io.requery.proxy.i d = this.dIA.d(s, false);
        d.set(a.h(aVar.aGF()), obj, PropertyState.MODIFIED);
        if (aVar.aGu().contains(CascadeAction.SAVE)) {
            a(cascade, (Cascade) s, (io.requery.proxy.i<Cascade>) d);
        } else {
            a(Cascade.UPDATE, (Cascade) s, (io.requery.proxy.i<Cascade>) d);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void l(E e, io.requery.proxy.i<E> iVar) {
        this.dIA.aKc().e(e, iVar);
        iVar.aHB();
        if (this.dFa) {
            this.cache.g(this.entityClass, iVar.aHz());
        }
        for (io.requery.meta.a<E, ?> aVar : this.dIS) {
            if (aVar.aGu().contains(CascadeAction.DELETE) && (this.dFb || iVar.l(aVar) == PropertyState.FETCH)) {
                this.dIA.ay(this.dCW.aGr()).a((u<E, S>) e, (io.requery.proxy.i<u<E, S>>) iVar, (io.requery.meta.a<u<E, S>, ?>[]) new io.requery.meta.a[]{aVar});
            }
        }
        io.requery.query.h<? extends io.requery.query.an<Integer>> aj = this.dIB.aj(this.entityClass);
        for (io.requery.meta.q qVar : this.dIR) {
            if (qVar == this.dIP) {
                Object a = iVar.a((io.requery.meta.a<E, Object>) this.dIP, true);
                if (a == null) {
                    throw new am(iVar);
                }
                a(aj, a);
            } else {
                aj.g((io.requery.query.f) a.n(qVar).bS(iVar.c(qVar)));
            }
        }
        int intValue = aj.get().value().intValue();
        if (!m(e, iVar)) {
            a(intValue, (int) e, (io.requery.proxy.i<int>) iVar);
        }
        this.dIA.aKc().f(e, iVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private boolean m(E e, io.requery.proxy.i<E> iVar) {
        boolean z = false;
        for (io.requery.meta.q qVar : this.dIS) {
            boolean contains = qVar.aGu().contains(CascadeAction.DELETE);
            Object a = iVar.a((io.requery.meta.a<E, Object>) qVar, false);
            iVar.set(qVar, null, PropertyState.LOADED);
            if (a != null) {
                if (contains && qVar.aGP() && qVar.aGz() == ReferentialAction.CASCADE) {
                    z = true;
                }
                switch (qVar.aGt()) {
                    case ONE_TO_ONE:
                    case MANY_TO_ONE:
                        a((EntityWriter<E, S>) e, (E) a, contains);
                        break;
                    case ONE_TO_MANY:
                    case MANY_TO_MANY:
                        if (a instanceof Iterable) {
                            ArrayList arrayList = new ArrayList();
                            Iterator it = ((Iterable) a).iterator();
                            while (it.hasNext()) {
                                arrayList.add(it.next());
                            }
                            Iterator it2 = arrayList.iterator();
                            while (it2.hasNext()) {
                                a((EntityWriter<E, S>) e, (E) it2.next(), contains);
                            }
                            break;
                        } else {
                            break;
                        }
                }
            }
        }
        return z;
    }

    private void a(Cascade cascade, io.requery.proxy.i<E> iVar, io.requery.meta.a<E, ?> aVar) {
        S d = d(iVar, aVar);
        if (d == null || iVar.l(aVar) != PropertyState.MODIFIED || this.dIA.d(d, false).aHA()) {
            return;
        }
        iVar.a(aVar, PropertyState.LOADED);
        a(cascade, (Cascade) d, (io.requery.proxy.i<Cascade>) null);
    }

    private <U extends S> void a(Cascade cascade, U u, io.requery.proxy.i<U> iVar) {
        if (u != null) {
            if (iVar == null) {
                iVar = this.dIA.d(u, false);
            }
            io.requery.proxy.i<U> iVar2 = iVar;
            EntityWriter<E, S> az = this.dIA.az(iVar2.aHD().aGr());
            if (cascade == Cascade.AUTO) {
                cascade = iVar2.aHA() ? Cascade.UPDATE : Cascade.UPSERT;
            }
            Cascade cascade2 = cascade;
            switch (cascade2) {
                case INSERT:
                    az.a((EntityWriter<E, S>) u, (io.requery.proxy.i<EntityWriter<E, S>>) iVar2, cascade2, (ac<EntityWriter<E, S>>) null);
                    return;
                case UPDATE:
                    int a = az.a((EntityWriter<E, S>) u, (io.requery.proxy.i<EntityWriter<E, S>>) iVar2, cascade2, (btt<io.requery.meta.a<EntityWriter<E, S>, ?>>) null, (btt<io.requery.meta.a<EntityWriter<E, S>, ?>>) null);
                    if (a == 0) {
                        throw new ba(1L, a);
                    }
                    return;
                case UPSERT:
                    az.j(u, iVar2);
                    return;
                default:
                    return;
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private <U extends S> void a(E e, U u, boolean z) {
        io.requery.proxy.i<E> d = this.dIA.d(u, false);
        if (d != 0) {
            EntityWriter<E, S> az = this.dIA.az(d.aHD().aGr());
            if (z && d.aHA()) {
                az.l(u, d);
            } else {
                az.a((io.requery.proxy.i<E>) d, (io.requery.proxy.i<E>) e);
            }
        }
    }

    void G(Iterable<E> iterable) {
        if (this.dIO == 0) {
            for (E e : iterable) {
                l(e, this.dCW.aHj().apply(e));
            }
            return;
        }
        H(iterable);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void H(Iterable<E> iterable) {
        int aJF = this.dIA.aJF();
        Iterator<E> it = iterable.iterator();
        while (it.hasNext()) {
            LinkedList linkedList = new LinkedList();
            while (it.hasNext() && linkedList.size() < aJF) {
                E next = it.next();
                io.requery.proxy.i d = this.dIA.d(next, true);
                if (this.dIP != null || this.dIO > 1) {
                    l(next, d);
                } else {
                    this.dIA.aKc().e(next, d);
                    boolean m = m(next, d);
                    Object aHz = d.aHz();
                    if (this.dFa) {
                        this.cache.g(this.entityClass, aHz);
                    }
                    if (!m) {
                        linkedList.add(aHz);
                    }
                    d.aHB();
                    this.dIA.aKc().f(next, d);
                }
            }
            if (linkedList.size() > 0) {
                io.requery.query.h<? extends io.requery.query.an<Integer>> aj = this.dIB.aj(this.entityClass);
                Iterator<io.requery.meta.a<E, ?>> it2 = this.dCW.aHe().iterator();
                while (it2.hasNext()) {
                    aj.g((io.requery.query.f) a.n(it2.next()).g(linkedList));
                }
                int intValue = aj.get().value().intValue();
                if (intValue != linkedList.size()) {
                    throw new ba(linkedList.size(), intValue);
                }
            }
        }
    }

    private <U extends S> boolean d(io.requery.proxy.i<U> iVar) {
        io.requery.meta.r<U> aHD = iVar.aHD();
        if (this.dIO <= 0) {
            return false;
        }
        Iterator<io.requery.meta.a<U, ?>> it = aHD.aHe().iterator();
        while (it.hasNext()) {
            PropertyState l = iVar.l(it.next());
            if (l != PropertyState.MODIFIED && l != PropertyState.LOADED) {
                return false;
            }
        }
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void a(io.requery.proxy.i<E> iVar, S s) {
        for (io.requery.meta.q qVar : this.dIS) {
            Object a = iVar.a((io.requery.meta.a<E, Object>) qVar, false);
            switch (qVar.aGt()) {
                case ONE_TO_ONE:
                case MANY_TO_ONE:
                    if (a == s) {
                        iVar.set(qVar, null, PropertyState.LOADED);
                        break;
                    } else {
                        break;
                    }
                case ONE_TO_MANY:
                case MANY_TO_MANY:
                    if (a instanceof Collection) {
                        ((Collection) a).remove(s);
                        break;
                    } else if (a instanceof io.requery.query.ab) {
                        ((io.requery.query.ab) a).remove(s);
                        break;
                    } else {
                        break;
                    }
            }
        }
    }
}
