/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahp
 * 原始类名 : AutoValue_ViewGroupHierarchyChildViewAddEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.view.View;
import android.view.ViewGroup;

/* compiled from: AutoValue_ViewGroupHierarchyChildViewAddEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_ViewGroupHierarchyChildViewAddEvent extends ViewGroupHierarchyChildViewAddEvent {
    private final ViewGroup bpm;
    private final View tY;

    ahp(ViewGroup viewGroup, View view) {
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
        return "ViewGroupHierarchyChildViewAddEvent{view=" + this.bpm + ", child=" + this.tY + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof ViewGroupHierarchyChildViewAddEvent)) {
            return false;
        }
        ail ailVar = (ail) obj;
        return this.bpm.equals(ailVar.OE()) && this.tY.equals(ailVar.OF());
    }

    public int hashCode() {
        return ((this.bpm.hashCode() ^ 1000003) * 1000003) ^ this.tY.hashCode();
    }
}
