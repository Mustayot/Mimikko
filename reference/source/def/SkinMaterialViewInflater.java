/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cmc
 * 原始类名 : SkinMaterialViewInflater
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cmc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import android.util.AttributeSet;
import android.view.View;
import skin.support.design.widget.SkinMaterialAppBarLayout;
import skin.support.design.widget.SkinMaterialBottomNavigationView;
import skin.support.design.widget.SkinMaterialCollapsingToolbarLayout;
import skin.support.design.widget.SkinMaterialCoordinatorLayout;
import skin.support.design.widget.SkinMaterialFloatingActionButton;
import skin.support.design.widget.SkinMaterialNavigationView;
import skin.support.design.widget.SkinMaterialTabLayout;
import skin.support.design.widget.SkinMaterialTextInputEditText;
import skin.support.design.widget.SkinMaterialTextInputLayout;

/* compiled from: SkinMaterialViewInflater.java */
/* loaded from: classes3.dex */
public class SkinMaterialViewInflater implements skin.support.app.e {
    @Override // skin.support.app.e
    public View createView(@NonNull Context context, String str, @NonNull AttributeSet attributeSet) {
        if (!str.startsWith("android.support.design.widget.")) {
            return null;
        }
        switch (str) {
            case "android.support.design.widget.AppBarLayout":
                return new SkinMaterialAppBarLayout(context, attributeSet);
            case "android.support.design.widget.TabLayout":
                return new SkinMaterialTabLayout(context, attributeSet);
            case "android.support.design.widget.TextInputLayout":
                return new SkinMaterialTextInputLayout(context, attributeSet);
            case "android.support.design.widget.TextInputEditText":
                return new SkinMaterialTextInputEditText(context, attributeSet);
            case "android.support.design.widget.NavigationView":
                return new SkinMaterialNavigationView(context, attributeSet);
            case "android.support.design.widget.FloatingActionButton":
                return new SkinMaterialFloatingActionButton(context, attributeSet);
            case "android.support.design.widget.BottomNavigationView":
                return new SkinMaterialBottomNavigationView(context, attributeSet);
            case "android.support.design.widget.CoordinatorLayout":
                return new SkinMaterialCoordinatorLayout(context, attributeSet);
            case "android.support.design.widget.CollapsingToolbarLayout":
                return new SkinMaterialCollapsingToolbarLayout(context, attributeSet);
            default:
                return null;
        }
    }
}
