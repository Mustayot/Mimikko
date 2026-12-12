/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahs
 * 原始类名 : AutoValue_ViewScrollChangeEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.view.View;

/* compiled from: AutoValue_ViewScrollChangeEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_ViewScrollChangeEvent extends ViewScrollChangeEvent {
    private final int bpr;
    private final int bps;
    private final int scrollX;
    private final int scrollY;
    private final View view;

    ahs(View view, int i, int i2, int i3, int i4) {
        if (view == null) {
            throw new NullPointerException("Null view");
        }
        this.view = view;
        this.scrollX = i;
        this.scrollY = i2;
        this.bpr = i3;
        this.bps = i4;
    }

    @Override // def.ait
    @NonNull
    public View OD() {
        return this.view;
    }

    @Override // def.ait
    public int OO() {
        return this.scrollX;
    }

    @Override // def.ait
    public int OP() {
        return this.scrollY;
    }

    @Override // def.ait
    public int OQ() {
        return this.bpr;
    }

    @Override // def.ait
    public int OR() {
        return this.bps;
    }

    public String toString() {
        return "ViewScrollChangeEvent{view=" + this.view + ", scrollX=" + this.scrollX + ", scrollY=" + this.scrollY + ", oldScrollX=" + this.bpr + ", oldScrollY=" + this.bps + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof ViewScrollChangeEvent)) {
            return false;
        }
        ait aitVar = (ait) obj;
        return this.view.equals(aitVar.OD()) && this.scrollX == aitVar.OO() && this.scrollY == aitVar.OP() && this.bpr == aitVar.OQ() && this.bps == aitVar.OR();
    }

    public int hashCode() {
        return ((((((((this.view.hashCode() ^ 1000003) * 1000003) ^ this.scrollX) * 1000003) ^ this.scrollY) * 1000003) ^ this.bpr) * 1000003) ^ this.bps;
    }
}
