/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.als
 * 原始类名 : ToolbarItemClickObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/als.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.RequiresApi;
import android.view.MenuItem;
import android.widget.Toolbar;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: ToolbarItemClickObservable.java */
@RequiresApi(21)
/* loaded from: classes3.dex */
final class ToolbarItemClickObservable extends Observable<MenuItem> {
    private final Toolbar bqm;

    als(Toolbar toolbar) {
        this.bqm = toolbar;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super MenuItem> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bqm, observer);
            observer.onSubscribe(aVar);
            this.bqm.setOnMenuItemClickListener(aVar);
        }
    }

    /* compiled from: ToolbarItemClickObservable.java */
    static final class R extends MainThreadDisposable implements Toolbar.OnMenuItemClickListener {
        private final Toolbar bqm;
        private final Observer<? super MenuItem> observer;

        a(Toolbar toolbar, Observer<? super MenuItem> observer) {
            this.bqm = toolbar;
            this.observer = observer;
        }

        @Override // android.widget.Toolbar.OnMenuItemClickListener
        public boolean onMenuItemClick(MenuItem menuItem) {
            if (isDisposed()) {
                return false;
            }
            this.observer.onNext(menuItem);
            return true;
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bqm.setOnMenuItemClickListener(null);
        }
    }
}
