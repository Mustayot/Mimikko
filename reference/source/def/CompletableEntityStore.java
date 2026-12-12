/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpv
 * 原始类名 : CompletableEntityStore
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bpv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Set;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.CompletionStage;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Supplier;
import javax.annotation.ParametersAreNonnullByDefault;

/* compiled from: CompletableEntityStore.java */
@ParametersAreNonnullByDefault
/* loaded from: classes.dex */
public class CompletableEntityStore<T> implements CompletionStageEntityStore<T> {
    private final boolean dCZ;
    private final io.requery.a<T> dEa;
    private final Executor executor;

    @Override // io.requery.g
    public /* synthetic */ CompletionStage<?> a(Object obj, io.requery.meta.a[] aVarArr) {
        return c((bpv<T>) obj, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    @Override // io.requery.g
    public /* synthetic */ CompletionStage<?> b(Iterable iterable, io.requery.meta.a[] aVarArr) {
        return c(iterable, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    @Override // io.requery.g
    public /* synthetic */ CompletionStage<?> b(Object obj, Class cls) {
        return c((bpv<T>) obj, cls);
    }

    @Override // io.requery.g
    public /* synthetic */ CompletionStage<?> b(Object obj, io.requery.meta.a[] aVarArr) {
        return d((bpv<T>) obj, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    @Override // def.bpw
    public /* synthetic */ CompletionStage e(Object obj, io.requery.meta.a[] aVarArr) {
        return d((bpv<T>) obj, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    public bpv(io.requery.a<T> aVar) {
        this.dEa = (io.requery.a) io.requery.util.i.cO(aVar);
        this.executor = Executors.newSingleThreadExecutor();
        this.dCZ = true;
    }

    public bpv(io.requery.a<T> aVar, Executor executor) {
        this.dEa = (io.requery.a) io.requery.util.i.cO(aVar);
        this.executor = (Executor) io.requery.util.i.cO(executor);
        this.dCZ = false;
    }

    @Override // io.requery.g
    /* renamed from: bD, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public <E extends T> CompletableFuture<E> bo(final E e) {
        return CompletableFuture.supplyAsync(new Supplier<E>() { // from class: def.bpv.1
            @Override // java.util.function.Supplier
            public E get() {
                return (E) bpv.this.dEa.bo(e);
            }
        }, this.executor);
    }

    @Override // def.bpw
    /* renamed from: m, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public <E extends T> CompletableFuture<Iterable<E>> t(final Iterable<E> iterable) {
        return CompletableFuture.supplyAsync(new Supplier<Iterable<E>>() { // from class: def.bpv.9
            @Override // java.util.function.Supplier
            /* renamed from: aGn, reason: merged with bridge method [inline-methods] */
            public Iterable<E> get() {
                return bpv.this.dEa.i(iterable);
            }
        }, this.executor);
    }

    @Override // def.bpw
    public <K, E extends T> CompletionStage<K> c(final E e, final Class<K> cls) {
        return CompletableFuture.supplyAsync(new Supplier<K>() { // from class: def.bpv.10
            @Override // java.util.function.Supplier
            public K get() {
                return (K) bpv.this.dEa.b((io.requery.a) e, (Class) cls);
            }
        }, this.executor);
    }

    @Override // io.requery.g
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public <K, E extends T> CompletionStage<Iterable<K>> b(final Iterable<E> iterable, final Class<K> cls) {
        return CompletableFuture.supplyAsync(new Supplier<Iterable<K>>() { // from class: def.bpv.11
            @Override // java.util.function.Supplier
            /* renamed from: aGn, reason: merged with bridge method [inline-methods] */
            public Iterable<K> get() {
                return bpv.this.dEa.b(iterable, cls);
            }
        }, this.executor);
    }

    @Override // io.requery.g
    /* renamed from: bE, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public <E extends T> CompletableFuture<E> bp(final E e) {
        return CompletableFuture.supplyAsync(new Supplier<E>() { // from class: def.bpv.12
            @Override // java.util.function.Supplier
            public E get() {
                return (E) bpv.this.dEa.bp(e);
            }
        }, this.executor);
    }

    @Override // def.bpw
    public <E extends T> CompletionStage<E> c(final E e, final io.requery.meta.a<?, ?>... aVarArr) {
        return CompletableFuture.supplyAsync(new Supplier<E>() { // from class: def.bpv.13
            @Override // java.util.function.Supplier
            public E get() {
                return (E) bpv.this.dEa.a((io.requery.a) e, aVarArr);
            }
        }, this.executor);
    }

    @Override // def.bpw
    /* renamed from: n, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public <E extends T> CompletableFuture<Iterable<E>> s(final Iterable<E> iterable) {
        return CompletableFuture.supplyAsync(new Supplier<Iterable<E>>() { // from class: def.bpv.14
            @Override // java.util.function.Supplier
            /* renamed from: aGn, reason: merged with bridge method [inline-methods] */
            public Iterable<E> get() {
                return bpv.this.dEa.j(iterable);
            }
        }, this.executor);
    }

    @Override // io.requery.g
    /* renamed from: bF, reason: merged with bridge method [inline-methods] */
    public <E extends T> CompletionStage<E> bq(final E e) {
        return CompletableFuture.supplyAsync(new Supplier<E>() { // from class: def.bpv.15
            @Override // java.util.function.Supplier
            public E get() {
                return (E) bpv.this.dEa.bq(e);
            }
        }, this.executor);
    }

    @Override // def.bpw
    /* renamed from: o, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public <E extends T> CompletableFuture<Iterable<E>> r(final Iterable<E> iterable) {
        return CompletableFuture.supplyAsync(new Supplier<Iterable<E>>() { // from class: def.bpv.16
            @Override // java.util.function.Supplier
            /* renamed from: aGn, reason: merged with bridge method [inline-methods] */
            public Iterable<E> get() {
                return bpv.this.dEa.k(iterable);
            }
        }, this.executor);
    }

    @Override // io.requery.g
    /* renamed from: bG, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public <E extends T> CompletableFuture<E> br(final E e) {
        return CompletableFuture.supplyAsync(new Supplier<E>() { // from class: def.bpv.2
            @Override // java.util.function.Supplier
            public E get() {
                return (E) bpv.this.dEa.br(e);
            }
        }, this.executor);
    }

    public <E extends T> CompletableFuture<E> d(final E e, final io.requery.meta.a<?, ?>... aVarArr) {
        return CompletableFuture.supplyAsync(new Supplier<E>() { // from class: def.bpv.3
            @Override // java.util.function.Supplier
            public E get() {
                return (E) bpv.this.dEa.b((io.requery.a) e, aVarArr);
            }
        }, this.executor);
    }

    @Override // def.bpw
    public <E extends T> CompletionStage<Iterable<E>> c(final Iterable<E> iterable, final io.requery.meta.a<?, ?>... aVarArr) {
        return CompletableFuture.supplyAsync(new Supplier<Iterable<E>>() { // from class: def.bpv.4
            @Override // java.util.function.Supplier
            /* renamed from: aGn, reason: merged with bridge method [inline-methods] */
            public Iterable<E> get() {
                return bpv.this.dEa.a(iterable, aVarArr);
            }
        }, this.executor);
    }

    @Override // io.requery.g
    /* renamed from: bH, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public <E extends T> CompletableFuture<E> bs(final E e) {
        return CompletableFuture.supplyAsync(new Supplier<E>() { // from class: def.bpv.5
            @Override // java.util.function.Supplier
            public E get() {
                return (E) bpv.this.dEa.bs(e);
            }
        }, this.executor);
    }

    @Override // io.requery.g
    /* renamed from: bI, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public <E extends T> CompletableFuture<Void> bu(final E e) {
        return CompletableFuture.runAsync(new Runnable() { // from class: def.bpv.6
            @Override // java.lang.Runnable
            public void run() {
                bpv.this.dEa.bu(e);
            }
        }, this.executor);
    }

    @Override // def.bpw
    /* renamed from: p, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public <E extends T> CompletableFuture<Void> q(final Iterable<E> iterable) {
        return CompletableFuture.runAsync(new Runnable() { // from class: def.bpv.7
            @Override // java.lang.Runnable
            public void run() {
                bpv.this.dEa.l(iterable);
            }
        }, this.executor);
    }

    @Override // def.bpw
    /* renamed from: h, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public <E extends T, K> CompletableFuture<E> i(final Class<E> cls, final K k) {
        return CompletableFuture.supplyAsync(new Supplier<E>() { // from class: def.bpv.8
            @Override // java.util.function.Supplier
            public E get() {
                return (E) bpv.this.dEa.i(cls, k);
            }
        }, this.executor);
    }

    @Override // io.requery.g, java.lang.AutoCloseable
    public void close() {
        try {
            if (this.dCZ) {
                ((ExecutorService) this.executor).shutdown();
            }
        } finally {
            this.dEa.close();
        }
    }

    @Override // io.requery.ae
    public io.requery.query.aq<? extends DoubleSupplier.requery.query.aj<io.requery.query.au>> a(io.requery.query.l<?>... lVarArr) {
        return this.dEa.a(lVarArr);
    }

    @Override // io.requery.ae
    public io.requery.query.aq<? extends DoubleSupplier.requery.query.aj<io.requery.query.au>> g(Set<? extends DoubleSupplier.requery.query.l<?>> set) {
        return this.dEa.g(set);
    }

    @Override // io.requery.ae
    public io.requery.query.aw<? extends DoubleSupplier.requery.query.an<Integer>> aFU() {
        return this.dEa.aFU();
    }

    @Override // io.requery.ae
    public io.requery.query.h<? extends DoubleSupplier.requery.query.an<Integer>> aFV() {
        return this.dEa.aFV();
    }

    @Override // io.requery.ae
    public <E extends T> io.requery.query.aq<? extends DoubleSupplier.requery.query.aj<E>> a(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr) {
        return this.dEa.a((Class) cls, nVarArr);
    }

    @Override // io.requery.ae
    public <E extends T> io.requery.query.aq<? extends DoubleSupplier.requery.query.aj<E>> a(Class<E> cls, Set<? extends DoubleSupplier.requery.meta.n<E, ?>> set) {
        return this.dEa.a(cls, set);
    }

    @Override // io.requery.ae
    public <E extends T> io.requery.query.t<? extends DoubleSupplier.requery.query.aj<io.requery.query.au>> ah(Class<E> cls) {
        return this.dEa.ah(cls);
    }

    @Override // io.requery.ae
    public <E extends T> io.requery.query.s<? extends DoubleSupplier.requery.query.aj<io.requery.query.au>> b(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr) {
        return this.dEa.b((Class) cls, nVarArr);
    }

    @Override // io.requery.ae
    public <E extends T> io.requery.query.aw<? extends DoubleSupplier.requery.query.an<Integer>> ai(Class<E> cls) {
        return this.dEa.ai(cls);
    }

    @Override // io.requery.ae
    public <E extends T> io.requery.query.h<? extends DoubleSupplier.requery.query.an<Integer>> aj(Class<E> cls) {
        return this.dEa.aj(cls);
    }

    @Override // io.requery.ae
    public <E extends T> io.requery.query.aq<? extends DoubleSupplier.requery.query.an<Integer>> ak(Class<E> cls) {
        return this.dEa.ak(cls);
    }

    @Override // io.requery.ae
    public io.requery.query.aq<? extends DoubleSupplier.requery.query.an<Integer>> a(io.requery.meta.n<?, ?>... nVarArr) {
        return this.dEa.a(nVarArr);
    }

    @Override // io.requery.ae
    public io.requery.query.aj<io.requery.query.au> j(String str, Object... objArr) {
        return this.dEa.j(str, objArr);
    }

    @Override // io.requery.ae
    public <E extends T> io.requery.query.aj<E> d(Class<E> cls, String str, Object... objArr) {
        return this.dEa.d(cls, str, objArr);
    }

    @Override // io.requery.g
    public io.requery.a<T> aFJ() {
        return this.dEa;
    }
}
