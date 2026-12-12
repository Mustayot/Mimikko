/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.alq
 * 原始类名 : TextViewTextChangeEventObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/alq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.Editable;
import android.text.TextWatcher;
import android.widget.TextView;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: TextViewTextChangeEventObservable.java */
/* loaded from: classes3.dex */
final class TextViewTextChangeEventObservable extends InitialValueObservable<alp> {
    private final TextView bpT;

    alq(TextView textView) {
        this.bpT = textView;
    }

    @Override // def.ahj
    protected void a(Observer<? super alp> observer) {
        a aVar = new R(this.bpT, observer);
        observer.onSubscribe(aVar);
        this.bpT.addTextChangedListener(aVar);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ahj
    /* renamed from: PB, reason: merged with bridge method [inline-methods] */
    public alp OA() {
        return alp.b(this.bpT, this.bpT.getText(), 0, 0, 0);
    }

    /* compiled from: TextViewTextChangeEventObservable.java */
    static final class R extends MainThreadDisposable implements TextWatcher {
        private final TextView bpT;
        private final Observer<? super alp> observer;

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        a(TextView textView, Observer<? super alp> observer) {
            this.bpT = textView;
            this.observer = observer;
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(alp.b(this.bpT, charSequence, i, i2, i3));
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpT.removeTextChangedListener(this);
        }
    }
}
