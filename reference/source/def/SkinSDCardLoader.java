/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cmi
 * 原始类名 : SkinSDCardLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cmi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import def.SkinCompatManager;

/* compiled from: SkinSDCardLoader.java */
/* loaded from: classes3.dex */
public abstract class SkinSDCardLoader implements SkinCompatManager.c {
    protected abstract String aA(Context context, String str);

    @Override // def.clo.c
    public String h(Context context, String str, int i) {
        return null;
    }

    @Override // def.clo.c
    public ColorStateList i(Context context, String str, int i) {
        return null;
    }

    @Override // def.clo.c
    public ColorStateList j(Context context, String str, int i) {
        return null;
    }

    @Override // def.clo.c
    public Drawable k(Context context, String str, int i) {
        return null;
    }

    @Override // def.clo.c
    public String az(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        String aA = aA(context, str);
        if (!cmo.qp(aA)) {
            return null;
        }
        String pT = clo.bbb().pT(aA);
        Resources pU = clo.bbb().pU(aA);
        if (pU == null || TextUtils.isEmpty(pT)) {
            return null;
        }
        clw.bbK().a(pU, pT, str, this);
        return str;
    }
}
