/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahq
 * 原始类名 : AutoValue_ViewGroupHierarchyChildViewRemoveEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.view.View;
import android.view.ViewGroup;

/* compiled from: AutoValue_ViewGroupHierarchyChildViewRemoveEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_ViewGroupHierarchyChildViewRemoveEvent extends ViewGroupHierarchyChildViewRemoveEvent {
    private final ViewGroup bpm;
    private final View tY;

    ahq(ViewGroup viewGroup, View view) {
        if (viewGroup == null) {
            throw new NullPointerException("Null view");
        }
        this.bpm = viewGroup;
        if (view == null) {
            throw new NullPointerException("Null child");
        }
        this.tY = view;
    }

    @Override // def.aij
    @NonNull
    public ViewGroup OE() {
        return this.bpm;
    }

    @Override // def.aij
    @NonNull
    public View OF() {
        return this.tY;
    }

    public String toString() {
        return "ViewGroupHierarchyChildViewRemoveEvent{view=" + this.bpm + ", child=" + this.tY + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof ViewGroupHierarchyChildViewRemoveEvent)) {
            return false;
        }
        aim aimVar = (aim) obj;
        return this.bpm.equals(aimVar.OE()) && this.tY.equals(aimVar.OF());
    }

    public int hashCode() {
        return ((this.bpm.hashCode() ^ 1000003) * 1000003) ^ this.tY.hashCode();
    }
}
