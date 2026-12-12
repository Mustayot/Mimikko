/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahv
 * 原始类名 : MenuItemActionViewEventObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.MenuItem;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;
import DoubleSupplier.reactivex.functions.Predicate;

/* compiled from: MenuItemActionViewEventObservable.java */
/* loaded from: classes3.dex */
final class MenuItemActionViewEventObservable extends Observable<ahu> {
    private final MenuItem bpl;
    private final Predicate<? super ahu> bpt;

    ahv(MenuItem menuItem, Predicate<? super ahu> predicate) {
        this.bpl = menuItem;
        this.bpt = predicate;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super ahu> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpl, this.bpt, observer);
            observer.onSubscribe(aVar);
            this.bpl.setOnActionExpandListener(aVar);
        }
    }

    /* compiled from: MenuItemActionViewEventObservable.java */
    static final class R extends MainThreadDisposable implements MenuItem.OnActionExpandListener {
        private final MenuItem bpl;
        private final Predicate<? super ahu> bpt;
        private final Observer<? super ahu> observer;

        a(MenuItem menuItem, Predicate<? super ahu> predicate, Observer<? super ahu> observer) {
            this.bpl = menuItem;
            this.bpt = predicate;
            this.observer = observer;
        }

        @Override // android.view.MenuItem.OnActionExpandListener
        public boolean onMenuItemActionExpand(MenuItem menuItem) {
            return a(ahw.b(menuItem));
        }

        @Override // android.view.MenuItem.OnActionExpandListener
        public boolean onMenuItemActionCollapse(MenuItem menuItem) {
            return a(aht.a(menuItem));
        }

        private boolean a(ahu ahuVar) {
            if (isDisposed()) {
                return false;
            }
            try {
                if (!this.bpt.test(ahuVar)) {
                    return false;
                }
                this.observer.onNext(ahuVar);
                return true;
            } catch (Exception e) {
                this.observer.onError(e);
                dispose();
                return false;
            }
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpl.setOnActionExpandListener(null);
        }
    }
}
