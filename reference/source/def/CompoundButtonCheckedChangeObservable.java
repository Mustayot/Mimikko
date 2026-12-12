/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.akd
 * 原始类名 : CompoundButtonCheckedChangeObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/akd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.widget.CompoundButton;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: CompoundButtonCheckedChangeObservable.java */
/* loaded from: classes3.dex */
final class CompoundButtonCheckedChangeObservable extends InitialValueObservable<Boolean> {
    private final CompoundButton bpW;

    akd(CompoundButton compoundButton) {
        this.bpW = compoundButton;
    }

    @Override // def.ahj
    protected void a(Observer<? super Boolean> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpW, observer);
            observer.onSubscribe(aVar);
            this.bpW.setOnCheckedChangeListener(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ahj
    /* renamed from: OS, reason: merged with bridge method [inline-methods] */
    public Boolean OA() {
        return Boolean.valueOf(this.bpW.isChecked());
    }

    /* compiled from: CompoundButtonCheckedChangeObservable.java */
    static final class R extends MainThreadDisposable implements CompoundButton.OnCheckedChangeListener {
        private final CompoundButton bpW;
        private final Observer<? super Boolean> observer;

        a(CompoundButton compoundButton, Observer<? super Boolean> observer) {
            this.bpW = compoundButton;
            this.observer = observer;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(Boolean.valueOf(z));
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpW.setOnCheckedChangeListener(null);
        }
    }
}
