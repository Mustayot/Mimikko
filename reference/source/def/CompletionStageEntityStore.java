/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpw
 * 原始类名 : CompletionStageEntityStore
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bpw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.concurrent.CompletionStage;
import javax.annotation.CheckReturnValue;
import javax.annotation.ParametersAreNonnullByDefault;

/* compiled from: CompletionStageEntityStore.java */
@ParametersAreNonnullByDefault
/* loaded from: classes.dex */
public interface CompletionStageEntityStore<T> extends DoubleSupplier.requery.g<T, CompletionStage<?>> {
    @CheckReturnValue
    <E extends T> CompletionStage<E> bF(E e);

    @CheckReturnValue
    <E extends T> CompletionStage<Void> bJ(E e);

    @CheckReturnValue
    <E extends T> CompletionStage<E> bK(E e);

    @CheckReturnValue
    <E extends T> CompletionStage<E> bL(E e);

    @CheckReturnValue
    <E extends T> CompletionStage<E> bM(E e);

    @CheckReturnValue
    <E extends T> CompletionStage<E> bN(E e);

    @CheckReturnValue
    <K, E extends T> CompletionStage<Iterable<K>> c(Iterable<E> iterable, Class<K> cls);

    @CheckReturnValue
    <E extends T> CompletionStage<Iterable<E>> c(Iterable<E> iterable, io.requery.meta.a<?, ?>... aVarArr);

    @CheckReturnValue
    <K, E extends T> CompletionStage<K> c(E e, Class<K> cls);

    @CheckReturnValue
    <E extends T> CompletionStage<E> c(E e, io.requery.meta.a<?, ?>... aVarArr);

    @CheckReturnValue
    <E extends T> CompletionStage<E> e(E e, io.requery.meta.a<?, ?>... aVarArr);

    @CheckReturnValue
    <E extends T, K> CompletionStage<E> i(Class<E> cls, K k);

    @CheckReturnValue
    <E extends T> CompletionStage<Void> q(Iterable<E> iterable);

    @CheckReturnValue
    <E extends T> CompletionStage<Iterable<E>> r(Iterable<E> iterable);

    @CheckReturnValue
    <E extends T> CompletionStage<Iterable<E>> s(Iterable<E> iterable);

    @CheckReturnValue
    <E extends T> CompletionStage<Iterable<E>> t(Iterable<E> iterable);
}
