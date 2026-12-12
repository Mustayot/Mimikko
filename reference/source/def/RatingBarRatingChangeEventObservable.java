/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aki
 * 原始类名 : RatingBarRatingChangeEventObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aki.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.widget.RatingBar;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: RatingBarRatingChangeEventObservable.java */
/* loaded from: classes3.dex */
final class RatingBarRatingChangeEventObservable extends InitialValueObservable<akh> {
    private final RatingBar bpN;

    aki(RatingBar ratingBar) {
        this.bpN = ratingBar;
    }

    @Override // def.ahj
    protected void a(Observer<? super akh> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpN, observer);
            this.bpN.setOnRatingBarChangeListener(aVar);
            observer.onSubscribe(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ahj
    /* renamed from: Pu, reason: merged with bridge method [inline-methods] */
    public akh OA() {
        return akh.a(this.bpN, this.bpN.getRating(), false);
    }

    /* compiled from: RatingBarRatingChangeEventObservable.java */
    static final class R extends MainThreadDisposable implements RatingBar.OnRatingBarChangeListener {
        private final RatingBar bpN;
        private final Observer<? super akh> observer;

        a(RatingBar ratingBar, Observer<? super akh> observer) {
            this.bpN = ratingBar;
            this.observer = observer;
        }

        @Override // android.widget.RatingBar.OnRatingBarChangeListener
        public void onRatingChanged(RatingBar ratingBar, float f, boolean z) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(akh.a(ratingBar, f, z));
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpN.setOnRatingBarChangeListener(null);
        }
    }
}
