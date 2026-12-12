/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ald
 * 原始类名 : SeekBarChangeEventObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ald.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.widget.SeekBar;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: SeekBarChangeEventObservable.java */
/* loaded from: classes3.dex */
final class SeekBarChangeEventObservable extends InitialValueObservable<alc> {
    private final SeekBar bpS;

    ald(SeekBar seekBar) {
        this.bpS = seekBar;
    }

    @Override // def.ahj
    protected void a(Observer<? super alc> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpS, observer);
            this.bpS.setOnSeekBarChangeListener(aVar);
            observer.onSubscribe(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ahj
    /* renamed from: Py, reason: merged with bridge method [inline-methods] */
    public alc OA() {
        return alf.a(this.bpS, this.bpS.getProgress(), false);
    }

    /* compiled from: SeekBarChangeEventObservable.java */
    static final class R extends MainThreadDisposable implements SeekBar.OnSeekBarChangeListener {
        private final SeekBar bpS;
        private final Observer<? super alc> observer;

        a(SeekBar seekBar, Observer<? super alc> observer) {
            this.bpS = seekBar;
            this.observer = observer;
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(alf.a(seekBar, i, z));
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(alg.e(seekBar));
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            if (isDisposed()) {
                return;
            }
            this.observer.onNext(alh.f(seekBar));
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpS.setOnSeekBarChangeListener(null);
        }
    }
}
