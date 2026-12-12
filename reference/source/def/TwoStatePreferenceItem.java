/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.biw
 * 原始类名 : TwoStatePreferenceItem
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/biw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Checkable;
import com.mimikko.mimikkoui.toolkit.widget.SwitchButton;

/* compiled from: TwoStatePreferenceItem.java */
/* loaded from: classes3.dex */
public class TwoStatePreferenceItem extends PreferenceItem {
    public boolean checked;

    public void setChecked(boolean z) {
        this.checked = z;
    }

    public void j(@Nullable View view, boolean z) {
        View findViewById;
        this.checked = z;
        if (view == null || this.cXk == 0 || (findViewById = view.findViewById(this.cXk)) == null || !(findViewById instanceof SwitchButton)) {
            return;
        }
        k(findViewById, z);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void k(@NonNull View view, boolean z) {
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int childCount = viewGroup.getChildCount();
            for (int i = 0; i < childCount; i++) {
                k(viewGroup.getChildAt(i), z);
            }
            return;
        }
        if (view == 0 || !(view instanceof Checkable)) {
            return;
        }
        ((Checkable) view).setChecked(z);
    }

    @Override // def.bit
    public void a(biu biuVar) {
        super.a(biuVar);
        if (this.cXk != 0) {
            biuVar.t(this.cXk, this.checked);
            if (this.cXf != 0) {
                y(biuVar.getView(this.cXk), this.cXf);
            }
        }
    }

    private void y(View view, int i) {
        if (view instanceof SwitchButton) {
            bhs.a((SwitchButton) view, i, !bja.auY().avd());
        }
    }
}
