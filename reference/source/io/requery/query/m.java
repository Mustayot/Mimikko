package io.requery.query;

import def.bqi;
import def.bqj;
import def.bqo;
import def.bqp;
import def.bqq;
import def.bqr;
import def.bqu;
import def.bqv;
import def.bqw;
import def.bqx;
import def.bqy;
import io.requery.query.OrderingExpression;
import java.util.ArrayList;
import java.util.Collection;

/* compiled from: FieldExpression.java */
/* loaded from: classes2.dex */
public abstract class m<V> implements io.requery.meta.o<V> {
    public abstract ExpressionType aGY();

    public abstract Class<V> aGr();

    @Override // io.requery.query.a
    public String aHH() {
        return null;
    }

    public l<V> aHa() {
        return null;
    }

    public abstract String getName();

    public /* synthetic */ Object a(al alVar) {
        return e((al<?>) alVar);
    }

    public /* synthetic */ Object b(al alVar) {
        return f((al<?>) alVar);
    }

    protected m() {
    }

    @Override // io.requery.query.a
    /* renamed from: ms, reason: merged with bridge method [inline-methods] */
    public m<V> mp(String str) {
        return new io.requery.query.b(this, str);
    }

    @Override // io.requery.query.o
    public OrderingExpression<V> aHS() {
        return new b(this, Order.ASC);
    }

    @Override // io.requery.query.o
    public OrderingExpression<V> aHT() {
        return new b(this, Order.DESC);
    }

    @Override // io.requery.query.o
    public bqi<V> aHU() {
        return bqi.E(this);
    }

    @Override // io.requery.query.o
    public bqq<V> aHV() {
        return bqq.I(this);
    }

    @Override // io.requery.query.o
    public bqr<V> aHW() {
        return bqr.J(this);
    }

    @Override // io.requery.query.o
    public bqj<V> aHX() {
        return bqj.F(this);
    }

    @Override // io.requery.query.o
    public bqw<V> aHY() {
        return bqw.K(this);
    }

    @Override // io.requery.query.o
    public bqu<V> aHZ() {
        return qF(0);
    }

    @Override // io.requery.query.o
    public bqu<V> qF(int i) {
        return bqu.a(this, i);
    }

    @Override // io.requery.query.o
    public bqx<V> mt(String str) {
        return bqx.a(this, str);
    }

    @Override // io.requery.query.o
    public bqx<V> aIa() {
        return mt(null);
    }

    @Override // io.requery.query.o
    public bqv<V> cm(int i, int i2) {
        return bqv.a(this, i, i2);
    }

    @Override // io.requery.query.o
    public bqy<V> aIb() {
        return bqy.L(this);
    }

    @Override // io.requery.query.o
    public bqp<V> aIc() {
        return bqp.H(this);
    }

    @Override // io.requery.query.o
    public bqo<V> mu(String str) {
        return new bqo<V>(str, aGr()) { // from class: io.requery.query.m.1
            @Override // def.bqo
            public Object[] aIf() {
                return new Object[]{m.this};
            }
        };
    }

