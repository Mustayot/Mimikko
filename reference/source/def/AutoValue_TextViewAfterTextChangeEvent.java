/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajz
 * 原始类名 : AutoValue_TextViewAfterTextChangeEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.Editable;
import android.widget.TextView;

/* compiled from: AutoValue_TextViewAfterTextChangeEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_TextViewAfterTextChangeEvent extends TextViewAfterTextChangeEvent {
    private final TextView bpT;
    private final Editable bpU;

    ajz(TextView textView, @Nullable Editable editable) {
        if (textView == null) {
            throw new NullPointerException("Null view");
        }
        this.bpT = textView;
        this.bpU = editable;
    }

    @Override // def.ali
    @NonNull
    public TextView Pn() {
        return this.bpT;
    }

    @Override // def.ali
    @Nullable
    public Editable Po() {
        return this.bpU;
    }

    public String toString() {
        return "TextViewAfterTextChangeEvent{view=" + this.bpT + ", editable=" + ((Object) this.bpU) + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof TextViewAfterTextChangeEvent)) {
            return false;
        }
        ali aliVar = (ali) obj;
        if (this.bpT.equals(aliVar.Pn())) {
            if (this.bpU == null) {
                if (aliVar.Po() == null) {
                    return true;
                }
            } else if (this.bpU.equals(aliVar.Po())) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ((this.bpT.hashCode() ^ 1000003) * 1000003) ^ (this.bpU == null ? 0 : this.bpU.hashCode());
    }
}
