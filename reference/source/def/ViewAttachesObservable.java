/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aif
 * 原始类名 : ViewAttachesObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aif.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import com.jakewharton.rxbinding2.internal.Notification;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: ViewAttachesObservable.java */
/* loaded from: classes3.dex */
final class ViewAttachesObservable extends Observable<Object> {
    private final boolean bpw;
    private final View view;

    aif(View view, boolean z) {
        this.view = view;
        this.bpw = z;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super Object> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.view, this.bpw, observer);
            observer.onSubscribe(aVar);
            this.view.addOnAttachStateChangeListener(aVar);
        }
    }

    /* compiled from: ViewAttachesObservable.java */
    static final class R extends MainThreadDisposable implements View.OnAttachStateChangeListener {
        private final boolean bpw;
        private final Observer<? super Object> observer;
        private final View view;

        a(View view, boolean z, Observer<? super Object> observer) {
            this.view = view;
            this.bpw = z;
            this.observer = observer;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(View view) {
            if (!this.bpw || isDisposed()) {
                return;
            }
            this.observer.onNext(Notification.INSTANCE);
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(View view) {
            if (this.bpw || isDisposed()) {
                return;
            }
            this.observer.onNext(Notification.INSTANCE);
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.view.removeOnAttachStateChangeListener(this);
        }
    }
}
