/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.akg
 * 原始类名 : RadioGroupCheckedChangeObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/akg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.widget.RadioGroup;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: RadioGroupCheckedChangeObservable.java */
/* loaded from: classes3.dex */
final class RadioGroupCheckedChangeObservable extends InitialValueObservable<Integer> {
    private final RadioGroup bpY;

    akg(RadioGroup radioGroup) {
        this.bpY = radioGroup;
    }

    @Override // def.ahj
    protected void a(Observer<? super Integer> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpY, observer);
            this.bpY.setOnCheckedChangeListener(aVar);
            observer.onSubscribe(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ahj
    /* renamed from: Pd, reason: merged with bridge method [inline-methods] */
    public Integer OA() {
        return Integer.valueOf(this.bpY.getCheckedRadioButtonId());
    }

    /* compiled from: RadioGroupCheckedChangeObservable.java */
    static final class R extends MainThreadDisposable implements RadioGroup.OnCheckedChangeListener {
        private final RadioGroup bpY;
        private int bpZ = -1;
        private final Observer<? super Integer> observer;

        a(RadioGroup radioGroup, Observer<? super Integer> observer) {
            this.bpY = radioGroup;
            this.observer = observer;
        }

        @Override // android.widget.RadioGroup.OnCheckedChangeListener
        public void onCheckedChanged(RadioGroup radioGroup, int i) {
            if (isDisposed() || i == this.bpZ) {
                return;
            }
            this.bpZ = i;
            this.observer.onNext(Integer.valueOf(i));
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpY.setOnCheckedChangeListener(null);
        }
    }
}
