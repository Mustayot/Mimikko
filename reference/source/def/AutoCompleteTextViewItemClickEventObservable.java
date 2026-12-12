/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajo
 * 原始类名 : AutoCompleteTextViewItemClickEventObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.widget.AdapterView;
import android.widget.AutoCompleteTextView;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: AutoCompleteTextViewItemClickEventObservable.java */
/* loaded from: classes3.dex */
final class AutoCompleteTextViewItemClickEventObservable extends Observable<ajd> {
    private final AutoCompleteTextView bpI;

    ajo(AutoCompleteTextView autoCompleteTextView) {
        this.bpI = autoCompleteTextView;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super ajd> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpI, observer);
            observer.onSubscribe(aVar);
            this.bpI.setOnItemClickListener(aVar);
        }
    }

    /* compiled from: AutoCompleteTextViewItemClickEventObservable.java */
    static final class R extends MainThreadDisposable implements AdapterView.OnItemClickListener {
        private final AutoCompleteTextView bpI;
        private final Observer<? super ajd> observer;

        a(AutoCompleteTextView autoCompleteTextView, Observer<? super ajd> observer) {
            this.bpI = autoCompleteTextView;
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
            this.bpI.setOnItemClickListener(null);
        }
    }
}
