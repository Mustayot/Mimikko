package io.requery.sql;

import def.btr;
import def.btt;
import def.btu;
import io.requery.proxy.PropertyState;
import io.requery.query.element.QueryType;
import io.requery.sql.av;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Set;

/* compiled from: EntityReader.java */
/* loaded from: classes2.dex */
class u<E extends S, S> implements io.requery.proxy.z<E> {
    private final io.requery.f cache;
    private final io.requery.meta.r<E> dCW;
    private final boolean dFa;
    private final boolean dFb;
    private final s<S> dIA;
    private final io.requery.ae<S> dIB;
    private final io.requery.meta.n<E, ?> dIC;
    private final Set<io.requery.query.l<?>> dID;
    private final io.requery.meta.a<E, ?>[] dIE;
    private final ak mapping;

    u(io.requery.meta.r<E> rVar, s<S> sVar, io.requery.ae<S> aeVar) {
        this.dCW = (io.requery.meta.r) io.requery.util.i.cO(rVar);
        this.dIA = (s) io.requery.util.i.cO(sVar);
        this.dIB = (io.requery.ae) io.requery.util.i.cO(aeVar);
        this.cache = this.dIA.aJH();
        this.mapping = this.dIA.aJJ();
        this.dFb = rVar.aHc();
        this.dFa = rVar.xU();
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        LinkedHashSet linkedHashSet2 = new LinkedHashSet();
        for (io.requery.meta.a<E, ?> aVar : rVar.getAttributes()) {
            boolean z = aVar.aGP() || aVar.aGS();
            if (!aVar.aGT() && (z || !aVar.aGO())) {
                if (aVar.aGW()) {
                    linkedHashSet.add(o(aVar));
                } else {
                    linkedHashSet.add((io.requery.query.l) aVar);
                }
                linkedHashSet2.add(aVar);
            }
        }
        this.dID = Collections.unmodifiableSet(linkedHashSet);
        this.dIC = a.n(rVar.aHf());
        this.dIE = a.a(linkedHashSet2, new btt<io.requery.meta.a<E, ?>>() { // from class: io.requery.sql.u.1
            @Override // def.btt
            /* renamed from: p, reason: merged with bridge method [inline-methods] */
            public boolean test(io.requery.meta.a<E, ?> aVar2) {
                return true;
            }
        });
    }

    Set<io.requery.query.l<?>> aKk() {
        return this.dID;
    }

    io.requery.meta.a<E, ?>[] aKl() {
        return this.dIE;
    }

    ay<E> b(io.requery.meta.a[] aVarArr) {
        if (this.dCW.aHb()) {
            return new g(this, aVarArr);
        }
        return new v(this, aVarArr);
    }

    private io.requery.query.l o(io.requery.meta.a aVar) {
        String aKW = this.dIA.aJL().aKI().aKW();
        if (aVar.aGW() && aKW != null) {
            io.requery.query.l lVar = (io.requery.query.l) aVar;
            return new io.requery.query.b(lVar, aKW, lVar.getName());
        }
        return (io.requery.query.l) aVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.proxy.z
    public <V> void a(E e, io.requery.proxy.i<E> iVar, io.requery.meta.a<E, V> aVar) {
        a((u<E, S>) e, (io.requery.proxy.i<u<E, S>>) iVar, (io.requery.meta.a<u<E, S>, ?>[]) new io.requery.meta.a[]{aVar});
    }

    public E h(E e, io.requery.proxy.i<E> iVar) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (io.requery.meta.a<E, ?> aVar : this.dCW.getAttributes()) {
            if (this.dFb || iVar.l(aVar) == PropertyState.LOADED) {
                linkedHashSet.add(aVar);
            }
        }
        return a((u<E, S>) e, (io.requery.proxy.i<u<E, S>>) iVar, (Set<io.requery.meta.a<u<E, S>, ?>>) linkedHashSet);
    }

    public E i(E e, io.requery.proxy.i<E> iVar) {
        return a((u<E, S>) e, (io.requery.proxy.i<u<E, S>>) iVar, (Set<io.requery.meta.a<u<E, S>, ?>>) this.dCW.getAttributes());
    }

