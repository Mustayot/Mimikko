/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.air
 * 原始类名 : ViewLayoutChangeObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/air.smali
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

/* compiled from: ViewLayoutChangeObservable.java */
/* loaded from: classes3.dex */
final class ViewLayoutChangeObservable extends Observable<Object> {
    private final View view;

    air(View view) {
        this.view = view;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super Object> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.view, observer);
            observer.onSubscribe(aVar);
            this.view.addOnLayoutChangeListener(aVar);
        }
    }

    /* compiled from: ViewLayoutChangeObservable.java */
    static final class R extends MainThreadDisposable implements View.OnLayoutChangeListener {
        private final Observer<? super Object> observer;
        private final View view;

        a(View view, Observer<? super Object> observer) {
            this.view = view;
            this.observer = observer;
        }

        @Override // android.view.View.OnLayoutChangeListener
        public void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(Notification.INSTANCE);
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.view.removeOnLayoutChangeListener(this);
        }
    }
}
