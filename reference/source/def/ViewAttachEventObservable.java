/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aie
 * 原始类名 : ViewAttachEventObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aie.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: ViewAttachEventObservable.java */
/* loaded from: classes3.dex */
final class ViewAttachEventObservable extends Observable<aid> {
    private final View view;

    aie(View view) {
        this.view = view;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super aid> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.view, observer);
            observer.onSubscribe(aVar);
            this.view.addOnAttachStateChangeListener(aVar);
        }
    }

    /* compiled from: ViewAttachEventObservable.java */
    static final class R extends MainThreadDisposable implements View.OnAttachStateChangeListener {
        private final Observer<? super aid> observer;
        private final View view;

        a(View view, Observer<? super aid> observer) {
            this.view = view;
            this.observer = observer;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(View view) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(aib.az(this.view));
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(View view) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(aic.aA(this.view));
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.view.removeOnAttachStateChangeListener(this);
        }
    }
}
