/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajs
 * 原始类名 : AutoValue_AdapterViewItemSelectionEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.view.View;
import android.widget.AdapterView;

/* compiled from: AutoValue_AdapterViewItemSelectionEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_AdapterViewItemSelectionEvent extends AdapterViewItemSelectionEvent {
    private final AdapterView<?> bpH;
    private final View bpM;
    private final long id;
    private final int position;

    ajs(AdapterView<?> adapterView, View view, int i, long j) {
        if (adapterView == null) {
            throw new NullPointerException("Null view");
        }
        this.bpH = adapterView;
        if (view == null) {
            throw new NullPointerException("Null selectedView");
        }
        this.bpM = view;
        this.position = i;
        this.id = j;
    }

    @Override // def.ajm
    @NonNull
    public AdapterView<?> OZ() {
        return this.bpH;
    }

    @Override // def.ajj
    @NonNull
    public View Pc() {
        return this.bpM;
    }

    @Override // def.ajj
    public int position() {
        return this.position;
    }

    @Override // def.ajj
    public long Pb() {
        return this.id;
    }

    public String toString() {
        return "AdapterViewItemSelectionEvent{view=" + this.bpH + ", selectedView=" + this.bpM + ", position=" + this.position + ", id=" + this.id + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof AdapterViewItemSelectionEvent)) {
            return false;
        }
        ajj ajjVar = (ajj) obj;
        return this.bpH.equals(ajjVar.OZ()) && this.bpM.equals(ajjVar.Pc()) && this.position == ajjVar.position() && this.id == ajjVar.Pb();
    }

    public int hashCode() {
        return (int) (((((((this.bpH.hashCode() ^ 1000003) * 1000003) ^ this.bpM.hashCode()) * 1000003) ^ this.position) * 1000003) ^ ((this.id >>> 32) ^ this.id));
    }
}
