package io.requery.query.element;

import def.bqo;
import def.bts;
import def.btu;
import io.requery.meta.r;
import io.requery.query.ExpressionType;
import io.requery.query.ag;
import io.requery.query.al;
import io.requery.query.ap;
import io.requery.query.aq;
import io.requery.query.ar;
import io.requery.query.as;
import io.requery.query.aw;
import io.requery.query.ay;
import io.requery.query.s;
import io.requery.query.t;
import io.requery.query.w;
import io.requery.query.x;
import io.requery.query.y;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;

/* compiled from: QueryElement.java */
/* loaded from: classes2.dex */
public class k<E> implements io.requery.query.a<al<E>>, ag<E>, ap<E>, aq<E>, ar<E>, as<E>, aw<E>, d, h, j, m<E>, n, o, q, io.requery.query.h<E>, io.requery.query.j<E>, io.requery.query.l<k>, s<E>, t<E>, x<E> {
    private l<E> dGA;
    private String dGB;
    private boolean dGC;
    private Set<p<E>> dGD;
    private Set<g<E>> dGE;
    private Set<io.requery.query.l<?>> dGF;
    private Set<e<E>> dGG;
    private Set<io.requery.query.l<?>> dGH;
    private Map<io.requery.query.l<?>, Object> dGI;
    private Set<io.requery.query.l<?>> dGJ;
    private Set<? extends io.requery.query.l<?>> dGK;
    private k<E> dGL;
    private b<?> dGM;
    private k<E> dGN;
    private k<?> dGO;
    private SetOperator dGP;
    private Integer dGQ;
    private Integer dGR;
    private InsertType dGS;
    private final QueryType dGz;
    private final io.requery.meta.f model;
    private Set<r<?>> types;

    @Override // io.requery.query.l
    public io.requery.query.l<k> aHa() {
        return null;
    }

    @Override // io.requery.query.element.m
    public k<E> aIz() {
        return this;
    }

    @Override // io.requery.query.l
    public String getName() {
        return "";
    }

    @Override // io.requery.query.n
    public /* synthetic */ x a(btu[] btuVarArr) {
        return b((btu<?>[]) btuVarArr);
    }

    @Override // io.requery.query.n
    public /* synthetic */ x a(Class[] clsArr) {
        return b((Class<?>[]) clsArr);
    }

    @Override // io.requery.query.p
    public /* synthetic */ Object b(io.requery.query.l[] lVarArr) {
        return e((io.requery.query.l<?>[]) lVarArr);
    }

    @Override // io.requery.query.ap
    public /* synthetic */ aq g(Set set) {
        return h((Set<? extends io.requery.query.l<?>>) set);
    }

    public k(QueryType queryType, io.requery.meta.f fVar, l<E> lVar) {
        this.dGz = (QueryType) io.requery.util.i.cO(queryType);
        this.model = fVar;
        this.dGA = lVar;
        this.dGD = new LinkedHashSet();
    }

    private k(k<E> kVar) {
        this(kVar.dGz, kVar.model, kVar.dGA);
        this.dGL = kVar;
    }

    public QueryType aIL() {
        return this.dGz;
    }

    public InsertType aIM() {
        return this.dGS;
    }

    public k<?> aIN() {
        return this.dGO;
    }

    @Override // io.requery.query.element.n
    public Set<? extends io.requery.query.l<?>> aIO() {
        return this.dGK;
    }

    @Override // io.requery.query.element.n
    public boolean aIP() {
        return this.dGC;
    }

    public Map<io.requery.query.l<?>, Object> aIQ() {
        return this.dGI == null ? Collections.emptyMap() : this.dGI;
    }

    @Override // io.requery.query.element.q
    public Set<p<?>> aIR() {
        return this.dGD;
    }

    @Override // io.requery.query.element.q
    public b<?> aIS() {
        return this.dGM;
    }

    public Set<g<E>> aIT() {
        return this.dGE;
    }