    @Override // io.requery.query.g
    /* renamed from: ce, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> bS(V v) {
        if (v == null) {
            return aHP();
        }
        return new a(this, Operator.EQUAL, v);
    }

    @Override // io.requery.query.g
    /* renamed from: cf, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> bT(V v) {
        io.requery.util.i.cO(v);
        return new a(this, Operator.NOT_EQUAL, v);
    }

    @Override // io.requery.query.g
    /* renamed from: cg, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> bU(V v) {
        io.requery.util.i.cO(v);
        return new a(this, Operator.LESS_THAN, v);
    }

    @Override // io.requery.query.g
    /* renamed from: ch, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> bV(V v) {
        io.requery.util.i.cO(v);
        return new a(this, Operator.GREATER_THAN, v);
    }

    @Override // io.requery.query.g
    /* renamed from: ci, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> bW(V v) {
        io.requery.util.i.cO(v);
        return new a(this, Operator.LESS_THAN_OR_EQUAL, v);
    }

    @Override // io.requery.query.g
    /* renamed from: cj, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> bX(V v) {
        io.requery.util.i.cO(v);
        return new a(this, Operator.GREATER_THAN_OR_EQUAL, v);
    }

    @Override // io.requery.query.g
    /* renamed from: n, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> b(l<V> lVar) {
        return new a(this, Operator.EQUAL, lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: o, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> c(l<V> lVar) {
        return new a(this, Operator.NOT_EQUAL, lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> d(l<V> lVar) {
        return new a(this, Operator.LESS_THAN, lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: q, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> e(l<V> lVar) {
        return new a(this, Operator.GREATER_THAN, lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: r, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> f(l<V> lVar) {
        return new a(this, Operator.LESS_THAN_OR_EQUAL, lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: s, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> g(l<V> lVar) {
        return new a(this, Operator.GREATER_THAN_OR_EQUAL, lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: ck, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> bY(V v) {
        return bS(v);
    }

    @Override // io.requery.query.g
    /* renamed from: cl, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> bZ(V v) {
        return bT(v);
    }

    @Override // io.requery.query.g
    /* renamed from: cm, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> ca(V v) {
        return bU(v);
    }

    @Override // io.requery.query.g
    /* renamed from: cn, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> cb(V v) {
        return bV(v);
    }

    @Override // io.requery.query.g
    /* renamed from: co, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> cc(V v) {
        return bW(v);
    }

    @Override // io.requery.query.g
    /* renamed from: cp, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> cd(V v) {
        return bX(v);
    }

    @Override // io.requery.query.g
    /* renamed from: t, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> h(l<V> lVar) {
        return b(lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: u, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> i(l<V> lVar) {
        return c(lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: v, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> j(l<V> lVar) {
        return d(lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: w, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> k(l<V> lVar) {
        return e(lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: x, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> l(l<V> lVar) {
        return f(lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: y, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ? extends l<V>> m(l<V> lVar) {
        return g(lVar);
    }

    @Override // io.requery.query.g
    /* renamed from: i, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, Collection<V>> g(Collection<V> collection) {
        io.requery.util.i.cO(collection);
        return new a(this, Operator.IN, collection);
    }

    @Override // io.requery.query.g
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ?> a(V v, Object... objArr) {
        ArrayList arrayList = new ArrayList(objArr.length + 1);
        arrayList.add(v);
        for (Object obj : objArr) {
            arrayList.add(obj);
        }
        return g(arrayList);
    }

    @Override // io.requery.query.g
    /* renamed from: j, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, Collection<V>> h(Collection<V> collection) {
        io.requery.util.i.cO(collection);
        return new a(this, Operator.NOT_IN, collection);
    }

    @Override // io.requery.query.g
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, ?> b(V v, Object... objArr) {
        ArrayList arrayList = new ArrayList(objArr.length + 1);
        arrayList.add(v);
        for (Object obj : objArr) {
            arrayList.add(obj);
        }
        return h(arrayList);
    }

    public z<? extends l<V>, ? extends al<?>> e(al<?> alVar) {
        io.requery.util.i.cO(alVar);
        return new a(this, Operator.IN, alVar);
    }

    public z<? extends l<V>, ? extends al<?>> f(al<?> alVar) {
        io.requery.util.i.cO(alVar);
        return new a(this, Operator.NOT_IN, alVar);
    }

    @Override // io.requery.query.g
    /* renamed from: aId, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> aHP() {
        return new a(this, Operator.IS_NULL, null);
    }

    @Override // io.requery.query.g
    /* renamed from: aIe, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, V> aHQ() {
        return new a(this, Operator.NOT_NULL, null);
    }

    @Override // io.requery.query.g
    /* renamed from: mv, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, String> mq(String str) {
        io.requery.util.i.cO(str);
        return new a(this, Operator.LIKE, str);
    }

    @Override // io.requery.query.g
    /* renamed from: mw, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, String> mr(String str) {
        io.requery.util.i.cO(str);
        return new a(this, Operator.NOT_LIKE, str);
    }

    @Override // io.requery.query.g
    /* renamed from: l, reason: merged with bridge method [inline-methods] */
    public z<? extends l<V>, Object> k(V v, V v2) {
        io.requery.util.i.cO(v);
        io.requery.util.i.cO(v2);
        return new a(this, Operator.BETWEEN, new Object[]{v, v2});
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof m)) {
            return false;
        }
        m mVar = (m) obj;
        return io.requery.util.i.equals(getName(), mVar.getName()) && io.requery.util.i.equals(aGr(), mVar.aGr()) && io.requery.util.i.equals(aHH(), mVar.aHH());
    }

    public int hashCode() {
        return io.requery.util.i.hash(getName(), aGr(), aHH());
    }

    /* compiled from: FieldExpression.java */
    private static class a<L, R> implements z<L, R> {
        private final Operator dFV;
        private final L dFW;
        private final R dFX;

        a(L l, Operator operator, R r) {
            this.dFW = l;
            this.dFV = operator;
            this.dFX = r;
        }

        @Override // io.requery.query.c
        /* renamed from: c, reason: merged with bridge method [inline-methods] */
        public <V> z<z<L, R>, f<?, ?>> a(f<V, ?> fVar) {
            return new a(this, Operator.AND, fVar);
        }

        @Override // io.requery.query.c
        /* renamed from: d, reason: merged with bridge method [inline-methods] */
        public <V> z<z<L, R>, f<?, ?>> b(f<V, ?> fVar) {
            return new a(this, Operator.OR, fVar);
        }

        @Override // io.requery.query.ae
        /* renamed from: aIg, reason: merged with bridge method [inline-methods] */
        public z<z<L, R>, f<?, ?>> aIh() {
            return new a(this, Operator.NOT, new af());
        }

        @Override // io.requery.query.f
        public Operator aHN() {
            return this.dFV;
        }

        @Override // io.requery.query.f
        public R aHO() {
            return this.dFX;
        }

        @Override // io.requery.query.f
        public L aHM() {
            return this.dFW;
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return io.requery.util.i.equals(this.dFW, aVar.dFW) && io.requery.util.i.equals(this.dFV, aVar.dFV) && io.requery.util.i.equals(this.dFX, aVar.dFX);
        }

        public int hashCode() {
            return io.requery.util.i.hash(this.dFW, this.dFX, this.dFV);
        }
    }

    /* compiled from: FieldExpression.java */
    private static class b<X> implements OrderingExpression<X> {
        private final l<X> dFK;
        private final Order dFY;
        private OrderingExpression.NullOrder dFZ;

        b(l<X> lVar, Order order) {
            this.dFK = lVar;
            this.dFY = order;
        }

        @Override // io.requery.query.OrderingExpression
        public OrderingExpression<X> aIi() {
            this.dFZ = OrderingExpression.NullOrder.FIRST;
            return this;
        }

        @Override // io.requery.query.OrderingExpression
        public OrderingExpression<X> aIj() {
            this.dFZ = OrderingExpression.NullOrder.LAST;
            return this;
        }

        @Override // io.requery.query.OrderingExpression
        public Order aIk() {
            return this.dFY;
        }

        @Override // io.requery.query.OrderingExpression
        public OrderingExpression.NullOrder aIl() {
            return this.dFZ;
        }

        @Override // io.requery.query.l
        public String getName() {
            return this.dFK.getName();
        }

        @Override // io.requery.query.l
        public Class<X> aGr() {
            return this.dFK.aGr();
        }

        @Override // io.requery.query.l
        public ExpressionType aGY() {
            return ExpressionType.ORDERING;
        }

        @Override // io.requery.query.OrderingExpression, io.requery.query.l
        public l<X> aHa() {
            return this.dFK;
        }
    }
}
