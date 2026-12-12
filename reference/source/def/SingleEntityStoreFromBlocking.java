/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brr
 * 原始类名 : SingleEntityStoreFromBlocking
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/brr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Set;
import java.util.concurrent.Callable;
import javax.annotation.ParametersAreNonnullByDefault;
import Preconditions.Single;

/* compiled from: SingleEntityStoreFromBlocking.java */
@ParametersAreNonnullByDefault
/* loaded from: classes.dex */
class SingleEntityStoreFromBlocking<T> extends SingleEntityStore<T> {
    private final io.requery.a<T> dEa;

    @Override // def.brq, io.requery.g
    public /* synthetic */ Single<?> a(Object obj, io.requery.meta.a[] aVarArr) {
        return j((brr<T>) obj, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    @Override // def.brq, io.requery.g
    public /* synthetic */ Single<?> b(Iterable iterable, io.requery.meta.a[] aVarArr) {
        return f(iterable, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    @Override // def.brq, io.requery.g
    public /* synthetic */ Single<?> b(Object obj, Class cls) {
        return f((brr<T>) obj, cls);
    }

    brr(io.requery.a<T> aVar) {
        this.dEa = (io.requery.a) io.requery.util.i.cO(aVar);
    }

    @Override // def.brq, io.requery.g
    /* renamed from: cF */
    public <E extends T> Single<E> bo(final E e) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brr.1
            @Override // java.util.concurrent.Callable
            public E call() {
                return (E) brr.this.dEa.bo(e);
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: C */
    public <E extends T> Single<Iterable<E>> t(final Iterable<E> iterable) {
        return Single.fromCallable(new Callable<Iterable<E>>() { // from class: def.brr.12
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() {
                return brr.this.dEa.i(iterable);
            }
        });
    }

    @Override // def.brq
    public <K, E extends T> Single<K> f(final E e, final Class<K> cls) {
        return Single.fromCallable(new Callable<K>() { // from class: def.brr.13
            @Override // java.util.concurrent.Callable
            public K call() {
                return (K) brr.this.dEa.b((io.requery.a) e, (Class) cls);
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: f */
    public <K, E extends T> Single<Iterable<K>> b(final Iterable<E> iterable, final Class<K> cls) {
        return Single.fromCallable(new Callable<Iterable<K>>() { // from class: def.brr.14
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<K> call() {
                return brr.this.dEa.b(iterable, cls);
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: cG */
    public <E extends T> Single<E> bp(final E e) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brr.15
            @Override // java.util.concurrent.Callable
            public E call() {
                return (E) brr.this.dEa.bp(e);
            }
        });
    }

    @Override // def.brq
    public <E extends T> Single<E> j(final E e, final io.requery.meta.a<?, ?>... aVarArr) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brr.16
            @Override // java.util.concurrent.Callable
            public E call() {
                return (E) brr.this.dEa.a((io.requery.a) e, aVarArr);
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: D */
    public <E extends T> Single<Iterable<E>> s(final Iterable<E> iterable) {
        return Single.fromCallable(new Callable<Iterable<E>>() { // from class: def.brr.17
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() {
                return brr.this.dEa.j(iterable);
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: cH */
    public <E extends T> Single<E> bq(final E e) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brr.18
            @Override // java.util.concurrent.Callable
            public E call() {
                return (E) brr.this.dEa.bq(e);
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: E */
    public <E extends T> Single<Iterable<E>> r(final Iterable<E> iterable) {
        return Single.fromCallable(new Callable<Iterable<E>>() { // from class: def.brr.19
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() {
                return brr.this.dEa.k(iterable);
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: cI */
    public <E extends T> Single<E> br(final E e) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brr.2
            @Override // java.util.concurrent.Callable
            public E call() {
                return (E) brr.this.dEa.br(e);
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: k */
    public <E extends T> Single<E> b(final E e, final io.requery.meta.a<?, ?>... aVarArr) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brr.3
            @Override // java.util.concurrent.Callable
            public E call() {
                return (E) brr.this.dEa.b((io.requery.a) e, aVarArr);
            }
        });
    }

    @Override // def.brq
    public <E extends T> Single<Iterable<E>> f(final Iterable<E> iterable, final io.requery.meta.a<?, ?>... aVarArr) {
        return Single.fromCallable(new Callable<Iterable<E>>() { // from class: def.brr.4
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() {
                return brr.this.dEa.a(iterable, aVarArr);
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: cJ */
    public <E extends T> Single<E> bs(final E e) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brr.5
            @Override // java.util.concurrent.Callable
            public E call() {
                return (E) brr.this.dEa.bs(e);
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: cK */
    public <E extends T> Single<Void> bu(final E e) {
        return Single.fromCallable(new Callable<Void>() { // from class: def.brr.6
            @Override // java.util.concurrent.Callable
            public Void call() {
                brr.this.dEa.bu(e);
                return null;
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: F */
    public <E extends T> Single<Void> q(final Iterable<E> iterable) {
        return Single.fromCallable(new Callable<Void>() { // from class: def.brr.7
            @Override // java.util.concurrent.Callable
            public Void call() {
                brr.this.dEa.l(iterable);
                return null;
            }
        });
    }

    @Override // def.brq, io.requery.g
    /* renamed from: l */
    public <E extends T, K> Single<E> i(final Class<E> cls, final K k) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brr.8
            @Override // java.util.concurrent.Callable
            public E call() {
                return (E) brr.this.dEa.i(cls, k);
            }
        });
    }

    @Override // io.requery.g, java.lang.AutoCloseable
    public void close() {
        this.dEa.close();
    }

    @Override // def.brm, io.requery.ae
    public io.requery.query.aq<brn<io.requery.query.au>> a(io.requery.query.l<?>... lVarArr) {
        return l(this.dEa.a(lVarArr));
    }

    @Override // def.brm, io.requery.ae
    public io.requery.query.aq<brn<io.requery.query.au>> g(Set<? extends DoubleSupplier.requery.query.l<?>> set) {
        return l(this.dEa.g(set));
    }

    @Override // def.brm, io.requery.ae
    public io.requery.query.aw<bro<Integer>> aFU() {
        return m(this.dEa.aFU());
    }

    @Override // def.brm, io.requery.ae
    public io.requery.query.h<bro<Integer>> aFV() {
        return m(this.dEa.aFV());
    }

    @Override // def.brm, io.requery.ae
    public <E extends T> io.requery.query.aq<brn<E>> a(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr) {
        return l(this.dEa.a((Class) cls, nVarArr));
    }

    @Override // def.brm, io.requery.ae
    public <E extends T> io.requery.query.aq<brn<E>> a(Class<E> cls, Set<? extends DoubleSupplier.requery.meta.n<E, ?>> set) {
        return l(this.dEa.a(cls, set));
    }

    @Override // def.brm, io.requery.ae
    public <E extends T> io.requery.query.t<brn<io.requery.query.au>> ah(Class<E> cls) {
        return l(this.dEa.ah(cls));
    }

    @Override // def.brm, io.requery.ae
    public <E extends T> io.requery.query.s<brn<io.requery.query.au>> b(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr) {
        return l(this.dEa.b((Class) cls, nVarArr));
    }

    @Override // def.brm, io.requery.ae
    public <E extends T> io.requery.query.aw<bro<Integer>> ai(Class<E> cls) {
        return m(this.dEa.ai(cls));
    }

    @Override // def.brm, io.requery.ae
    public <E extends T> io.requery.query.h<bro<Integer>> aj(Class<E> cls) {
        return m(this.dEa.aj(cls));
    }

    @Override // def.brm, io.requery.ae
    public <E extends T> io.requery.query.aq<bro<Integer>> ak(Class<E> cls) {
        return m(this.dEa.ak(cls));
    }

    @Override // def.brm, io.requery.ae
    public io.requery.query.aq<bro<Integer>> a(io.requery.meta.n<?, ?>... nVarArr) {
        return m(this.dEa.a(nVarArr));
    }

    @Override // io.requery.ae
    /* renamed from: m, reason: merged with bridge method [inline-methods] */
    public brn<io.requery.query.au> j(String str, Object... objArr) {
        return new RxResult<>(this.dEa.j(str, objArr));
    }

    @Override // io.requery.ae
    /* renamed from: g, reason: merged with bridge method [inline-methods] */
    public <E extends T> brn<E> d(Class<E> cls, String str, Object... objArr) {
        return new RxResult<>(this.dEa.d(cls, str, objArr));
    }

    @Override // io.requery.g
    public io.requery.a<T> aFJ() {
        return this.dEa;
    }

    @Override // def.brq
    public <R> Single<R> e(final bts<io.requery.a<T>, R> btsVar) {
        return Single.fromCallable(new Callable<R>() { // from class: def.brr.9
            @Override // java.util.concurrent.Callable
            public R call() throws Exception {
                return (R) btsVar.apply(brr.this.aFJ());
            }
        });
    }

    private static <E> io.requery.query.element.k<brn<E>> l(io.requery.query.al<? extends DoubleSupplier.requery.query.aj<E>> alVar) {
        return ((io.requery.query.element.k) alVar).c(new Function<io.requery.query.aj<E>, brn<E>>() { // from class: def.brr.10
            @Override // def.bts
            /* renamed from: d, reason: merged with bridge method [inline-methods] */
            public brn<E> apply(io.requery.query.aj<E> ajVar) {
                return new RxResult<>(ajVar);
            }
        });
    }

    private static <E> io.requery.query.element.k<bro<E>> m(io.requery.query.al<? extends DoubleSupplier.requery.query.an<E>> alVar) {
        return ((io.requery.query.element.k) alVar).c(new Function<io.requery.query.an<E>, bro<E>>() { // from class: def.brr.11
            @Override // def.bts
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public bro<E> apply(io.requery.query.an<E> anVar) {
                return new RxScalar<>(anVar);
            }
        });
    }
}