    @Override // io.requery.query.element.o
    public SetOperator aIU() {
        return this.dGP;
    }

    @Override // io.requery.query.element.j
    public Set<io.requery.query.l<?>> aIK() {
        return this.dGH;
    }

    @Override // io.requery.query.element.d
    public Set<io.requery.query.l<?>> aIx() {
        return this.dGF;
    }

    @Override // io.requery.query.element.d
    public Set<e<?>> aIy() {
        return this.dGG;
    }

    @Override // io.requery.query.element.o
    public k<E> aIV() {
        return this.dGN;
    }

    @Override // io.requery.query.element.h
    public Integer aII() {
        return this.dGQ;
    }

    @Override // io.requery.query.element.h
    public Integer aIJ() {
        return this.dGR;
    }

    public Set<r<?>> aIW() {
        return this.types;
    }

    public Set<io.requery.query.l<?>> aIX() {
        Set<? extends io.requery.query.l<?>> aIO;
        if (this.dGJ == null) {
            this.types = new LinkedHashSet();
            switch (this.dGz) {
                case SELECT:
                    aIO = aIO();
                    break;
                case INSERT:
                case UPDATE:
                case UPSERT:
                    aIO = this.dGI.keySet();
                    break;
                default:
                    aIO = Collections.emptySet();
                    break;
            }
            Iterator<? extends io.requery.query.l<?>> it = aIO.iterator();
            while (it.hasNext()) {
                io.requery.query.l<?> next = it.next();
                if (next instanceof io.requery.query.b) {
                    next = ((io.requery.query.b) next).aHa();
                }
                if (next instanceof io.requery.meta.a) {
                    this.types.add(((io.requery.meta.a) next).aGw());
                } else if (next instanceof bqo) {
                    for (Object obj : ((bqo) next).aIf()) {
                        r<?> rVar = null;
                        if (obj instanceof io.requery.meta.a) {
                            rVar = ((io.requery.meta.a) obj).aGw();
                            this.types.add(rVar);
                        } else if (obj instanceof Class) {
                            rVar = this.model.ap((Class) obj);
                        }
                        if (rVar != null) {
                            this.types.add(rVar);
                        }
                    }
                }
            }
            if (this.dGJ == null) {
                this.dGJ = new LinkedHashSet();
            }
            if (!this.types.isEmpty()) {
                this.dGJ.addAll(this.types);
            }
        }
        return this.dGJ;
    }

    @Override // io.requery.query.l
    public Class<k> aGr() {
        return k.class;
    }

    @Override // io.requery.query.l
    public ExpressionType aGY() {
        return ExpressionType.QUERY;
    }

    @Override // io.requery.query.a
    /* renamed from: mz, reason: merged with bridge method [inline-methods] */
    public al<E> mp(String str) {
        this.dGB = str;
        return this;
    }

    @Override // io.requery.query.a
    public String aHH() {
        return this.dGB;
    }

    @Override // io.requery.query.ap
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public k<E> a(io.requery.query.l<?>... lVarArr) {
        this.dGK = lVarArr == null ? null : new LinkedHashSet(Arrays.asList(lVarArr));
        return this;
    }

    public k<E> h(Set<? extends io.requery.query.l<?>> set) {
        this.dGK = set;
        return this;
    }

    @Override // io.requery.query.i
    /* renamed from: aIY, reason: merged with bridge method [inline-methods] */
    public io.requery.query.j<E> aHR() {
        this.dGC = true;
        return this;
    }

    public k<E> b(Class<?>... clsArr) {
        this.types = new LinkedHashSet();
        for (Class<?> cls : clsArr) {
            this.types.add(this.model.ap(cls));
        }
        if (this.dGJ == null) {
            this.dGJ = new LinkedHashSet();
        }
        this.dGJ.addAll(this.types);
        return this;
    }

