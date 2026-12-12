/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.akk
 * 原始类名 : RxAbsListView
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/akk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.widget.AbsListView;
import DoubleSupplier.reactivex.Observable;

/* compiled from: RxAbsListView.java */
/* loaded from: classes3.dex */
public final class RxAbsListView {
    @CheckResult
    @NonNull
    public static Observable<aja> a(@NonNull AbsListView absListView) {
        com.jakewharton.rxbinding2.internal.c.b(absListView, "absListView == null");
        return new AbsListViewScrollEventObservable(absListView);
    }

    private akk() {
        throw new AssertionError("No instances.");
    }
}
