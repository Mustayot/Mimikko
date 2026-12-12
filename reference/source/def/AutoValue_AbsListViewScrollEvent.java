/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajp
 * 原始类名 : AutoValue_AbsListViewScrollEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.widget.AbsListView;

/* compiled from: AutoValue_AbsListViewScrollEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_AbsListViewScrollEvent extends AbsListViewScrollEvent {
    private final int auS;
    private final AbsListView bpA;
    private final int bpJ;
    private final int bpK;
    private final int scrollState;

    ajp(AbsListView absListView, int i, int i2, int i3, int i4) {
        if (absListView == null) {
            throw new NullPointerException("Null view");
        }
        this.bpA = absListView;
        this.scrollState = i;
        this.bpJ = i2;
        this.bpK = i3;
        this.auS = i4;
    }

    @Override // def.aja
    @NonNull
    public AbsListView OT() {
        return this.bpA;
    }

    @Override // def.aja
    public int OU() {
        return this.scrollState;
    }

    @Override // def.aja
    public int OV() {
        return this.bpJ;
    }

    @Override // def.aja
    public int OW() {
        return this.bpK;
    }

    @Override // def.aja
    public int OX() {
        return this.auS;
    }

    public String toString() {
        return "AbsListViewScrollEvent{view=" + this.bpA + ", scrollState=" + this.scrollState + ", firstVisibleItem=" + this.bpJ + ", visibleItemCount=" + this.bpK + ", totalItemCount=" + this.auS + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof AbsListViewScrollEvent)) {
            return false;
        }
        aja ajaVar = (aja) obj;
        return this.bpA.equals(ajaVar.OT()) && this.scrollState == ajaVar.OU() && this.bpJ == ajaVar.OV() && this.bpK == ajaVar.OW() && this.auS == ajaVar.OX();
    }

    public int hashCode() {
        return ((((((((this.bpA.hashCode() ^ 1000003) * 1000003) ^ this.scrollState) * 1000003) ^ this.bpJ) * 1000003) ^ this.bpK) * 1000003) ^ this.auS;
    }
}
