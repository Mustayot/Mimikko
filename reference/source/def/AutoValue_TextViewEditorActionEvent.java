/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.akb
 * 原始类名 : AutoValue_TextViewEditorActionEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/akb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.view.KeyEvent;
import android.widget.TextView;

/* compiled from: AutoValue_TextViewEditorActionEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_TextViewEditorActionEvent extends TextViewEditorActionEvent {
    private final int actionId;
    private final TextView bpT;
    private final KeyEvent bpV;

    akb(TextView textView, int i, @Nullable KeyEvent keyEvent) {
        if (textView == null) {
            throw new NullPointerException("Null view");
        }
        this.bpT = textView;
        this.actionId = i;
        this.bpV = keyEvent;
    }

    @Override // def.alm
    @NonNull
    public TextView Pn() {
        return this.bpT;
    }

    @Override // def.alm
    public int Pr() {
        return this.actionId;
    }

    @Override // def.alm
    @Nullable
    public KeyEvent Ps() {
        return this.bpV;
    }

    public String toString() {
        return "TextViewEditorActionEvent{view=" + this.bpT + ", actionId=" + this.actionId + ", keyEvent=" + this.bpV + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof TextViewEditorActionEvent)) {
            return false;
        }
        alm almVar = (alm) obj;
        if (this.bpT.equals(almVar.Pn()) && this.actionId == almVar.Pr()) {
            if (this.bpV == null) {
                if (almVar.Ps() == null) {
                    return true;
                }
            } else if (this.bpV.equals(almVar.Ps())) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ((((this.bpT.hashCode() ^ 1000003) * 1000003) ^ this.actionId) * 1000003) ^ (this.bpV == null ? 0 : this.bpV.hashCode());
    }
}
