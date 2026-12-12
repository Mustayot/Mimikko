/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brh
 * 原始类名 : ReactorEntityStore
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/brh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Set;
import java.util.concurrent.Callable;
import javax.annotation.ParametersAreNonnullByDefault;
import reactor.core.publisher.Mono;

/* compiled from: ReactorEntityStore.java */
@ParametersAreNonnullByDefault
/* loaded from: classes.dex */
public class ReactorEntityStore<T> implements ReactorQueryable<T>, io.requery.g<T, Object> {
    private final io.requery.a<T> dEa;

    @Override // io.requery.g
    public /* synthetic */ Object b(Iterable iterable, io.requery.meta.a[] aVarArr) {
        return e(iterable, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    @Override // io.requery.g
    public /* synthetic */ Object b(Object obj, Class cls) {
        return e((brh<T>) obj, cls);
    }

    public brh(io.requery.a<T> aVar) {
        this.dEa = (io.requery.a) io.requery.util.i.cO(aVar);
    }

    @Override // io.requery.g
    /* renamed from: cx, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<E> bo(final E e) {
        return Mono.fromCallable(new Callable<E>() { // from class: def.brh.1
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brh.this.dEa.bo(e);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: y, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<Iterable<E>> t(final Iterable<E> iterable) {
        return Mono.fromCallable(new Callable<Iterable<E>>() { // from class: def.brh.11
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() throws Exception {
                return brh.this.dEa.i(iterable);
            }
        });
    }

    public <K, E extends T> Mono<K> e(final E e, final Class<K> cls) {
        return Mono.fromCallable(new Callable<K>() { // from class: def.brh.12
            @Override // java.util.concurrent.Callable
            public K call() throws Exception {
                return (K) brh.this.dEa.b((io.requery.a) e, (Class) cls);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public <K, E extends T> Mono<Iterable<K>> b(final Iterable<E> iterable, final Class<K> cls) {
        return Mono.fromCallable(new Callable<Iterable<K>>() { // from class: def.brh.13
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<K> call() throws Exception {
                return brh.this.dEa.b(iterable, cls);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: cy, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<E> bp(final E e) {
        return Mono.fromCallable(new Callable<E>() { // from class: def.brh.14
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brh.this.dEa.bp(e);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: h, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<E> a(final E e, final io.requery.meta.a<?, ?>... aVarArr) {
        return Mono.fromCallable(new Callable<E>() { // from class: def.brh.15
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brh.this.dEa.a((io.requery.a) e, aVarArr);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: z, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<Iterable<E>> s(final Iterable<E> iterable) {
        return Mono.fromCallable(new Callable<Iterable<E>>() { // from class: def.brh.16
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() throws Exception {
                return brh.this.dEa.j(iterable);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: cz, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<E> bq(final E e) {
        return Mono.fromCallable(new Callable<E>() { // from class: def.brh.17
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brh.this.dEa.bq(e);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: A, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<Iterable<E>> r(final Iterable<E> iterable) {
        return Mono.fromCallable(new Callable<Iterable<E>>() { // from class: def.brh.18
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() throws Exception {
                return brh.this.dEa.k(iterable);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: cA, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<E> br(final E e) {
        return Mono.fromCallable(new Callable<E>() { // from class: def.brh.2
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brh.this.dEa.br(e);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: i, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<E> b(final E e, final io.requery.meta.a<?, ?>... aVarArr) {
        return Mono.fromCallable(new Callable<E>() { // from class: def.brh.3
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brh.this.dEa.b((io.requery.a) e, aVarArr);
            }
        });
    }

    public <E extends T> Mono<Iterable<E>> e(final Iterable<E> iterable, final io.requery.meta.a<?, ?>... aVarArr) {
        return Mono.fromCallable(new Callable<Iterable<E>>() { // from class: def.brh.4
            @Override // java.util.concurrent.Callable
            /* renamed from: aJq, reason: merged with bridge method [inline-methods] */
            public Iterable<E> call() throws Exception {
                return brh.this.dEa.a(iterable, aVarArr);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: cB, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<E> bs(final E e) {
        return Mono.fromCallable(new Callable<E>() { // from class: def.brh.5
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brh.this.dEa.bs(e);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: cC, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<Void> bu(final E e) {
        return Mono.fromRunnable(new Runnable() { // from class: def.brh.6
            @Override // java.lang.Runnable
            public void run() {
                brh.this.dEa.bu(e);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: B, reason: merged with bridge method [inline-methods] */
    public <E extends T> Mono<Void> q(final Iterable<E> iterable) {
        return Mono.fromRunnable(new Runnable() { // from class: def.brh.7
            @Override // java.lang.Runnable
            public void run() {
                brh.this.dEa.l(iterable);
            }
        });
    }

    @Override // io.requery.g
    /* renamed from: k, reason: merged with bridge method [inline-methods] */
    public <E extends T, K> Mono<E> i(final Class<E> cls, final K k) {
        return Mono.fromCallable(new Callable<E>() { // from class: def.brh.8
            @Override // java.util.concurrent.Callable
            public E call() throws Exception {
                return (E) brh.this.dEa.i(cls, k);
            }
        });
    }

    @Override // io.requery.g, java.lang.AutoCloseable
    public void close() {
        this.dEa.close();
    }

    @Override // def.bri, io.requery.ae
    public io.requery.query.aq<brj<io.requery.query.au>> a(io.requery.query.l<?>... lVarArr) {
        return l(this.dEa.a(lVarArr));
    }

    @Override // def.bri, io.requery.ae
    public io.requery.query.aq<brj<io.requery.query.au>> g(Set<? extends DoubleSupplier.requery.query.l<?>> set) {
        return l(this.dEa.g(set));
    }

    @Override // def.bri, io.requery.ae
    public io.requery.query.aw<brk<Integer>> aFU() {
        return m(this.dEa.aFU());
    }

    @Override // def.bri, io.requery.ae
    public io.requery.query.h<brk<Integer>> aFV() {
        return m(this.dEa.aFV());
    }

    @Override // def.bri, io.requery.ae
    public <E extends T> io.requery.query.aq<brj<E>> a(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr) {
        return l(this.dEa.a((Class) cls, nVarArr));
    }

    @Override // def.bri, io.requery.ae
    public <E extends T> io.requery.query.aq<brj<E>> a(Class<E> cls, Set<? extends DoubleSupplier.requery.meta.n<E, ?>> set) {
        return l(this.dEa.a(cls, set));
    }

    @Override // def.bri, io.requery.ae
    public <E extends T> io.requery.query.t<brj<io.requery.query.au>> ah(Class<E> cls) {
        return l(this.dEa.ah(cls));
    }

    @Override // def.bri, io.requery.ae
    public <E extends T> io.requery.query.s<brj<io.requery.query.au>> b(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr) {
        return l(this.dEa.b((Class) cls, nVarArr));
    }

    @Override // def.bri, io.requery.ae
    public <E extends T> io.requery.query.aw<brk<Integer>> ai(Class<E> cls) {
        return m(this.dEa.ai(cls));
    }

    @Override // def.bri, io.requery.ae
    public <E extends T> io.requery.query.h<brk<Integer>> aj(Class<E> cls) {
        return m(this.dEa.aj(cls));
    }

    @Override // def.bri, io.requery.ae
    public <E extends T> io.requery.query.aq<brk<Integer>> ak(Class<E> cls) {
        return m(this.dEa.ak(cls));
    }

    @Override // def.bri, io.requery.ae
    public io.requery.query.aq<brk<Integer>> a(io.requery.meta.n<?, ?>... nVarArr) {
        return m(this.dEa.a(nVarArr));
    }

    @Override // io.requery.ae
    /* renamed from: l, reason: merged with bridge method [inline-methods] */
    public brj<io.requery.query.au> j(String str, Object... objArr) {
        return new ReactorResult<>(this.dEa.j(str, objArr));
    }

    @Override // io.requery.ae
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public <E extends T> brj<E> d(Class<E> cls, String str, Object... objArr) {
        return new ReactorResult<>(this.dEa.d(cls, str, objArr));
    }

    @Override // io.requery.g
    public io.requery.a<T> aFJ() {
        return this.dEa;
    }

    private static <E> io.requery.query.element.k<brj<E>> l(io.requery.query.al<? extends DoubleSupplier.requery.query.aj<E>> alVar) {
        return ((io.requery.query.element.k) alVar).c(new Function<io.requery.query.aj<E>, brj<E>>() { // from class: def.brh.9
            @Override // def.bts
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public brj<E> apply(io.requery.query.aj<E> ajVar) {
                return new ReactorResult<>(ajVar);
            }
        });
    }

    private static <E> io.requery.query.element.k<brk<E>> m(io.requery.query.al<? extends DoubleSupplier.requery.query.an<E>> alVar) {
        return ((io.requery.query.element.k) alVar).c(new Function<io.requery.query.an<E>, brk<E>>() { // from class: def.brh.10
            @Override // def.bts
            /* renamed from: b, reason: merged with bridge method [inline-methods] */
            public brk<E> apply(io.requery.query.an<E> anVar) {
                return new ReactorScalar<>(anVar);
            }
        });
    }
}
