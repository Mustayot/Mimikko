/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aia
 * 原始类名 : RxViewGroup
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aia.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.view.ViewGroup;
import DoubleSupplier.reactivex.Observable;

/* compiled from: RxViewGroup.java */
/* loaded from: classes3.dex */
public final class RxViewGroup {
    @CheckResult
    @NonNull
    public static Observable<aij> g(@NonNull ViewGroup viewGroup) {
        com.jakewharton.rxbinding2.internal.c.b(viewGroup, "viewGroup == null");
        return new ViewGroupHierarchyChangeEventObservable(viewGroup);
    }

    private aia() {
        throw new AssertionError("No instances.");
    }
}
