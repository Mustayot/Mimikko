/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brq
 * 原始类名 : SingleEntityStore
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/brq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import javax.annotation.CheckReturnValue;
import javax.annotation.ParametersAreNonnullByDefault;
import Preconditions.Single;

/* compiled from: SingleEntityStore.java */
@ParametersAreNonnullByDefault
/* loaded from: classes.dex */
public abstract class SingleEntityStore<T> implements RxQueryable<T>, io.requery.g<T, Single<?>> {
    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: C, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<Iterable<E>> i(Iterable<E> iterable);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: D, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<Iterable<E>> j(Iterable<E> iterable);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: E, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<Iterable<E>> k(Iterable<E> iterable);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: F, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<Void> l(Iterable<E> iterable);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cF, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> bo(E e);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cG, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> bp(E e);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cH, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> bq(E e);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cI, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> br(E e);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cJ, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> bs(E e);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cK, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<Void> bu(E e);

    @CheckReturnValue
    public abstract <R> Single<R> e(bts<io.requery.a<T>, R> btsVar);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public abstract <K, E extends T> Single<Iterable<K>> b(Iterable<E> iterable, Class<K> cls);

    @CheckReturnValue
    public abstract <E extends T> Single<Iterable<E>> f(Iterable<E> iterable, io.requery.meta.a<?, ?>... aVarArr);

    @CheckReturnValue
    public abstract <K, E extends T> Single<K> f(E e, Class<K> cls);

    @CheckReturnValue
    public abstract <E extends T> Single<E> j(E e, io.requery.meta.a<?, ?>... aVarArr);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: k, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> b(E e, io.requery.meta.a<?, ?>... aVarArr);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: l, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T, K> Single<E> d(Class<E> cls, K k);

    @Override // io.requery.g
    @CheckReturnValue
    public /* synthetic */ Single<?> a(Object obj, io.requery.meta.a[] aVarArr) {
        return j((brq<T>) obj, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    @Override // io.requery.g
    @CheckReturnValue
    public /* synthetic */ Single<?> b(Iterable iterable, io.requery.meta.a[] aVarArr) {
        return f(iterable, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    @Override // io.requery.g
    @CheckReturnValue
    public /* synthetic */ Single<?> b(Object obj, Class cls) {
        return f((brq<T>) obj, cls);
    }
}
