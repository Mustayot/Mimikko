/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aje
 * 原始类名 : AdapterViewItemClickEventObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aje.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.widget.AdapterView;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: AdapterViewItemClickEventObservable.java */
/* loaded from: classes3.dex */
final class AdapterViewItemClickEventObservable extends Observable<ajd> {
    private final AdapterView<?> bpH;

    aje(AdapterView<?> adapterView) {
        this.bpH = adapterView;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super ajd> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpH, observer);
            observer.onSubscribe(aVar);
            this.bpH.setOnItemClickListener(aVar);
        }
    }

    /* compiled from: AdapterViewItemClickEventObservable.java */
    static final class R extends MainThreadDisposable implements AdapterView.OnItemClickListener {
        private final AdapterView<?> bpH;
        private final Observer<? super ajd> observer;

        a(AdapterView<?> adapterView, Observer<? super ajd> observer) {
            this.bpH = adapterView;
            this.observer = observer;
        }

        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(ajd.a(adapterView, view, i, j));
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpH.setOnItemClickListener(null);
        }
    }
}
