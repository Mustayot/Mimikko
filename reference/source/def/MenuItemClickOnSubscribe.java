/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahx
 * 原始类名 : MenuItemClickOnSubscribe
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.MenuItem;
import com.jakewharton.rxbinding2.internal.Notification;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;
import DoubleSupplier.reactivex.functions.Predicate;

/* compiled from: MenuItemClickOnSubscribe.java */
/* loaded from: classes3.dex */
final class MenuItemClickOnSubscribe extends Observable<Object> {
    private final MenuItem bpl;
    private final Predicate<? super MenuItem> bpt;

    ahx(MenuItem menuItem, Predicate<? super MenuItem> predicate) {
        this.bpl = menuItem;
        this.bpt = predicate;
    }

    @Override // io.reactivex.Observable
    protected void subscribeActual(Observer<? super Object> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpl, this.bpt, observer);
            observer.onSubscribe(aVar);
            this.bpl.setOnMenuItemClickListener(aVar);
        }
    }

    /* compiled from: MenuItemClickOnSubscribe.java */
    static final class R extends MainThreadDisposable implements MenuItem.OnMenuItemClickListener {
        private final MenuItem bpl;
        private final Predicate<? super MenuItem> bpt;
        private final Observer<? super Object> observer;

        a(MenuItem menuItem, Predicate<? super MenuItem> predicate, Observer<? super Object> observer) {
            this.bpl = menuItem;
            this.bpt = predicate;
            this.observer = observer;
        }

        @Override // android.view.MenuItem.OnMenuItemClickListener
        public boolean onMenuItemClick(MenuItem menuItem) {
            if (isDisposed()) {
                return false;
            }
            try {
                if (!this.bpt.test(this.bpl)) {
                    return false;
                }
                this.observer.onNext(Notification.INSTANCE);
                return true;
            } catch (Exception e) {
                this.observer.onError(e);
                dispose();
                return false;
            }
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpl.setOnMenuItemClickListener(null);
        }
    }
}
