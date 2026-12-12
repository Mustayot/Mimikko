/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bnw
 * 原始类名 : RxLifecycle
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bnw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.functions.BiFunction;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.functions.Predicate;
import javax.annotation.CheckReturnValue;
import javax.annotation.Nonnull;

/* compiled from: RxLifecycle.java */
/* loaded from: classes.dex */
public class RxLifecycle {
    private bnw() {
        throw new AssertionError("No instances");
    }

    @Nonnull
    @CheckReturnValue
    public static <T, R> bnu<T> a(@Nonnull Observable<R> observable, @Nonnull R r) {
        bnx.checkNotNull(observable, "lifecycle == null");
        bnx.checkNotNull(r, "event == null");
        return g(b(observable, r));
    }

    private static <R> Observable<R> b(Observable<R> observable, final R r) {
        return observable.filter(new Predicate<R>() { // from class: def.bnw.1
            @Override // io.reactivex.functions.Predicate
            public boolean test(R r2) throws Exception {
                return r2.equals(r);
            }
        });
    }

    @Nonnull
    @CheckReturnValue
    public static <T, R> bnu<T> g(@Nonnull Observable<R> observable) {
        return new LifecycleTransformer<>(observable);
    }

    @Nonnull
    @CheckReturnValue
    public static <T, R> bnu<T> a(@Nonnull Observable<R> observable, @Nonnull Function<R, R> function) {
        bnx.checkNotNull(observable, "lifecycle == null");
        bnx.checkNotNull(function, "correspondingEvents == null");
        return g(b((Observable) observable.share(), (Function) function));
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static <R> Observable<Boolean> b(Observable<R> observable, Function<R, R> function) {
        return Observable.combineLatest(observable.take(1L).map(function), observable.skip(1L), new BiFunction<R, R, Boolean>() { // from class: def.bnw.2
            @Override // io.reactivex.functions.BiFunction
            /* renamed from: j, reason: merged with bridge method [inline-methods] */
            public Boolean apply(R r, R r2) throws Exception {
                return Boolean.valueOf(r2.equals(r));
            }
        }).onErrorReturn(bns.dAe).filter(bns.dAf);
    }
}
