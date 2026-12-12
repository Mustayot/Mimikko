/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajq
 * 原始类名 : AutoValue_AdapterViewItemClickEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.view.View;
import android.widget.AdapterView;

/* compiled from: AutoValue_AdapterViewItemClickEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_AdapterViewItemClickEvent extends AdapterViewItemClickEvent {
    private final AdapterView<?> bpH;
    private final View bpL;
    private final long id;
    private final int position;

    ajq(AdapterView<?> adapterView, View view, int i, long j) {
        if (adapterView == null) {
            throw new NullPointerException("Null view");
        }
        this.bpH = adapterView;
        if (view == null) {
            throw new NullPointerException("Null clickedView");
        }
        this.bpL = view;
        this.position = i;
        this.id = j;
    }

    @Override // def.ajd
    @NonNull
    public AdapterView<?> OZ() {
        return this.bpH;
    }

    @Override // def.ajd
    @NonNull
    public View Pa() {
        return this.bpL;
    }

    @Override // def.ajd
    public int position() {
        return this.position;
    }

    @Override // def.ajd
    public long Pb() {
        return this.id;
    }

    public String toString() {
        return "AdapterViewItemClickEvent{view=" + this.bpH + ", clickedView=" + this.bpL + ", position=" + this.position + ", id=" + this.id + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof AdapterViewItemClickEvent)) {
            return false;
        }
        ajd ajdVar = (ajd) obj;
        return this.bpH.equals(ajdVar.OZ()) && this.bpL.equals(ajdVar.Pa()) && this.position == ajdVar.position() && this.id == ajdVar.Pb();
    }

    public int hashCode() {
        return (int) (((((((this.bpH.hashCode() ^ 1000003) * 1000003) ^ this.bpL.hashCode()) * 1000003) ^ this.position) * 1000003) ^ ((this.id >>> 32) ^ this.id));
    }
}
