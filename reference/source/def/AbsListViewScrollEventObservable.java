/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajb
 * 原始类名 : AbsListViewScrollEventObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.widget.AbsListView;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: AbsListViewScrollEventObservable.java */
/* loaded from: classes3.dex */
final class AbsListViewScrollEventObservable extends Observable<aja> {
    private final AbsListView bpA;

    ajb(AbsListView absListView) {
        this.bpA = absListView;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super aja> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpA, observer);
            observer.onSubscribe(aVar);
            this.bpA.setOnScrollListener(aVar);
        }
    }

    /* compiled from: AbsListViewScrollEventObservable.java */
    static final class R extends MainThreadDisposable implements AbsListView.OnScrollListener {
        private final AbsListView bpA;
        private int bpB = 0;
        private final Observer<? super aja> observer;

        a(AbsListView absListView, Observer<? super aja> observer) {
            this.bpA = absListView;
            this.observer = observer;
        }

        @Override // android.widget.AbsListView.OnScrollListener
        public void onScrollStateChanged(AbsListView absListView, int i) {
            this.bpB = i;
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(aja.a(this.bpA, i, this.bpA.getFirstVisiblePosition(), this.bpA.getChildCount(), this.bpA.getCount()));
        }

        @Override // android.widget.AbsListView.OnScrollListener
        public void onScroll(AbsListView absListView, int i, int i2, int i3) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(aja.a(this.bpA, this.bpB, i, i2, i3));
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpA.setOnScrollListener(null);
        }
    }
}
