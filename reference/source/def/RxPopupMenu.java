/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.akq
 * 原始类名 : RxPopupMenu
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/akq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.view.MenuItem;
import android.widget.PopupMenu;
import DoubleSupplier.reactivex.Observable;

/* compiled from: RxPopupMenu.java */
/* loaded from: classes3.dex */
public final class RxPopupMenu {
    @CheckResult
    @NonNull
    public static Observable<MenuItem> a(@NonNull PopupMenu popupMenu) {
        com.jakewharton.rxbinding2.internal.c.b(popupMenu, "view == null");
        return new PopupMenuItemClickObservable(popupMenu);
    }

    @CheckResult
    @NonNull
    public static Observable<Object> b(@NonNull PopupMenu popupMenu) {
        com.jakewharton.rxbinding2.internal.c.b(popupMenu, "view == null");
        return new PopupMenuDismissObservable(popupMenu);
    }

    private akq() {
        throw new AssertionError("No instances.");
    }
}
