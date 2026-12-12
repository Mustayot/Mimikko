/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cmb
 * 原始类名 : SkinMaterialManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cmb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;

/* compiled from: SkinMaterialManager.java */
/* loaded from: classes3.dex */
public class SkinMaterialManager {
    private static volatile cmb ehr;

    public static cmb ia(Context context) {
        if (ehr == null) {
            synchronized (cmb.class) {
                if (ehr == null) {
                    ehr = new SkinMaterialManager(context);
                }
            }
        }
        return ehr;
    }

    public static cmb bbW() {
        return ehr;
    }

    private cmb(Context context) {
        clo.hN(context).a(new SkinMaterialViewInflater());
    }
}
