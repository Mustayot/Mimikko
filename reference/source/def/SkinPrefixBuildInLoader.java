/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cmh
 * 原始类名 : SkinPrefixBuildInLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cmh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import def.SkinCompatManager;

/* compiled from: SkinPrefixBuildInLoader.java */
/* loaded from: classes3.dex */
public class SkinPrefixBuildInLoader implements SkinCompatManager.c {
    @Override // def.clo.c
    public int getType() {
        return 2;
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
        clw.bbK().a(context.getResources(), context.getPackageName(), str, this);
        return str;
    }

    @Override // def.clo.c
    public String h(Context context, String str, int i) {
        return str + "_" + context.getResources().getResourceEntryName(i);
    }
}
