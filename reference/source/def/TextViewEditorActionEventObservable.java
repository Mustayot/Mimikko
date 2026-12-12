/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aln
 * 原始类名 : TextViewEditorActionEventObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aln.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.KeyEvent;
import android.widget.TextView;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;
import DoubleSupplier.reactivex.functions.Predicate;

/* compiled from: TextViewEditorActionEventObservable.java */
/* loaded from: classes3.dex */
final class TextViewEditorActionEventObservable extends Observable<alm> {
    private final TextView bpT;
    private final Predicate<? super alm> bpt;

    aln(TextView textView, Predicate<? super alm> predicate) {
        this.bpT = textView;
        this.bpt = predicate;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super alm> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpT, observer, this.bpt);
            observer.onSubscribe(aVar);
            this.bpT.setOnEditorActionListener(aVar);
        }
    }

    /* compiled from: TextViewEditorActionEventObservable.java */
    static final class R extends MainThreadDisposable implements TextView.OnEditorActionListener {
        private final TextView bpT;
        private final Predicate<? super alm> bpt;
        private final Observer<? super alm> observer;

        a(TextView textView, Observer<? super alm> observer, Predicate<? super alm> predicate) {
            this.bpT = textView;
            this.observer = observer;
            this.bpt = predicate;
        }

        @Override // android.widget.TextView.OnEditorActionListener
        public boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
            alm a = alm.a(this.bpT, i, keyEvent);
            try {
                if (isDisposed() || !this.bpt.test(a)) {
                    return false;
                }
                this.observer.onNext(a);
                return true;
            } catch (Exception e) {
                this.observer.onError(e);
                dispose();
                return false;
            }
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpT.setOnEditorActionListener(null);
        }
    }
}
