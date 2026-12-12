package io.requery.sql;

import def.bqn;
import def.bsd;
import def.bsn;
import def.btu;
import io.requery.TransactionIsolation;
import io.requery.query.element.QueryType;
import io.requery.sql.av;
import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.SQLException;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicBoolean;
import javax.annotation.Nullable;
import javax.annotation.ParametersAreNonnullByDefault;
import javax.sql.DataSource;

/* compiled from: EntityDataStore.java */
@ParametersAreNonnullByDefault
/* loaded from: classes.dex */
public class t<T> implements io.requery.a<T> {
    private final m configuration;
    private final AtomicBoolean dFO;
    private final p dHN;
    private TransactionMode dHR;
    private final io.requery.meta.f dIk;
    private final io.requery.f dIl;
    private final io.requery.util.b<u<?, ?>> dIm;
    private final io.requery.util.b<EntityWriter<?, ?>> dIn;
    private final j<T> dIo;
    private final k dIp;
    private final br dIq;
    private final bd dIr;
    private final bn dIs;
    private at dIt;
    private av.b dIu;
    private bsd dIv;
    private boolean dIw;
    private boolean dIx;
    private final t<T>.a dIy;
    private ak mapping;
    private aq platform;

    @Override // io.requery.g
    public io.requery.a<T> aFJ() {
        return this;
    }

