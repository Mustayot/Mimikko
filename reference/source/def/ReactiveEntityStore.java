/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bra
 * 原始类名 : ReactiveEntityStore
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bra.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.reactivex.Completable;
import DoubleSupplier.reactivex.Maybe;
import DoubleSupplier.reactivex.Single;
import javax.annotation.CheckReturnValue;
import javax.annotation.ParametersAreNonnullByDefault;

/* compiled from: ReactiveEntityStore.java */
@ParametersAreNonnullByDefault
/* loaded from: classes.dex */
public abstract class ReactiveEntityStore<T> implements ReactiveQueryable<T>, io.requery.g<T, Object> {
    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cr, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> bo(E e);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cs, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> bp(E e);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: ct, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> bq(E e);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cu, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> br(E e);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cv, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> bs(E e);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: cw, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Completable bu(E e);

    @CheckReturnValue
    public abstract <R> Single<R> d(bts<io.requery.a<T>, R> btsVar);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public abstract <K, E extends T> Single<Iterable<K>> b(Iterable<E> iterable, Class<K> cls);

    @CheckReturnValue
    public abstract <E extends T> Single<Iterable<E>> d(Iterable<E> iterable, io.requery.meta.a<?, ?>... aVarArr);

    @CheckReturnValue
    public abstract <K, E extends T> Single<K> d(E e, Class<K> cls);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> a(E e, io.requery.meta.a<?, ?>... aVarArr);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: g, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<E> b(E e, io.requery.meta.a<?, ?>... aVarArr);

    @CheckReturnValue
    public abstract <E extends T, K> Maybe<E> j(Class<E> cls, K k);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: u, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<Iterable<E>> t(Iterable<E> iterable);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: v, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<Iterable<E>> s(Iterable<E> iterable);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: w, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Single<Iterable<E>> r(Iterable<E> iterable);

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: x, reason: merged with bridge method [inline-methods] */
    public abstract <E extends T> Completable q(Iterable<E> iterable);

    @Override // io.requery.g
    @CheckReturnValue
    public /* synthetic */ Object b(Iterable iterable, io.requery.meta.a[] aVarArr) {
        return d(iterable, (io.requery.meta.a<?, ?>[]) aVarArr);
    }

    @Override // io.requery.g
    @CheckReturnValue
    public /* synthetic */ Object b(Object obj, Class cls) {
        return d((bra<T>) obj, cls);
    }

    @Override // io.requery.g
    @CheckReturnValue
    /* renamed from: d */
    public /* synthetic */ Object i(Class cls, Object obj) {
        return j(cls, (Class) obj);
    }
}
