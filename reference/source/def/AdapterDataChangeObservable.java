/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajc
 * 原始类名 : AdapterDataChangeObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.DataSetObserver;
import android.widget.Adapter;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: AdapterDataChangeObservable.java */
/* loaded from: classes3.dex */
final class AdapterDataChangeObservable<T extends Adapter> extends InitialValueObservable<T> {
    private final T bpC;

    ajc(T t) {
        this.bpC = t;
    }

    @Override // def.ahj
    protected void a(Observer<? super T> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpC, observer);
            this.bpC.registerDataSetObserver(aVar.bpD);
            observer.onSubscribe(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ahj
    /* renamed from: OY, reason: merged with bridge method [inline-methods] */
    public T OA() {
        return this.bpC;
    }

    /* compiled from: AdapterDataChangeObservable.java */
    static final class R<T extends Adapter> extends MainThreadDisposable {
        private final T bpC;
        private final DataSetObserver bpD;

        a(final T t, final Observer<? super T> observer) {
            this.bpC = t;
            this.bpD = new DataSetObserver() { // from class: def.ajc.a.1
                @Override // android.database.DataSetObserver
                public void onChanged() {
                    if (a.this.isDisposed()) {
                        return;
                    }
                    observer.onNext(t);
                }
            };
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpC.unregisterDataSetObserver(this.bpD);
        }
    }
}
