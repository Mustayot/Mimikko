/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ake
 * 原始类名 : PopupMenuDismissObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ake.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.widget.PopupMenu;
import com.jakewharton.rxbinding2.internal.Notification;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: PopupMenuDismissObservable.java */
/* loaded from: classes3.dex */
final class PopupMenuDismissObservable extends Observable<Object> {
    private final PopupMenu bpX;

    ake(PopupMenu popupMenu) {
        this.bpX = popupMenu;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super Object> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpX, observer);
            this.bpX.setOnDismissListener(aVar);
            observer.onSubscribe(aVar);
        }
    }

    /* compiled from: PopupMenuDismissObservable.java */
    static final class R extends MainThreadDisposable implements PopupMenu.OnDismissListener {
        private final PopupMenu bpX;
        private final Observer<? super Object> observer;

        a(PopupMenu popupMenu, Observer<? super Object> observer) {
            this.bpX = popupMenu;
            this.observer = observer;
        }

        @Override // android.widget.PopupMenu.OnDismissListener
        public void onDismiss(PopupMenu popupMenu) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(Notification.INSTANCE);
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpX.setOnDismissListener(null);
        }
    }
}
