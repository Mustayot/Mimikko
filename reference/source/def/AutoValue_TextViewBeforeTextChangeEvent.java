/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aka
 * 原始类名 : AutoValue_TextViewBeforeTextChangeEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aka.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.widget.TextView;

/* compiled from: AutoValue_TextViewBeforeTextChangeEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_TextViewBeforeTextChangeEvent extends TextViewBeforeTextChangeEvent {
    private final int after;
    private final TextView bpT;
    private final int count;
    private final int start;
    private final CharSequence text;

    aka(TextView textView, CharSequence charSequence, int i, int i2, int i3) {
        if (textView == null) {
            throw new NullPointerException("Null view");
        }
        this.bpT = textView;
        if (charSequence == null) {
            throw new NullPointerException("Null text");
        }
        this.text = charSequence;
        this.start = i;
        this.count = i2;
        this.after = i3;
    }

    @Override // def.alk
    @NonNull
    public TextView Pn() {
        return this.bpT;
    }

    @Override // def.alk
    @NonNull
    public CharSequence Pp() {
        return this.text;
    }

    @Override // def.alk
    public int start() {
        return this.start;
    }

    @Override // def.alk
    public int count() {
        return this.count;
    }

    @Override // def.alk
    public int Pq() {
        return this.after;
    }

    public String toString() {
        return "TextViewBeforeTextChangeEvent{view=" + this.bpT + ", text=" + ((Object) this.text) + ", start=" + this.start + ", count=" + this.count + ", after=" + this.after + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof TextViewBeforeTextChangeEvent)) {
            return false;
        }
        alk alkVar = (alk) obj;
        return this.bpT.equals(alkVar.Pn()) && this.text.equals(alkVar.Pp()) && this.start == alkVar.start() && this.count == alkVar.count() && this.after == alkVar.Pq();
    }

    public int hashCode() {
        return ((((((((this.bpT.hashCode() ^ 1000003) * 1000003) ^ this.text.hashCode()) * 1000003) ^ this.start) * 1000003) ^ this.count) * 1000003) ^ this.after;
    }
}
