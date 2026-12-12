/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bip
 * 原始类名 : HorizontalPreferenceItem
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bip.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.widget.TextView;
import def.R;

/* compiled from: HorizontalPreferenceItem.java */
/* loaded from: classes3.dex */
public class HorizontalPreferenceItem extends PreferenceItem {
    private String value = null;

    @Override // def.bit
    public void a(biu biuVar) {
        super.a(biuVar);
        biuVar.s(bic.i.icon_arrow_right, isEnable());
        TextView textView = (TextView) biuVar.getView(this.cXk);
        if (textView != null) {
            textView.setText(this.value);
        }
    }

    public String getValue() {
        return this.value;
    }

    public void setValue(String str) {
        this.value = str;
    }
}
