/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bix
 * 原始类名 : CustomSkinStrategy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bix.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.support.v7.content.res.AppCompatResources;

/* compiled from: CustomSkinStrategy.java */
/* loaded from: classes3.dex */
public class CustomSkinStrategy extends SkinBuildInLoader {
    private static final String TAG = "CustomSkinStrategy";
    public static final int cXt = 100;
    private beg cXu;

    @Override // def.cmf, def.clo.c
    public int getType() {
        return 100;
    }

    public bix() {
        try {
            this.cXu = (beg) Class.forName("com.mimikko.mimikko.skin.SkinResTableImpl").newInstance();
            bgl.d(TAG, "CustomSkinStrategy: mTableImpl=" + this.cXu);
        } catch (Exception e) {
            bgl.e(TAG, "CustomSkinStrategy: ", e);
        }
    }

    @Override // def.cmf, def.clo.c
    public String h(Context context, String str, int i) {
        if (this.cXu != null) {
            return null;
        }
        return super.h(context, str, i);
    }

    @Override // def.cmf, def.clo.c
    public ColorStateList i(Context context, String str, int i) {
        int jJ = this.cXu != null ? this.cXu.jJ(i) : 0;
        if (jJ != 0) {
            return AppCompatResources.getColorStateList(context, jJ);
        }
        return null;
    }

    @Override // def.cmf, def.clo.c
    public ColorStateList j(Context context, String str, int i) {
        return i(context, str, i);
    }

    @Override // def.cmf, def.clo.c
    public Drawable k(Context context, String str, int i) {
        int jK = this.cXu != null ? this.cXu.jK(i) : 0;
        if (this.cXu != null && jK == 0) {
            jK = this.cXu.jJ(i);
        }
        if (jK != 0) {
            return bgo.getDrawable(context, jK);
        }
        return null;
    }
}
