/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cln
 * 原始类名 : SkinCardViewManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cln.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;

/* compiled from: SkinCardViewManager.java */
/* loaded from: classes3.dex */
public class SkinCardViewManager {
    private static volatile cln egf;

    public static cln hM(Context context) {
        if (egf == null) {
            synchronized (cln.class) {
                if (egf == null) {
                    egf = new SkinCardViewManager(context);
                }
            }
        }
        return egf;
    }

    public static cln bba() {
        return egf;
    }

    private cln(Context context) {
        clo.hN(context).a(new skin.support.app.b());
    }
}