    @SafeVarargs
    public final E a(E e, io.requery.proxy.i<E> iVar, io.requery.meta.a<E, ?>... aVarArr) {
        Set<io.requery.meta.a<E, ?>> set;
        if (aVarArr == null || aVarArr.length == 0) {
            return e;
        }
        if (aVarArr.length == 1) {
            set = Collections.singleton(aVarArr[0]);
        } else {
            LinkedHashSet linkedHashSet = new LinkedHashSet(aVarArr.length);
            Collections.addAll(linkedHashSet, aVarArr);
            set = linkedHashSet;
        }
        return a((u<E, S>) e, (io.requery.proxy.i<u<E, S>>) iVar, (Set<io.requery.meta.a<u<E, S>, ?>>) set);
    }

    /* JADX WARN: Removed duplicated region for block: B:38:0x00e4  */
    /* JADX WARN: Removed duplicated region for block: B:48:? A[Catch: all -> 0x00f3, Throwable -> 0x00f5, SYNTHETIC, TRY_LEAVE, TryCatch #5 {, blocks: (B:8:0x0067, B:28:0x00d0, B:39:0x00ef, B:46:0x00eb, B:40:0x00f2), top: B:7:0x0067, outer: #2 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private E a(E e, io.requery.proxy.i<E> iVar, final Set<io.requery.meta.a<E, ?>> set) {
        Throwable th;
        io.requery.util.g gVar = new io.requery.util.g(set.iterator(), new btt<io.requery.meta.a<E, ?>>() { // from class: io.requery.sql.u.2
            @Override // def.btt
            /* renamed from: p, reason: merged with bridge method [inline-methods] */
            public boolean test(io.requery.meta.a<E, ?> aVar) {
                return set.contains(aVar) && (!aVar.aGO() || aVar.aGP());
            }
        });
        if (gVar.hasNext()) {
            int i = 1;
            String avVar = new av(this.dIA.aKg()).a(Keyword.SELECT).a((Iterator) gVar, (av.a) new av.a<io.requery.meta.a<E, ?>>() { // from class: io.requery.sql.u.3
                @Override // io.requery.sql.av.a
                /* renamed from: b, reason: merged with bridge method [inline-methods] */
                public void a(av avVar2, io.requery.meta.a<E, ?> aVar) {
                    String aKW = u.this.dIA.aJL().aKI().aKW();
                    if (aVar.aGW() && aKW != null) {
                        avVar2.cM(aKW).aKM().cM(Keyword.AS).aKM().cM(aVar.getName()).aKM();
                    } else {
                        avVar2.r(aVar);
                    }
                }
            }).a(Keyword.FROM).cL(this.dCW.getName()).a(Keyword.WHERE).m(this.dCW.aHe()).toString();
            try {
                Connection connection = this.dIA.getConnection();
                try {
                    PreparedStatement prepareStatement = connection.prepareStatement(avVar);
                    try {
                        for (io.requery.meta.a<E, ?> aVar : this.dCW.aHe()) {
                            Object m = iVar.m(aVar);
                            if (m == null) {
                                throw new al(iVar);
                            }
                            this.mapping.a((io.requery.query.l) aVar, prepareStatement, i, m);
                            i++;
                        }
                        this.dIA.aKi().b(prepareStatement, avVar, null);
                        ResultSet executeQuery = prepareStatement.executeQuery();
                        this.dIA.aKi().a(prepareStatement);
                        if (executeQuery.next()) {
                            io.requery.meta.a[] aVarArr = new io.requery.meta.a[set.size()];
                            set.toArray(aVarArr);
                            if (this.dCW.isImmutable()) {
                                e = a(executeQuery, aVarArr);
                            } else {
                                e = a((u<E, S>) e, executeQuery, aVarArr);
                            }
                        }
                        if (prepareStatement != null) {
                            prepareStatement.close();
                        }
                        if (connection != null) {
                            connection.close();
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        th = null;
                        if (prepareStatement != null) {
                        }
                    }
                } finally {
                }
            } catch (SQLException e2) {
                throw new io.requery.w(e2);
            }
        }
        for (io.requery.meta.a<E, ?> aVar2 : set) {
            if (aVar2.aGO()) {
                b(iVar, aVar2);
            }
        }
        return e;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private <V> void b(io.requery.proxy.i<E> iVar, io.requery.meta.a<E, V> aVar) {
        btu<? extends io.requery.query.aj<Q>> c = c(iVar, aVar);
        switch (aVar.aGt()) {
            case ONE_TO_ONE:
            case MANY_TO_ONE:
                iVar.set(aVar, aVar.aGr().cast(c == 0 ? null : ((io.requery.query.aj) c.get()).aHI()), PropertyState.LOADED);
                return;
            case ONE_TO_MANY:
            case MANY_TO_MANY:
                io.requery.proxy.o aGC = aVar.aGC();
                if (aGC instanceof io.requery.proxy.aa) {
                    iVar.set(aVar, ((io.requery.proxy.aa) aGC).a(iVar, aVar, c), PropertyState.LOADED);
                    return;
                }
                return;
            default:
                throw new IllegalStateException();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private <Q extends S> btu<? extends io.requery.query.aj<Q>> c(io.requery.proxy.i<E> iVar, io.requery.meta.a<E, ?> aVar) {
        io.requery.meta.n h;
        Class aGr;
        Object c;
        io.requery.meta.n nVar = null;
        switch (aVar.aGt()) {
            case ONE_TO_ONE:
            case MANY_TO_ONE:
            case ONE_TO_MANY:
                if (aVar.aGP()) {
                    h = a.h(aVar.aGL());
                    aGr = h.aGw().aGr();
                    Object cast = aGr.cast(iVar.a((io.requery.meta.a<E, V>) aVar, false));
                    if (cast == null) {
                        return null;
                    }
                    c = ((io.requery.proxy.i) this.dIA.aJK().ap(aGr).aHj().apply(cast)).c(h);
                } else {
                    h = a.h(aVar.aGF());
                    aGr = h.aGw().aGr();
                    c = iVar.c(a.h(h.aGL()));
                }
                return a(this.dIB.a(aGr, new io.requery.meta.n[0]).g(h.bS(c)), aVar.aGH());
            case MANY_TO_MANY:
                Class<?> aGA = aVar.aGA();
                io.requery.meta.r ap = this.dIA.aJK().ap(aVar.aGM());
                io.requery.meta.n nVar2 = null;
                for (io.requery.meta.a aVar2 : ap.getAttributes()) {
                    Class<?> aGM = aVar2.aGM();
                    if (aGM != null) {
                        if (nVar == null && this.dCW.aGr().isAssignableFrom(aGM)) {
                            nVar = a.n(aVar2);
                        } else if (aGA.isAssignableFrom(aGM)) {
                            nVar2 = a.n(aVar2);
                        }
                    }
                }
                io.requery.util.i.cO(nVar);
                io.requery.util.i.cO(nVar2);
                io.requery.meta.n h2 = a.h(nVar.aGL());
                io.requery.meta.n h3 = a.h(nVar2.aGL());
                Object c2 = iVar.c(h2);
                if (c2 == null) {
                    throw new IllegalStateException();
                }
                return a(this.dIB.a(aGA, new io.requery.meta.n[0]).as(ap.aGr()).f(h3.b(nVar2)).as(this.dCW.aGr()).f(nVar.b(h2)).g(h2.bS(c2)), aVar.aGH());
            default:
                throw new IllegalStateException();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private <Q extends S> btu<? extends io.requery.query.aj<Q>> a(io.requery.query.ay<? extends io.requery.query.aj<Q>> ayVar, btu<io.requery.meta.a> btuVar) {
        if (btuVar != null) {
            io.requery.meta.a aVar = btuVar.get();
            if (aVar.aGI() != null && (aVar instanceof io.requery.query.o)) {
                switch (aVar.aGI()) {
                    case ASC:
                        ayVar.B(((io.requery.query.o) aVar).aHS());
                        break;
                    case DESC:
                        ayVar.B(((io.requery.query.o) aVar).aHT());
                        break;
                }
            } else {
                ayVar.B((io.requery.query.l) aVar);
            }
        }
        return ayVar;
    }

    @SafeVarargs
    final Iterable<E> g(Iterable<E> iterable, io.requery.meta.a<E, ?>... aVarArr) {
        io.requery.meta.a<E, ?>[] aVarArr2;
        Throwable th = null;
        final ArrayList arrayList = this.dCW.isImmutable() ? new ArrayList() : null;
        if (this.dIC == null) {
            for (E e : iterable) {
                E a = a((u<E, S>) e, (io.requery.proxy.i<u<E, S>>) this.dCW.aHj().apply(e), (io.requery.meta.a<u<E, S>, ?>[]) aVarArr);
                if (arrayList != null) {
                    arrayList.add(a);
                }
            }
        } else {
            Set<? extends io.requery.query.l<?>> linkedHashSet = new LinkedHashSet<>();
            if (aVarArr == null || aVarArr.length == 0) {
                linkedHashSet = this.dID;
                aVarArr2 = this.dIE;
            } else {
                LinkedHashSet linkedHashSet2 = new LinkedHashSet();
                linkedHashSet.add(this.dIC);
                linkedHashSet2.add(this.dIC);
                for (io.requery.meta.a<E, ?> aVar : aVarArr) {
                    if (aVar.aGW()) {
                        linkedHashSet.add(o(aVar));
                    } else if (!aVar.aGO()) {
                        linkedHashSet.add(a.n(aVar));
                    }
                    linkedHashSet2.add(aVar);
                }
                aVarArr2 = (io.requery.meta.a[]) linkedHashSet2.toArray(new io.requery.meta.a[linkedHashSet.size()]);
            }
            HashMap hashMap = new HashMap();
            Iterator<E> it = iterable.iterator();
            while (it.hasNext()) {
                io.requery.proxy.i<E> apply = this.dCW.aHj().apply(it.next());
                Object aHz = apply.aHz();
                if (aHz == null) {
                    throw new al();
                }
                hashMap.put(aHz, apply);
            }
            io.requery.query.f g = a.n(this.dIC).g(hashMap.keySet());
            if (this.dCW.xU()) {
                Object obj = new btr<E>() { // from class: io.requery.sql.u.4
                    @Override // def.btr
                    public void accept(E e2) {
                        if (arrayList != null) {
                            arrayList.add(e2);
                        }
                    }
                };
                io.requery.query.aj ajVar = (io.requery.query.aj) new io.requery.query.element.k(QueryType.SELECT, this.dIA.aJK(), new be(this.dIA, b(aVarArr2))).h(linkedHashSet).g(g).get();
                try {
                    try {
                        ajVar.a((btr) obj);
                        if (ajVar != null) {
                            ajVar.close();
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        throw th;
                    }
                } catch (Throwable th3) {
                    if (ajVar == null) {
                        throw th3;
                    }
                    if (th == null) {
                        ajVar.close();
                        throw th3;
                    }
                    try {
                        ajVar.close();
                        throw th3;
                    } catch (Throwable th4) {
                        th.addSuppressed(th4);
                        throw th3;
                    }
                }
            } else {
                io.requery.query.aj<io.requery.query.au> ajVar2 = this.dIB.g(linkedHashSet).g(g).get();
                try {
                    io.requery.util.d<io.requery.query.au> it2 = ajVar2.iterator();
                    while (it2.hasNext()) {
                        io.requery.query.au next = it2.next();
                        io.requery.proxy.i iVar = (io.requery.proxy.i) hashMap.get(next.get(this.dIC));
                        synchronized (iVar.aHE()) {
                            for (io.requery.query.l<?> lVar : linkedHashSet) {
                                Object obj2 = next.get(lVar);
                                if (lVar instanceof io.requery.query.b) {
                                    lVar = ((io.requery.query.b) lVar).aHa();
                                }
                                iVar.set(a.n((io.requery.meta.a) lVar), obj2, PropertyState.LOADED);
                            }
                        }
                    }
                    if (ajVar2 != null) {
                        ajVar2.close();
                    }
                } catch (Throwable th5) {
                    if (ajVar2 == null) {
                        throw th5;
                    }
                    if (0 == 0) {
                        ajVar2.close();
                        throw th5;
                    }
                    try {
                        ajVar2.close();
                        throw th5;
                    } catch (Throwable th6) {
                        th.addSuppressed(th6);
                        throw th5;
                    }
                }
            }
            if (aVarArr != null) {
                for (io.requery.meta.a<E, ?> aVar2 : aVarArr) {
                    if (aVar2.aGO()) {
                        Iterator it3 = hashMap.values().iterator();
                        while (it3.hasNext()) {
                            b((io.requery.proxy.i) it3.next(), aVar2);
                        }
                    }
                }
            }
        }
        return arrayList == null ? iterable : arrayList;
    }

    private E aKm() {
        E e = this.dCW.aHi().get();
        this.dCW.aHj().apply(e).a(this);
        return e;
    }

    private Object a(ResultSet resultSet) throws SQLException {
        if (this.dIC != null) {
            return a(this.dIC, resultSet, resultSet.findColumn(this.dIC.getName()));
        }
        int size = this.dCW.aHe().size();
        if (size <= 1) {
            return null;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(size);
        for (io.requery.meta.a<E, ?> aVar : this.dCW.aHe()) {
            linkedHashMap.put(aVar, a(aVar, resultSet, resultSet.findColumn(aVar.getName())));
        }
        return new io.requery.proxy.f(linkedHashMap);
    }

    private Object a(io.requery.meta.a<E, ?> aVar, ResultSet resultSet, int i) throws SQLException {
        if (aVar.aGO()) {
            aVar = a.h(aVar.aGL());
        }
        return this.mapping.a((io.requery.query.l) aVar, resultSet, i);
    }

    /* JADX WARN: Multi-variable type inference failed */
    final E a(E e, ResultSet resultSet, io.requery.meta.a[] aVarArr) throws SQLException {
        E e2;
        boolean z = false;
        boolean z2 = e != null || this.dFb;
        if (e != null) {
            e2 = e;
        } else if (this.dFa) {
            synchronized (this.dCW) {
                Object a = a(resultSet);
                e2 = a != null ? this.cache.e(this.dCW.aGr(), a) : e;
                if (e2 == null) {
                    e2 = (E) aKm();
                    if (a != null) {
                        this.cache.a(this.dCW.aGr(), a, e2);
                    }
                }
            }
        } else {
            e2 = (E) aKm();
        }
        io.requery.proxy.i iVar = (io.requery.proxy.i) this.dCW.aHj().apply(e2);
        synchronized (iVar.aHE()) {
            iVar.a(this);
            int length = aVarArr.length;
            int i = 0;
            int i2 = 1;
            while (i < length) {
                io.requery.meta.a aVar = aVarArr[i];
                boolean aGO = aVar.aGO();
                if ((aVar.aGP() || aVar.aGS()) && aGO) {
                    Object a2 = this.mapping.a(a.h(aVar.aGL()), resultSet, i2);
                    if (a2 != null) {
                        Object a3 = iVar.a((io.requery.meta.a<E, Object>) aVar, z);
                        if (a3 == null) {
                            a3 = this.dIA.ay(aVar.aGr()).aKm();
                        }
                        this.dIA.d(a3, z).set(a.h(aVar.aGL()), a2, PropertyState.LOADED);
                        PropertyState propertyState = PropertyState.LOADED;
                        if (!this.dFb && (propertyState = iVar.l(aVar)) != PropertyState.LOADED) {
                            propertyState = PropertyState.FETCH;
                        }
                        iVar.setObject(aVar, a3, propertyState);
                    }
                } else if (aGO) {
                    i++;
                    z = false;
                } else if (z2 || iVar.l(aVar) != PropertyState.MODIFIED) {
                    if (aVar.aGG() != null) {
                        a(iVar, aVar, resultSet, i2);
                    } else {
                        iVar.setObject(aVar, this.mapping.a((io.requery.query.l) aVar, resultSet, i2), PropertyState.LOADED);
                    }
                }
                i2++;
                i++;
                z = false;
            }
        }
        this.dIA.aKc().g(e2, iVar);
        return (E) e2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    final <B> E a(ResultSet resultSet, io.requery.meta.a[] aVarArr) throws SQLException {
        io.requery.proxy.h hVar = new io.requery.proxy.h(this.dCW);
        int i = 1;
        for (io.requery.meta.a aVar : aVarArr) {
            if (aVar.aGG() != null) {
                a(hVar, aVar, resultSet, i);
            } else {
                hVar.setObject(aVar, this.mapping.a((io.requery.query.l) aVar, resultSet, i), PropertyState.LOADED);
            }
            i++;
        }
        return (E) hVar.aHy();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void a(io.requery.proxy.ac<E> acVar, io.requery.meta.a<E, ?> aVar, ResultSet resultSet, int i) throws SQLException {
        switch (aVar.aGG()) {
            case INT:
                acVar.setInt(aVar, this.mapping.f(resultSet, i), PropertyState.LOADED);
                break;
            case LONG:
                acVar.setLong(aVar, this.mapping.g(resultSet, i), PropertyState.LOADED);
                break;
            case SHORT:
                acVar.setShort(aVar, this.mapping.e(resultSet, i), PropertyState.LOADED);
                break;
            case BYTE:
                acVar.setByte(aVar, this.mapping.d(resultSet, i), PropertyState.LOADED);
                break;
            case BOOLEAN:
                acVar.setBoolean(aVar, this.mapping.c(resultSet, i), PropertyState.LOADED);
                break;
            case FLOAT:
                acVar.setFloat(aVar, this.mapping.h(resultSet, i), PropertyState.LOADED);
                break;
            case DOUBLE:
                acVar.setDouble(aVar, this.mapping.i(resultSet, i), PropertyState.LOADED);
                break;
        }
    }
}
