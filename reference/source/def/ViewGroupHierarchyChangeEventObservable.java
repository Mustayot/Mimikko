/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aik
 * 原始类名 : ViewGroupHierarchyChangeEventObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aik.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.view.ViewGroup;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: ViewGroupHierarchyChangeEventObservable.java */
/* loaded from: classes3.dex */
final class ViewGroupHierarchyChangeEventObservable extends Observable<aij> {
    private final ViewGroup bpx;

    aik(ViewGroup viewGroup) {
        this.bpx = viewGroup;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super aij> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpx, observer);
            observer.onSubscribe(aVar);
            this.bpx.setOnHierarchyChangeListener(aVar);
        }
    }

    /* compiled from: ViewGroupHierarchyChangeEventObservable.java */
    static final class R extends MainThreadDisposable implements ViewGroup.OnHierarchyChangeListener {
        private final ViewGroup bpx;
        private final Observer<? super aij> observer;

        a(ViewGroup viewGroup, Observer<? super aij> observer) {
            this.bpx = viewGroup;
            this.observer = observer;
        }

        @Override // android.view.ViewGroup.OnHierarchyChangeListener
        public void onChildViewAdded(View view, View view2) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(ail.a(this.bpx, view2));
        }

        @Override // android.view.ViewGroup.OnHierarchyChangeListener
        public void onChildViewRemoved(View view, View view2) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(aim.b(this.bpx, view2));
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpx.setOnHierarchyChangeListener(null);
        }
    }
}
