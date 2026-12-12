/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajn
 * 原始类名 : AdapterViewSelectionObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.widget.AdapterView;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: AdapterViewSelectionObservable.java */
/* loaded from: classes3.dex */
final class AdapterViewSelectionObservable extends InitialValueObservable<ajm> {
    private final AdapterView<?> bpH;

    ajn(AdapterView<?> adapterView) {
        this.bpH = adapterView;
    }

    @Override // def.ahj
    protected void a(Observer<? super ajm> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpH, observer);
            this.bpH.setOnItemSelectedListener(aVar);
            observer.onSubscribe(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ahj
    /* renamed from: Pe, reason: merged with bridge method [inline-methods] */
    public ajm OA() {
        int selectedItemPosition = this.bpH.getSelectedItemPosition();
        if (selectedItemPosition == -1) {
            return ajl.a(this.bpH);
        }
        return ajj.c(this.bpH, this.bpH.getSelectedView(), selectedItemPosition, this.bpH.getSelectedItemId());
    }

    /* compiled from: AdapterViewSelectionObservable.java */
    static final class R extends MainThreadDisposable implements AdapterView.OnItemSelectedListener {
        private final AdapterView<?> bpH;
        private final Observer<? super ajm> observer;

        a(AdapterView<?> adapterView, Observer<? super ajm> observer) {
            this.bpH = adapterView;
            this.observer = observer;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(ajj.c(adapterView, view, i, j));
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(ajl.a(adapterView));
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpH.setOnItemSelectedListener(null);
        }
    }
}
