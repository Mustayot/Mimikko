/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ale
 * 原始类名 : SeekBarChangeObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ale.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import android.widget.SeekBar;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: SeekBarChangeObservable.java */
/* loaded from: classes3.dex */
final class SeekBarChangeObservable extends InitialValueObservable<Integer> {
    private final SeekBar bpS;

    @Nullable
    private final Boolean bql;

    ale(SeekBar seekBar, @Nullable Boolean bool) {
        this.bpS = seekBar;
        this.bql = bool;
    }

    @Override // def.ahj
    protected void a(Observer<? super Integer> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpS, this.bql, observer);
            this.bpS.setOnSeekBarChangeListener(aVar);
            observer.onSubscribe(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ahj
    /* renamed from: Pd, reason: merged with bridge method [inline-methods] */
    public Integer OA() {
        return Integer.valueOf(this.bpS.getProgress());
    }

    /* compiled from: SeekBarChangeObservable.java */
    static final class R extends MainThreadDisposable implements SeekBar.OnSeekBarChangeListener {
        private final SeekBar bpS;
        private final Boolean bql;
        private final Observer<? super Integer> observer;

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
        }

        a(SeekBar seekBar, Boolean bool, Observer<? super Integer> observer) {
            this.bpS = seekBar;
            this.bql = bool;
            this.observer = observer;
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
            if (isDisposed()) {
                return;
            }
            if (this.bql == null || this.bql.booleanValue() == z) {
                this.observer.onNext(Integer.valueOf(i));
            }
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpS.setOnSeekBarChangeListener(this);
        }
    }
}
