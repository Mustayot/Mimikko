/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brg
 * 原始类名 : WrappedEntityStore
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/brg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.reactivex.Completable;
import DoubleSupplier.reactivex.Maybe;
import DoubleSupplier.reactivex.Single;
import java.util.Set;
import java.util.concurrent.Callable;
import javax.annotation.CheckReturnValue;
import javax.annotation.ParametersAreNonnullByDefault;

/* compiled from: WrappedEntityStore.java */
@ParametersAreNonnullByDefault
/* loaded from: classes.dex */
class WrappedEntityStore<T> extends ReactiveEntityStore<T> {
    private final io.requery.a<T> dEa;

    @Override // def.bra, io.requery.g
    public /* synthetic */ Object b(Iterable iterable, io.requery.meta.a[] aVarArr) {
        return d(iterable, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    @Override // def.bra, io.requery.g
    public /* synthetic */ Object b(Object obj, Class cls) {
        return d((brg<T>) obj, cls);
    }

    @Override // def.bra, io.requery.g
    /* renamed from: d */
    public /* synthetic */ Object i(Class cls, Object obj) {
        return j(cls, (Class) obj);
    }

    brg(io.requery.a<T> aVar) {
        this.dEa = (io.requery.a) io.requery.util.i.cO(aVar);
    }

    @Override // def.bra, io.requery.g
    /* renamed from: cr */
    public <E extends T> Single<E> bo(final E e) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brg.1
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brg.this.dEa.bo(e);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: u, reason: merged with bridge method [inline-methods] */
    public <E extends T> Single<Iterable<E>> t(final Iterable<E> iterable) {
        return Single.fromCallable(new Callable<Iterable<E>>() { // from class: def.brg.12
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() throws Exception {
                return brg.this.dEa.i(iterable);
            }
        });
    }

    @Override // def.bra
    public <K, E extends T> Single<K> d(final E e, final Class<K> cls) {
        return Single.fromCallable(new Callable<K>() { // from class: def.brg.13
            @Override // java.util.concurrent.Callable
            public K call() throws Exception {
                return (K) brg.this.dEa.b((io.requery.a) e, (Class) cls);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: d */
    public <K, E extends T> Single<Iterable<K>> b(final Iterable<E> iterable, final Class<K> cls) {
        return Single.fromCallable(new Callable<Iterable<K>>() { // from class: def.brg.14
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<K> call() throws Exception {
                return brg.this.dEa.b(iterable, cls);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: cs */
    public <E extends T> Single<E> bp(final E e) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brg.15
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brg.this.dEa.bp(e);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: f */
    public <E extends T> Single<E> a(final E e, final io.requery.meta.a<?, ?>... aVarArr) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brg.16
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brg.this.dEa.a((io.requery.a) e, aVarArr);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: v, reason: merged with bridge method [inline-methods] */
    public <E extends T> Single<Iterable<E>> s(final Iterable<E> iterable) {
        return Single.fromCallable(new Callable<Iterable<E>>() { // from class: def.brg.17
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() throws Exception {
                return brg.this.dEa.j(iterable);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: ct */
    public <E extends T> Single<E> bq(final E e) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brg.18
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brg.this.dEa.bq(e);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: w, reason: merged with bridge method [inline-methods] */
    public <E extends T> Single<Iterable<E>> r(final Iterable<E> iterable) {
        return Single.fromCallable(new Callable<Iterable<E>>() { // from class: def.brg.19
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() throws Exception {
                return brg.this.dEa.k(iterable);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: cu */
    public <E extends T> Single<E> br(final E e) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brg.2
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brg.this.dEa.br(e);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: g */
    public <E extends T> Single<E> b(final E e, final io.requery.meta.a<?, ?>... aVarArr) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brg.3
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brg.this.dEa.b((io.requery.a) e, aVarArr);
            }
        });
    }

    @Override // def.bra
    public <E extends T> Single<Iterable<E>> d(final Iterable<E> iterable, final io.requery.meta.a<?, ?>... aVarArr) {
        return Single.fromCallable(new Callable<Iterable<E>>() { // from class: def.brg.4
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() throws Exception {
                return brg.this.dEa.a(iterable, aVarArr);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: cv */
    public <E extends T> Single<E> bs(final E e) {
        return Single.fromCallable(new Callable<E>() { // from class: def.brg.5
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brg.this.dEa.bs(e);
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: cw */
    public <E extends T> Completable bu(final E e) {
        return Completable.fromCallable(new Callable<Void>() { // from class: def.brg.6
            @Override // java.util.concurrent.Callable
            public Void call() throws Exception {
                brg.this.dEa.bu(e);
                return null;
            }
        });
    }

    @Override // def.bra, io.requery.g
    /* renamed from: x, reason: merged with bridge method [inline-methods] */
    public <E extends T> Completable q(final Iterable<E> iterable) {
        return Completable.fromCallable(new Callable<Void>() { // from class: def.brg.7
            @Override // java.util.concurrent.Callable
            public Void call() throws Exception {
                brg.this.dEa.l(iterable);
                return null;
            }
        });
    }

    @Override // def.bra
    public <E extends T, K> Maybe<E> j(final Class<E> cls, final K k) {
        return Maybe.fromCallable(new Callable<E>() { // from class: def.brg.8
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brg.this.dEa.i(cls, k);
            }
        });
    }

    @Override // io.requery.g, java.lang.AutoCloseable
    public void close() {
        this.dEa.close();
    }

    @Override // def.brb, io.requery.ae
    public io.requery.query.aq<brc<io.requery.query.au>> a(io.requery.query.l<?>... lVarArr) {
        return l(this.dEa.a(lVarArr));
    }

    @Override // def.brb, io.requery.ae
    public io.requery.query.aq<brc<io.requery.query.au>> g(Set<? extends DoubleSupplier.requery.query.l<?>> set) {
        return l(this.dEa.g(set));
    }

    @Override // def.brb, io.requery.ae
    public io.requery.query.aw<brd<Integer>> aFU() {
        return m(this.dEa.aFU());
    }

    @Override // def.brb, io.requery.ae
    public io.requery.query.h<brd<Integer>> aFV() {
        return m(this.dEa.aFV());
    }

    @Override // def.brb, io.requery.ae
    public <E extends T> io.requery.query.aq<brc<E>> a(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr) {
        return l(this.dEa.a((Class) cls, nVarArr));
    }

    @Override // def.brb, io.requery.ae
    public <E extends T> io.requery.query.aq<brc<E>> a(Class<E> cls, Set<? extends DoubleSupplier.requery.meta.n<E, ?>> set) {
        return l(this.dEa.a(cls, set));
    }

    @Override // def.brb, io.requery.ae
    public <E extends T> io.requery.query.t<brc<io.requery.query.au>> ah(Class<E> cls) {
        return l(this.dEa.ah(cls));
    }

    @Override // def.brb, io.requery.ae
    public <E extends T> io.requery.query.s<brc<io.requery.query.au>> b(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr) {
        return l(this.dEa.b((Class) cls, nVarArr));
    }

    @Override // def.brb, io.requery.ae
    public <E extends T> io.requery.query.aw<brd<Integer>> ai(Class<E> cls) {
        return m(this.dEa.ai(cls));
    }

    @Override // def.brb, io.requery.ae
    public <E extends T> io.requery.query.h<brd<Integer>> aj(Class<E> cls) {
        return m(this.dEa.aj(cls));
    }

    @Override // def.brb, io.requery.ae
    public <E extends T> io.requery.query.aq<brd<Integer>> ak(Class<E> cls) {
        return m(this.dEa.ak(cls));
    }

    @Override // def.brb, io.requery.ae
    public io.requery.query.aq<brd<Integer>> a(io.requery.meta.n<?, ?>... nVarArr) {
        return m(this.dEa.a(nVarArr));
    }

    @Override // io.requery.ae
    /* renamed from: k, reason: merged with bridge method [inline-methods] */
    public brc<io.requery.query.au> j(String str, Object... objArr) {
        return new ReactiveResult<>(this.dEa.j(str, objArr));
    }

    @Override // io.requery.ae
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public <E extends T> brc<E> d(Class<E> cls, String str, Object... objArr) {
        return new ReactiveResult<>(this.dEa.d(cls, str, objArr));
    }

    @Override // io.requery.g
    public io.requery.a<T> aFJ() {
        return this.dEa;
    }

    @Override // def.bra
    @CheckReturnValue
    public <R> Single<R> d(final bts<io.requery.a<T>, R> btsVar) {
        return Single.fromCallable(new Callable<R>() { // from class: def.brg.9
            @Override // java.util.concurrent.Callable
            public R call() throws Exception {
                return (R) btsVar.apply(brg.this.aFJ());
            }
        });
    }

    private static <E> io.requery.query.element.k<brc<E>> l(io.requery.query.al<? extends DoubleSupplier.requery.query.aj<E>> alVar) {
        return ((io.requery.query.element.k) alVar).c(new Function<io.requery.query.aj<E>, brc<E>>() { // from class: def.brg.10
            @Override // def.bts
            /* renamed from: b, reason: merged with bridge method [inline-methods] */
            public brc<E> apply(io.requery.query.aj<E> ajVar) {
                return new ReactiveResult<>(ajVar);
            }
        });
    }

    private static <E> io.requery.query.element.k<brd<E>> m(io.requery.query.al<? extends DoubleSupplier.requery.query.an<E>> alVar) {
        return ((io.requery.query.element.k) alVar).c(new Function<io.requery.query.an<E>, brd<E>>() { // from class: def.brg.11
            @Override // def.bts
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public brd<E> apply(io.requery.query.an<E> anVar) {
                return new ReactiveScalar<>(anVar);
            }
        });
    }
}
