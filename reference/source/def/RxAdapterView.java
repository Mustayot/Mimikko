/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.akm
 * 原始类名 : RxAdapterView
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/akm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.widget.Adapter;
import android.widget.AdapterView;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Predicate;
import java.util.concurrent.Callable;

/* compiled from: RxAdapterView.java */
/* loaded from: classes3.dex */
public final class RxAdapterView {
    @CheckResult
    @NonNull
    public static <T extends Adapter> ahj<Integer> b(@NonNull AdapterView<T> adapterView) {
        com.jakewharton.rxbinding2.internal.c.b(adapterView, "view == null");
        return new AdapterViewItemSelectionObservable(adapterView);
    }

    @CheckResult
    @NonNull
    public static <T extends Adapter> ahj<ajm> c(@NonNull AdapterView<T> adapterView) {
        com.jakewharton.rxbinding2.internal.c.b(adapterView, "view == null");
        return new AdapterViewSelectionObservable(adapterView);
    }

    @CheckResult
    @NonNull
    public static <T extends Adapter> Observable<Integer> d(@NonNull AdapterView<T> adapterView) {
        com.jakewharton.rxbinding2.internal.c.b(adapterView, "view == null");
        return new AdapterViewItemClickObservable(adapterView);
    }

    @CheckResult
    @NonNull
    public static <T extends Adapter> Observable<ajd> e(@NonNull AdapterView<T> adapterView) {
        com.jakewharton.rxbinding2.internal.c.b(adapterView, "view == null");
        return new AdapterViewItemClickEventObservable(adapterView);
    }

    @CheckResult
    @NonNull
    public static <T extends Adapter> Observable<Integer> f(@NonNull AdapterView<T> adapterView) {
        com.jakewharton.rxbinding2.internal.c.b(adapterView, "view == null");
        return a(adapterView, com.jakewharton.rxbinding2.internal.a.bph);
    }

    @CheckResult
    @NonNull
    public static <T extends Adapter> Observable<Integer> a(@NonNull AdapterView<T> adapterView, @NonNull Callable<Boolean> callable) {
        com.jakewharton.rxbinding2.internal.c.b(adapterView, "view == null");
        com.jakewharton.rxbinding2.internal.c.b(callable, "handled == null");
        return new AdapterViewItemLongClickObservable(adapterView, callable);
    }

    @CheckResult
    @NonNull
    public static <T extends Adapter> Observable<ajg> g(@NonNull AdapterView<T> adapterView) {
        com.jakewharton.rxbinding2.internal.c.b(adapterView, "view == null");
        return a(adapterView, (Predicate<? super ajg>) com.jakewharton.rxbinding2.internal.a.bpi);
    }

    @CheckResult
    @NonNull
    public static <T extends Adapter> Observable<ajg> a(@NonNull AdapterView<T> adapterView, @NonNull Predicate<? super ajg> predicate) {
        com.jakewharton.rxbinding2.internal.c.b(adapterView, "view == null");
        com.jakewharton.rxbinding2.internal.c.b(predicate, "handled == null");
        return new AdapterViewItemLongClickEventObservable(adapterView, predicate);
    }

    @CheckResult
    @NonNull
    public static <T extends Adapter> Consumer<? super Integer> h(@NonNull final AdapterView<T> adapterView) {
        com.jakewharton.rxbinding2.internal.c.b(adapterView, "view == null");
        return new Consumer<Integer>() { // from class: def.akm.1
            @Override // io.reactivex.functions.Consumer
            /* renamed from: g, reason: merged with bridge method [inline-methods] */
            public void accept(Integer num) {
                adapterView.setSelection(num.intValue());
            }
        };
    }

    private akm() {
        throw new AssertionError("No instances.");
    }
}
