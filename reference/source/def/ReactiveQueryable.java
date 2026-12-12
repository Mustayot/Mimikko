/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brb
 * 原始类名 : ReactiveQueryable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/brb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Set;
import javax.annotation.CheckReturnValue;
import javax.annotation.ParametersAreNonnullByDefault;

/* compiled from: ReactiveQueryable.java */
@ParametersAreNonnullByDefault
/* loaded from: classes.dex */
public interface ReactiveQueryable<T> {
    @CheckReturnValue
    <E extends T> io.requery.query.aq<brc<E>> a(Class<E> cls, Set<? extends DoubleSupplier.requery.meta.n<E, ?>> set);

    @CheckReturnValue
    <E extends T> io.requery.query.aq<brc<E>> a(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr);

    @CheckReturnValue
    io.requery.query.aq<brd<Integer>> a(io.requery.meta.n<?, ?>... nVarArr);

    @CheckReturnValue
    io.requery.query.aq<brc<io.requery.query.au>> a(io.requery.query.l<?>... lVarArr);

    @CheckReturnValue
    io.requery.query.aw<brd<Integer>> aFU();

    @CheckReturnValue
    io.requery.query.h<brd<Integer>> aFV();

    @CheckReturnValue
    <E extends T> io.requery.query.t<brc<io.requery.query.au>> ah(Class<E> cls);

    @CheckReturnValue
    <E extends T> io.requery.query.aw<brd<Integer>> ai(Class<E> cls);

    @CheckReturnValue
    <E extends T> io.requery.query.h<brd<Integer>> aj(Class<E> cls);

    @CheckReturnValue
    <E extends T> io.requery.query.aq<brd<Integer>> ak(Class<E> cls);

    @CheckReturnValue
    <E extends T> io.requery.query.s<brc<io.requery.query.au>> b(Class<E> cls, io.requery.meta.n<?, ?>... nVarArr);

    @CheckReturnValue
    <E extends T> brc<E> e(Class<E> cls, String str, Object... objArr);

    @CheckReturnValue
    io.requery.query.aq<brc<io.requery.query.au>> g(Set<? extends DoubleSupplier.requery.query.l<?>> set);

    @CheckReturnValue
    brc<io.requery.query.au> k(String str, Object... objArr);
}
