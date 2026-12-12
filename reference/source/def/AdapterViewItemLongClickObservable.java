/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aji
 * 原始类名 : AdapterViewItemLongClickObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aji.smali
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
import java.util.concurrent.Callable;

/* compiled from: AdapterViewItemLongClickObservable.java */
/* loaded from: classes3.dex */
final class AdapterViewItemLongClickObservable extends Observable<Integer> {
    private final AdapterView<?> bpH;
    private final Callable<Boolean> bpy;

    aji(AdapterView<?> adapterView, Callable<Boolean> callable) {
        this.bpH = adapterView;
        this.bpy = callable;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super Integer> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpH, observer, this.bpy);
            observer.onSubscribe(aVar);
            this.bpH.setOnItemLongClickListener(aVar);
        }
    }

    /* compiled from: AdapterViewItemLongClickObservable.java */
    static final class R extends MainThreadDisposable implements AdapterView.OnItemLongClickListener {
        private final AdapterView<?> bpH;
        private final Callable<Boolean> bpy;
        private final Observer<? super Integer> observer;

        a(AdapterView<?> adapterView, Observer<? super Integer> observer, Callable<Boolean> callable) {
            this.bpH = adapterView;
            this.observer = observer;
            this.bpy = callable;
        }

        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            if (isDisposed()) {
                return false;
            }
            try {
                if (!this.bpy.call().booleanValue()) {
                    return false;
                }
                this.observer.onNext(Integer.valueOf(i));
                return true;
            } catch (Exception e) {
                this.observer.onError(e);
                dispose();
                return false;
            }
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpH.setOnItemLongClickListener(null);
        }
    }
}
