/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.akt
 * 原始类名 : RxRatingBar
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/akt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.widget.RatingBar;
import DoubleSupplier.reactivex.functions.Consumer;

/* compiled from: RxRatingBar.java */
/* loaded from: classes3.dex */
public final class RxRatingBar {
    @CheckResult
    @NonNull
    public static ahj<Float> a(@NonNull RatingBar ratingBar) {
        com.jakewharton.rxbinding2.internal.c.b(ratingBar, "view == null");
        return new RatingBarRatingChangeObservable(ratingBar);
    }

    @CheckResult
    @NonNull
    public static ahj<akh> b(@NonNull RatingBar ratingBar) {
        com.jakewharton.rxbinding2.internal.c.b(ratingBar, "view == null");
        return new RatingBarRatingChangeEventObservable(ratingBar);
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Float> c(@NonNull final RatingBar ratingBar) {
        com.jakewharton.rxbinding2.internal.c.b(ratingBar, "view == null");
        return new Consumer<Float>() { // from class: def.akt.1
            @Override // io.reactivex.functions.Consumer
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void accept(Float f) {
                ratingBar.setRating(f.floatValue());
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Boolean> d(@NonNull final RatingBar ratingBar) {
        com.jakewharton.rxbinding2.internal.c.b(ratingBar, "view == null");
        return new Consumer<Boolean>() { // from class: def.akt.2
            @Override // io.reactivex.functions.Consumer
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public void accept(Boolean bool) {
                ratingBar.setIsIndicator(bool.booleanValue());
            }
        };
    }

    private akt() {
        throw new AssertionError("No instances.");
    }
}