    @Override // io.requery.g
    public /* synthetic */ Object b(Iterable iterable, io.requery.meta.a[] aVarArr) {
        return a(iterable, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    public t(DataSource dataSource, io.requery.meta.f fVar) {
        this(dataSource, fVar, null);
    }

    public t(DataSource dataSource, io.requery.meta.f fVar, @Nullable ak akVar) {
        this(new n(dataSource, fVar).a(akVar).aJY());
    }

    public t(m mVar) {
        this.dFO = new AtomicBoolean();
        this.dIm = new io.requery.util.b<>();
        this.dIn = new io.requery.util.b<>();
        this.dIk = (io.requery.meta.f) io.requery.util.i.cO(mVar.aJK());
        this.dHN = (p) io.requery.util.i.cO(mVar.aJG());
        this.mapping = mVar.aJJ();
        this.platform = mVar.aJL();
        this.dHR = mVar.aJS();
        this.configuration = mVar;
        this.dIp = new k(mVar.aJR());
        this.dIo = new j<>();
        this.dIl = mVar.aJH() == null ? new io.requery.cache.a() : mVar.aJH();
        int aJQ = mVar.aJQ();
        if (aJQ > 0) {
            this.dIt = new at(aJQ);
        }
        if (this.platform != null && this.mapping == null) {
            this.mapping = new ae(this.platform);
        }
        this.dIy = new a();
        this.dIs = new bn(this.dIy);
        this.dIq = new br(this.dIy);
        this.dIr = new bd(this.dIy);
        LinkedHashSet<w> linkedHashSet = new LinkedHashSet();
        if (mVar.aJV()) {
            ai aiVar = new ai();
            linkedHashSet.add(aiVar);
            this.dIp.a(aiVar);
        }
        if (!mVar.aJI().isEmpty()) {
            Iterator<w> it = mVar.aJI().iterator();
            while (it.hasNext()) {
                linkedHashSet.add(it.next());
            }
        }
        if (linkedHashSet.isEmpty()) {
            return;
        }
        this.dIo.go(true);
        for (w wVar : linkedHashSet) {
            this.dIo.a((io.requery.proxy.t) wVar);
            this.dIo.a((io.requery.proxy.s) wVar);
            this.dIo.a((io.requery.proxy.r) wVar);
            this.dIo.a((io.requery.proxy.u) wVar);
            this.dIo.a((io.requery.proxy.w) wVar);
            this.dIo.a((io.requery.proxy.v) wVar);
            this.dIo.a((io.requery.proxy.x) wVar);
        }
    }

    @Override // io.requery.a, io.requery.g
    public <E extends T> Object bo(E e) {
        b((t<T>) e, (Class) null);
        return e;
    }

    @Override // io.requery.a, io.requery.g
    public <K, E extends T> Object b(E e, @Nullable Class<K> cls) {
        ac acVar;
        bo boVar = new bo(this.dIs);
        Throwable th = null;
        try {
            try {
                io.requery.proxy.i d = this.dIy.d(e, true);
                synchronized (d.aHE()) {
                    EntityWriter<E, T> az = this.dIy.az(d.aHD().aGr());
                    if (cls != null) {
                        acVar = new ac(d.aHD().isImmutable() ? null : d);
                    } else {
                        acVar = null;
                    }
                    az.a((EntityWriter<E, T>) e, (io.requery.proxy.i<EntityWriter<E, T>>) d, (ac<EntityWriter<E, T>>) acVar);
                    boVar.commit();
                    if (acVar != null && acVar.size() > 0) {
                        K cast = cls.cast(acVar.get(0));
                        boVar.close();
                        return cast;
                    }
                    boVar.close();
                    return null;
                }
            } finally {
            }
        } catch (Throwable th2) {
            if (th != null) {
                try {
                    boVar.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
            } else {
                boVar.close();
            }
            throw th2;
        }
    }

    @Override // io.requery.g
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public <E extends T> Iterable<E> t(Iterable<E> iterable) {
        b(iterable, (Class) null);
        return iterable;
    }

    @Override // io.requery.g
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public <K, E extends T> Iterable<K> b(Iterable<E> iterable, @Nullable Class<K> cls) {
        Iterator<E> it = iterable.iterator();
        Throwable th = null;
        if (!it.hasNext()) {
            return null;
        }
        bo boVar = new bo(this.dIs);
        try {
            try {
                boolean z = true;
                EntityWriter<E, T> az = this.dIy.az(this.dIy.d(it.next(), true).aHD().aGr());
                if (cls == null) {
                    z = false;
                }
                ac<E> a2 = az.a(iterable, z);
                boVar.commit();
                boVar.close();
                return a2;
            } finally {
            }
        } catch (Throwable th2) {
            if (th != null) {
                try {
                    boVar.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
            } else {
                boVar.close();
            }
            throw th2;
        }
    }

    @Override // io.requery.a, io.requery.g
    public <E extends T> Object bp(E e) {
        bo boVar = new bo(this.dIs);
        Throwable th = null;
        try {
            io.requery.proxy.i<E> d = this.dIy.d(e, true);
            synchronized (d.aHE()) {
                this.dIy.az(d.aHD().aGr()).k(e, d);
                boVar.commit();
            }
            boVar.close();
            return e;
        } catch (Throwable th2) {
            if (0 != 0) {
                try {
                    boVar.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
            } else {
                boVar.close();
            }
            throw th2;
        }
    }

    @Override // io.requery.a, io.requery.g
    public <E extends T> Object a(E e, io.requery.meta.a<?, ?>... aVarArr) {
        bo boVar = new bo(this.dIs);
        Throwable th = null;
        try {
            io.requery.proxy.i<E> d = this.dIy.d(e, true);
            synchronized (d.aHE()) {
                this.dIy.az(d.aHD().aGr()).b(e, d, aVarArr);
                boVar.commit();
            }
            boVar.close();
            return e;
        } catch (Throwable th2) {
            if (0 != 0) {
                try {
                    boVar.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
            } else {
                boVar.close();
            }
            throw th2;
        }
    }

    @Override // io.requery.g
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public <E extends T> Iterable<E> s(Iterable<E> iterable) {
        bo boVar = new bo(this.dIs);
        Throwable th = null;
        try {
            Iterator<E> it = iterable.iterator();
            while (it.hasNext()) {
                bp(it.next());
            }
            boVar.commit();
            boVar.close();
            return iterable;
        } catch (Throwable th2) {
            if (0 != 0) {
                try {
                    boVar.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
            } else {
                boVar.close();
            }
            throw th2;
        }
    }

    @Override // io.requery.a, io.requery.g
    public <E extends T> Object bq(E e) {
        bo boVar = new bo(this.dIs);
        Throwable th = null;
        try {
            io.requery.proxy.i<E> d = this.dIy.d(e, true);
            synchronized (d.aHE()) {
                this.dIy.az(d.aHD().aGr()).j(e, d);
                boVar.commit();
            }
            boVar.close();
            return e;
        } catch (Throwable th2) {
            if (0 != 0) {
                try {
                    boVar.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
            } else {
                boVar.close();
            }
            throw th2;
        }
    }

    @Override // io.requery.g
    /* renamed from: g, reason: merged with bridge method [inline-methods] */
    public <E extends T> Iterable<E> r(Iterable<E> iterable) {
        bo boVar = new bo(this.dIs);
        Throwable th = null;
        try {
            Iterator<E> it = iterable.iterator();
            while (it.hasNext()) {
                bq(it.next());
            }
            boVar.commit();
            boVar.close();
            return iterable;
        } catch (Throwable th2) {
            if (0 != 0) {
                try {
                    boVar.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
            } else {
                boVar.close();
            }
            throw th2;
        }
    }

    @Override // io.requery.a, io.requery.g
    public <E extends T> Object br(E e) {
        Object h;
        io.requery.proxy.i<E> d = this.dIy.d(e, false);
        synchronized (d.aHE()) {
            h = this.dIy.ay(d.aHD().aGr()).h(e, d);
        }
        return h;
    }

    @Override // io.requery.a, io.requery.g
    public <E extends T> Object b(E e, io.requery.meta.a<?, ?>... aVarArr) {
        Object a2;
        io.requery.proxy.i<E> d = this.dIy.d(e, false);
        synchronized (d.aHE()) {
            a2 = this.dIy.ay(d.aHD().aGr()).a((u<E, T>) e, (io.requery.proxy.i<u<E, T>>) d, (io.requery.meta.a<u<E, T>, ?>[]) aVarArr);
        }
        return a2;
    }

    @Override // io.requery.a
    public <E extends T> Iterable<E> a(Iterable<E> iterable, io.requery.meta.a<?, ?>... aVarArr) {
        Iterator<E> it = iterable.iterator();
        if (!it.hasNext()) {
            return iterable;
        }
        return this.dIy.ay(this.dIy.d(it.next(), false).aHD().aGr()).g(iterable, aVarArr);
    }

    @Override // io.requery.a, io.requery.g
    public <E extends T> Object bs(E e) {
        Object i;
        io.requery.proxy.i<E> d = this.dIy.d(e, false);
        synchronized (d.aHE()) {
            i = this.dIy.ay(d.aHD().aGr()).i(e, d);
        }
        return i;
    }

    @Override // io.requery.g
    /* renamed from: bt, reason: merged with bridge method [inline-methods] */
    public <E extends T> Void bu(E e) {
        bo boVar = new bo(this.dIs);
        Throwable th = null;
        try {
            io.requery.proxy.i<E> d = this.dIy.d(e, true);
            synchronized (d.aHE()) {
                this.dIy.az(d.aHD().aGr()).l(e, d);
                boVar.commit();
            }
            boVar.close();
            return null;
        } catch (Throwable th2) {
            if (0 != 0) {
                try {
                    boVar.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
            } else {
                boVar.close();
            }
            throw th2;
        }
    }

    @Override // io.requery.g
    /* renamed from: h, reason: merged with bridge method [inline-methods] */
    public <E extends T> Void q(Iterable<E> iterable) {
        if (iterable instanceof io.requery.query.aj) {
            iterable = ((io.requery.query.aj) iterable).ve();
        }
        Iterator<E> it = iterable.iterator();
        Throwable th = null;
        if (it.hasNext()) {
            bo boVar = new bo(this.dIs);
            try {
                try {
                    this.dIy.az(this.dIy.d(it.next(), true).aHD().aGr()).G(iterable);
                    boVar.commit();
                    boVar.close();
                } finally {
                }
            } catch (Throwable th2) {
                if (th != null) {
                    try {
                        boVar.close();
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                    }
                } else {
                    boVar.close();
                }
                throw th2;
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.a, io.requery.g
    /* renamed from: d */
    public <E extends T, K> Object i(Class<E> cls, K k) {
        Object e;
        io.requery.meta.r<T> ap = this.dIk.ap(cls);
        if (ap.xU() && this.dIl != null && (e = this.dIl.e(cls, k)) != null) {
            return e;
        }
        Set<io.requery.meta.a<T, ?>> aHe = ap.aHe();
        if (aHe.isEmpty()) {
            throw new al();
        }
        io.requery.query.aq<? extends io.requery.query.aj<E>> a2 = a((Class) cls, new io.requery.meta.n[0]);
        if (aHe.size() == 1) {
            a2.g((io.requery.query.f) io.requery.sql.a.n(aHe.iterator().next()).bS(k));
        } else if (k instanceof io.requery.proxy.f) {
            io.requery.proxy.f fVar = (io.requery.proxy.f) k;
            Iterator<io.requery.meta.a<T, ?>> it = aHe.iterator();
            while (it.hasNext()) {
                io.requery.meta.n n = io.requery.sql.a.n(it.next());
                a2.g((io.requery.query.f) n.bS(fVar.get(n)));
            }
        } else {
            throw new IllegalArgumentException("CompositeKey required");
        }
        return a2.get().aHI();
    }

    @Override // io.requery.ao
    public io.requery.ak aFZ() {
        aKe();
        return this.dIs.get();
    }

    @Override // io.requery.g, java.lang.AutoCloseable
    public void close() {
        if (this.dFO.compareAndSet(false, true)) {
            this.dIl.clear();
            if (this.dIt != null) {
                this.dIt.close();
            }
        }
    }

    @Override // io.requery.ae
    public io.requery.query.aq<? extends io.requery.query.aj<io.requery.query.au>> a(io.requery.query.l<?>... lVarArr) {
        return new io.requery.query.element.k(QueryType.SELECT, this.dIk, new be(this.dIy, new bp(this.dIy))).a(lVarArr);
    }

    @Override // io.requery.ae
    public io.requery.query.aq<? extends io.requery.query.aj<io.requery.query.au>> g(Set<? extends io.requery.query.l<?>> set) {
        return new io.requery.query.element.k(QueryType.SELECT, this.dIk, new be(this.dIy, new bp(this.dIy))).h(set);
    }

    @Override // io.requery.ae
    public io.requery.query.aw<? extends io.requery.query.an<Integer>> aFU() {
        aKe();
        return new io.requery.query.element.k(QueryType.UPDATE, this.dIk, this.dIq);
    }

    @Override // io.requery.ae
    public io.requery.query.h<? extends io.requery.query.an<Integer>> aFV() {
        aKe();
        return new io.requery.query.element.k(QueryType.DELETE, this.dIk, this.dIq);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.ae
    public <E extends T> io.requery.query.aq<? extends io.requery.query.aj<E>> a(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr) {
        ay<E> b;
        Set<io.requery.query.l<?>> set;
        aKe();
        u<E, T> ay = this.dIy.ay(cls);
        if (nVarArr.length == 0) {
            set = ay.aKk();
            b = ay.b(ay.aKl());
        } else {
            LinkedHashSet linkedHashSet = new LinkedHashSet(Arrays.asList(nVarArr));
            b = ay.b(nVarArr);
            set = linkedHashSet;
        }
        return new io.requery.query.element.k(QueryType.SELECT, this.dIk, new be(this.dIy, b)).h(set).b((Class<?>[]) new Class[]{cls});
    }

    @Override // io.requery.ae
    public <E extends T> io.requery.query.aq<? extends io.requery.query.aj<E>> a(Class<E> cls, Set<? extends io.requery.meta.n<E, ?>> set) {
        return a((Class) cls, (io.requery.meta.n<?, ?>[]) set.toArray(new io.requery.meta.n[set.size()]));
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.ae
    public <E extends T> io.requery.query.t<? extends io.requery.query.aj<io.requery.query.au>> ah(Class<E> cls) {
        aKe();
        return new io.requery.query.element.k(QueryType.INSERT, this.dIk, new ah(this.dIy, aA(cls))).b((Class<?>[]) new Class[]{cls});
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.ae
    public <E extends T> io.requery.query.s<? extends io.requery.query.aj<io.requery.query.au>> b(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr) {
        aKe();
        return new io.requery.query.element.k(QueryType.INSERT, this.dIk, new ah(this.dIy, aA(cls))).g(nVarArr);
    }

    Set<io.requery.query.l<?>> aA(Class<? extends T> cls) {
        io.requery.meta.r<T> ap = this.dIy.aJK().ap(cls);
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (io.requery.meta.a<T, ?> aVar : ap.aHe()) {
            if (aVar.aGQ()) {
                linkedHashSet.add((io.requery.query.l) aVar);
            }
        }
        return linkedHashSet;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.ae
    public <E extends T> io.requery.query.aw<? extends io.requery.query.an<Integer>> ai(Class<E> cls) {
        aKe();
        return new io.requery.query.element.k(QueryType.UPDATE, this.dIk, this.dIq).b((Class<?>[]) new Class[]{cls});
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.ae
    public <E extends T> io.requery.query.h<? extends io.requery.query.an<Integer>> aj(Class<E> cls) {
        aKe();
        return new io.requery.query.element.k(QueryType.DELETE, this.dIk, this.dIq).b((Class<?>[]) new Class[]{cls});
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.ae
    public <E extends T> io.requery.query.aq<? extends io.requery.query.an<Integer>> ak(Class<E> cls) {
        aKe();
        io.requery.util.i.cO(cls);
        return new io.requery.query.element.k(QueryType.SELECT, this.dIk, this.dIr).a(bqn.aw(cls)).b((Class<?>[]) new Class[]{cls});
    }

    @Override // io.requery.ae
    public io.requery.query.aq<? extends io.requery.query.an<Integer>> a(io.requery.meta.n<?, ?>... nVarArr) {
        aKe();
        return new io.requery.query.element.k(QueryType.SELECT, this.dIk, this.dIr).a(bqn.b(nVarArr));
    }

    @Override // io.requery.ae
    public io.requery.query.aj<io.requery.query.au> j(String str, Object... objArr) {
        aKe();
        return new ax(this.dIy, str, objArr).get();
    }

    @Override // io.requery.ae
    public <E extends T> io.requery.query.aj<E> d(Class<E> cls, String str, Object... objArr) {
        aKe();
        return new aw(this.dIy, cls, str, objArr).get();
    }

    @Override // io.requery.a, io.requery.ao
    public <V> Object a(Callable<V> callable, @Nullable TransactionIsolation transactionIsolation) {
        io.requery.util.i.cO(callable);
        aKe();
        x xVar = this.dIs.get();
        Throwable th = null;
        try {
            if (xVar == null) {
                throw new io.requery.al("no transaction");
            }
            try {
                xVar.a(transactionIsolation);
                V call = callable.call();
                xVar.commit();
                if (xVar != null) {
                    xVar.close();
                }
                return call;
            } catch (Exception e) {
                xVar.rollback();
                throw new io.requery.ah(e);
            }
        } catch (Throwable th2) {
            if (xVar != null) {
                if (0 != 0) {
                    try {
                        xVar.close();
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                    }
                } else {
                    xVar.close();
                }
            }
            throw th2;
        }
    }

    @Override // io.requery.a, io.requery.ao
    public <V> Object a(Callable<V> callable) {
        return a(callable, (TransactionIsolation) null);
    }

    protected synchronized void aKd() {
        if (!this.dIw) {
            try {
                Connection connection = this.dIy.getConnection();
                Throwable th = null;
                try {
                    DatabaseMetaData metaData = connection.getMetaData();
                    if (!metaData.supportsTransactions()) {
                        this.dHR = TransactionMode.NONE;
                    }
                    this.dIx = metaData.supportsBatchUpdates();
                    this.dIu = new av.b(metaData.getIdentifierQuoteString(), true, this.configuration.aJO(), this.configuration.aJP(), this.configuration.aJM(), this.configuration.aJN());
                    this.dIw = true;
                    if (connection != null) {
                        connection.close();
                    }
                } catch (Throwable th2) {
                    if (connection != null) {
                        if (th != null) {
                            try {
                                connection.close();
                            } catch (Throwable th3) {
                                th.addSuppressed(th3);
                            }
                        } else {
                            connection.close();
                        }
                    }
                    throw th2;
                }
            } catch (SQLException e) {
                throw new io.requery.w(e);
            }
        }
    }

    protected void aKe() {
        if (this.dFO.get()) {
            throw new io.requery.w("closed");
        }
    }

    protected s<T> aKf() {
        return this.dIy;
    }

    /* compiled from: EntityDataStore.java */
    /* loaded from: classes2.dex */
    private class a implements p, s<T> {
        private a() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // io.requery.sql.s
        public <E> io.requery.proxy.i<E> d(E e, boolean z) {
            x xVar;
            t.this.aKe();
            io.requery.meta.r ap = t.this.dIk.ap(e.getClass());
            io.requery.proxy.i<T> apply = ap.aHj().apply(e);
            if (z && ap.isReadOnly()) {
                throw new io.requery.ag();
            }
            if (z && (xVar = t.this.dIs.get()) != null && xVar.active()) {
                xVar.a((io.requery.proxy.i<?>) apply);
            }
            return apply;
        }

        @Override // io.requery.sql.p
        public synchronized Connection getConnection() throws SQLException {
            Connection connection;
            connection = null;
            x xVar = t.this.dIs.get();
            if (xVar != null && xVar.active() && (xVar instanceof p)) {
                connection = ((p) xVar).getConnection();
            }
            if (connection == null) {
                connection = t.this.dHN.getConnection();
                if (t.this.dIt != null) {
                    connection = new bg(t.this.dIt, connection);
                }
            }
            if (t.this.platform == null) {
                t.this.platform = new bsn(connection);
            }
            if (t.this.mapping == null) {
                t.this.mapping = new ae(t.this.platform);
            }
            return connection;
        }

        @Override // io.requery.sql.s
        public synchronized <E extends T> u<E, T> ay(Class<? extends E> cls) {
            u<E, T> uVar;
            uVar = (u) t.this.dIm.get(cls);
            if (uVar == null) {
                t.this.aKd();
                uVar = new u<>(t.this.dIk.ap(cls), this, t.this);
                t.this.dIm.put(cls, uVar);
            }
            return uVar;
        }

        @Override // io.requery.sql.s
        public synchronized <E extends T> EntityWriter<E, T> az(Class<? extends E> cls) {
            EntityWriter<E, T> entityWriter;
            entityWriter = (EntityWriter) t.this.dIn.get(cls);
            if (entityWriter == null) {
                t.this.aKd();
                entityWriter = new EntityWriter<>(t.this.dIk.ap(cls), this, t.this);
                t.this.dIn.put(cls, entityWriter);
            }
            return entityWriter;
        }

        @Override // io.requery.sql.s
        public j<T> aKc() {
            return t.this.dIo;
        }

        @Override // io.requery.sql.bb
        public boolean supportsBatchUpdates() {
            t.this.aKd();
            return t.this.dIx && aJF() > 0;
        }

        @Override // io.requery.sql.bb
        public int aJF() {
            return t.this.configuration.aJF();
        }

        @Override // io.requery.sql.bb
        public av.b aKg() {
            t.this.aKd();
            return t.this.dIu;
        }

        @Override // io.requery.sql.bb
        public ak aJJ() {
            return t.this.mapping;
        }

        @Override // io.requery.sql.bb
        public io.requery.meta.f aJK() {
            return t.this.dIk;
        }

        @Override // io.requery.sql.bb
        public io.requery.f aJH() {
            return t.this.dIl;
        }

        @Override // io.requery.sql.bb
        public aq aJL() {
            t.this.aKd();
            return t.this.platform;
        }

        @Override // io.requery.sql.bb
        public bsd aKh() {
            if (t.this.dIv == null) {
                t.this.dIv = new bsd(aJL());
            }
            return t.this.dIv;
        }

        @Override // io.requery.sql.bb
        public bj aKi() {
            return t.this.dIp;
        }

        @Override // io.requery.sql.bb
        public Set<btu<io.requery.an>> aJU() {
            return t.this.configuration.aJU();
        }

        @Override // io.requery.sql.bb
        public bn aKj() {
            return t.this.dIs;
        }

        @Override // io.requery.sql.bb
        public TransactionMode aJS() {
            t.this.aKd();
            return t.this.dHR;
        }

        @Override // io.requery.sql.bb
        public TransactionIsolation aJT() {
            return t.this.configuration.aJT();
        }

        @Override // io.requery.sql.bb
        public Executor aJW() {
            return t.this.configuration.aJW();
        }
    }
}