    public k<E> b(btu<?>... btuVarArr) {
        if (this.dGJ == null) {
            this.dGJ = new LinkedHashSet();
        }
        for (btu<?> btuVar : btuVarArr) {
            if (btuVar instanceof io.requery.query.l) {
                this.dGJ.add((io.requery.query.l) btuVar);
            } else {
                throw new UnsupportedOperationException();
            }
        }
        return this;
    }

    @Override // io.requery.query.al, def.btu
    public E get() {
        return this.dGA.a(this.dGL == null ? this : this.dGL);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <F extends E> k<F> c(bts<E, F> btsVar) {
        this.dGA = new c(btsVar, this.dGA);
        return this;
    }

    public as<E> e(io.requery.query.l<?>... lVarArr) {
        if (this.dGF == null) {
            this.dGF = new LinkedHashSet();
        }
        Collections.addAll(this.dGF, lVarArr);
        return this;
    }

    @Override // io.requery.query.p
    /* renamed from: D, reason: merged with bridge method [inline-methods] */
    public <V> as<E> z(io.requery.query.l<V> lVar) {
        if (this.dGF == null) {
            this.dGF = new LinkedHashSet();
        }
        this.dGF.add(lVar);
        return this;
    }

    private void a(g<E> gVar) {
        if (this.dGE == null) {
            this.dGE = new LinkedHashSet();
        }
        this.dGE.add(gVar);
    }

    private <J> w<E> a(Class<J> cls, JoinType joinType) {
        g<E> gVar = new g<>(this, this.model.ap(cls).getName(), joinType);
        a(gVar);
        return gVar;
    }

    private <J> w<E> a(al<J> alVar, JoinType joinType) {
        g<E> gVar = new g<>(this, alVar, joinType);
        a(gVar);
        return gVar;
    }

    @Override // io.requery.query.u
    public <J> w<E> as(Class<J> cls) {
        return a(cls, JoinType.INNER);
    }

    @Override // io.requery.query.u
    public <J> w<E> at(Class<J> cls) {
        return a(cls, JoinType.LEFT);
    }

    @Override // io.requery.query.u
    public <J> w<E> au(Class<J> cls) {
        return a(cls, JoinType.RIGHT);
    }

    @Override // io.requery.query.u
    public <J> w<E> h(al<J> alVar) {
        return a(alVar, JoinType.INNER);
    }

    @Override // io.requery.query.u
    public <J> w<E> i(al<J> alVar) {
        return a(alVar, JoinType.LEFT);
    }

    @Override // io.requery.query.u
    public <J> w<E> j(al<J> alVar) {
        return a(alVar, JoinType.RIGHT);
    }

    @Override // io.requery.query.ah
    /* renamed from: C, reason: merged with bridge method [inline-methods] */
    public <V> y<E> B(io.requery.query.l<V> lVar) {
        if (this.dGH == null) {
            this.dGH = new LinkedHashSet();
        }
        this.dGH.add(lVar);
        return this;
    }

    @Override // io.requery.query.ah
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public y<E> c(io.requery.query.l<?>... lVarArr) {
        if (this.dGH == null) {
            this.dGH = new LinkedHashSet();
        }
        this.dGH.addAll(Arrays.asList(lVarArr));
        return this;
    }

    @Override // io.requery.query.ax
    public io.requery.query.k<ar<E>> aIs() {
        b<?> bVar = new b<>(this);
        this.dGM = bVar;
        return bVar;
    }

    @Override // io.requery.query.ax
    public <V> ay<E> g(io.requery.query.f<V, ?> fVar) {
        if (this.dGD == null) {
            this.dGD = new LinkedHashSet();
        }
        p<E> pVar = new p<>(this, this.dGD, fVar, this.dGD.size() > 0 ? LogicalOperator.AND : null);
        this.dGD.add(pVar);
        return pVar;
    }

    @Override // io.requery.query.q
    public <V> io.requery.query.r<E> e(io.requery.query.f<V, ?> fVar) {
        if (this.dGG == null) {
            this.dGG = new LinkedHashSet();
        }
        e<E> eVar = new e<>(this, this.dGG, fVar, null);
        this.dGG.add(eVar);
        return eVar;
    }

    @Override // io.requery.query.y
    public ag<E> qG(int i) {
        this.dGQ = Integer.valueOf(i);
        return this;
    }

    @Override // io.requery.query.ag
    public al<E> qH(int i) {
        this.dGR = Integer.valueOf(i);
        return this;
    }

    @Override // io.requery.query.aw
    public <V> aw<E> b(io.requery.query.l<V> lVar, V v) {
        a((io.requery.query.l<io.requery.query.l<V>>) lVar, (io.requery.query.l<V>) v);
        return this;
    }

    @Override // io.requery.query.t
    public <V> t<E> a(io.requery.query.l<V> lVar, V v) {
        io.requery.util.i.cO(lVar);
        if (this.dGI == null) {
            this.dGI = new LinkedHashMap();
        }
        this.dGI.put(lVar, v);
        this.dGS = InsertType.VALUES;
        return this;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public s<E> g(io.requery.query.l[] lVarArr) {
        if (this.dGI == null) {
            this.dGI = new LinkedHashMap();
        }
        for (io.requery.query.l lVar : lVarArr) {
            this.dGI.put(lVar, null);
        }
        this.dGS = InsertType.SELECT;
        return this;
    }

    @Override // io.requery.query.s
    /* renamed from: k, reason: merged with bridge method [inline-methods] */
    public k<E> g(al<?> alVar) {
        this.dGO = (k) alVar;
        this.dGS = InsertType.SELECT;
        return this;
    }

    @Override // io.requery.query.at
    /* renamed from: aIA, reason: merged with bridge method [inline-methods] */
    public ap<E> aIo() {
        this.dGP = SetOperator.UNION;
        k<E> kVar = new k<>(this);
        this.dGN = kVar;
        return kVar;
    }

    @Override // io.requery.query.at
    /* renamed from: aIB, reason: merged with bridge method [inline-methods] */
    public ap<E> aIp() {
        this.dGP = SetOperator.UNION_ALL;
        k<E> kVar = new k<>(this);
        this.dGN = kVar;
        return kVar;
    }

    @Override // io.requery.query.at
    /* renamed from: aIC, reason: merged with bridge method [inline-methods] */
    public ap<E> aIq() {
        this.dGP = SetOperator.INTERSECT;
        k<E> kVar = new k<>(this);
        this.dGN = kVar;
        return kVar;
    }

    @Override // io.requery.query.at
    /* renamed from: aID, reason: merged with bridge method [inline-methods] */
    public ap<E> aIr() {
        this.dGP = SetOperator.EXCEPT;
        k<E> kVar = new k<>(this);
        this.dGN = kVar;
        return kVar;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof k)) {
            return false;
        }
        k kVar = (k) obj;
        return this.dGz == kVar.dGz && this.dGC == kVar.dGC && io.requery.util.i.equals(this.dGK, kVar.dGK) && io.requery.util.i.equals(this.dGI, kVar.dGI) && io.requery.util.i.equals(this.dGE, kVar.dGE) && io.requery.util.i.equals(this.dGD, kVar.dGD) && io.requery.util.i.equals(this.dGH, kVar.dGH) && io.requery.util.i.equals(this.dGF, kVar.dGF) && io.requery.util.i.equals(this.dGG, kVar.dGG) && io.requery.util.i.equals(this.dGN, kVar.dGN) && io.requery.util.i.equals(this.dGP, kVar.dGP) && io.requery.util.i.equals(this.dGQ, kVar.dGQ) && io.requery.util.i.equals(this.dGR, kVar.dGR);
    }

    public int hashCode() {
        return io.requery.util.i.hash(this.dGz, Boolean.valueOf(this.dGC), this.dGK, this.dGI, this.dGE, this.dGD, this.dGH, this.dGF, this.dGG, this.dGQ, this.dGR);
    }
}
